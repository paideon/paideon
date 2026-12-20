// Viewing, entries and links.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  FileRefSchema,
  IdSchema,
  LongTextSchema,
  MEGABYTE,
  NamedRefSchema,
  PersonRefSchema,
  ReasonSchema,
  text,
  TitleSchema,
  VersionSchema,
} from '../../shared/primitives.ts';
import { CalendarDateKindSchema, CalendarIdListSchema } from './days.ts';

export const CALENDAR_ENTRY_STATES = [
  'DRAFT',
  'WAITING',
  'PUBLISHED',
  'CANCELLED',
] as const;
export const CalendarEntryStateSchema = z.enum(CALENDAR_ENTRY_STATES);
export const CALENDAR_AUDIENCE_KINDS = [
  'WHOLE_SCHOOL',
  'STAFF',
  'CHOSEN',
] as const;
export const CALENDAR_REPEATS = ['WEEKLY', 'MONTHLY', 'YEARLY'] as const;
export const CALENDAR_REMINDER_UNITS = ['HOURS', 'DAYS'] as const;

// The documents set no sizes; these are the chosen limits.
export const CALENDAR_PLACE_MAX = 200;
export const CALENDAR_ORGANISER_MAX = 120;
export const CALENDAR_REMINDERS_MAX = 10;
export const CALENDAR_REMINDER_AMOUNT_MAX = 720;
export const CALENDAR_COPY_MAX = 200;
export const CALENDAR_FILE_MAX_BYTES = 10 * MEGABYTE;
export const CALENDAR_FILE_MIME_TYPES = [
  'application/pdf',
  'image/jpeg',
  'image/png',
] as const;

/** A whole day as a date, or a date and time with its offset. */
export const CalendarMomentSchema = z.union([DateSchema, DateTimeSchema]);

const CalendarReminderSchema = z
  .object({
    amount: z.number().int().min(1).max(CALENDAR_REMINDER_AMOUNT_MAX),
    unit: z.enum(CALENDAR_REMINDER_UNITS),
  })
  .strict();

const calendarEntryShape = {
  title: TitleSchema,
  categoryId: IdSchema,
  audienceKind: z.enum(CALENDAR_AUDIENCE_KINDS),
  sectionIds: CalendarIdListSchema.optional(),
  gradeIds: CalendarIdListSchema.optional(),
  classIds: CalendarIdListSchema.optional(),
  clubIds: CalendarIdListSchema.optional(),
  houseIds: CalendarIdListSchema.optional(),
  personIds: CalendarIdListSchema.optional(),
  allDay: z.boolean(),
  start: CalendarMomentSchema,
  end: CalendarMomentSchema,
  roomId: IdSchema.nullish(),
  placeText: text(CALENDAR_PLACE_MAX).nullish(),
  organiserPersonId: IdSchema.nullish(),
  organiserText: text(CALENDAR_ORGANISER_MAX).nullish(),
  description: LongTextSchema.nullish(),
  repeats: z.enum(CALENDAR_REPEATS).nullish(),
  repeatUntil: DateSchema.nullish(),
  reminders: z
    .array(CalendarReminderSchema)
    .max(CALENDAR_REMINDERS_MAX)
    .optional(),
};

const CALENDAR_AUDIENCE_FIELDS = [
  'sectionIds',
  'gradeIds',
  'classIds',
  'clubIds',
  'houseIds',
  'personIds',
] as const;

type CalendarEntryFields = Partial<
  z.infer<z.ZodObject<typeof calendarEntryShape>>
>;

/** The rules between fields, applied to whichever of them a request carries (CAL-10, CAL-17, CAL-18). */
function calendarEntryRules(
  value: CalendarEntryFields,
  ctx: z.RefinementCtx,
): void {
  const problem = (path: string, message: string) =>
    ctx.addIssue({ code: z.ZodIssueCode.custom, path: [path], message });
  const listed = CALENDAR_AUDIENCE_FIELDS.reduce(
    (n, field) => n + (value[field]?.length ?? 0),
    0,
  );
  if (value.audienceKind === 'CHOSEN' && listed === 0)
    problem('audienceKind', 'Choose at least one group or person.');
  if (value.audienceKind !== 'CHOSEN' && listed > 0)
    problem(
      'audienceKind',
      'Groups and people are only for a chosen audience.',
    );
  if (value.roomId && value.placeText)
    problem('placeText', 'Give a room or a written place, not both.');
  if (value.organiserPersonId && value.organiserText)
    problem('organiserText', 'Give a person or a written name, not both.');
  const { start, end, allDay, repeats, repeatUntil } = value;
  if (
    start !== undefined &&
    end !== undefined &&
    Date.parse(end) < Date.parse(start)
  )
    problem('end', 'The end is before the start.');
  if (allDay !== undefined) {
    for (const [field, moment] of [
      ['start', start],
      ['end', end],
    ] as const) {
      if (moment !== undefined && moment.includes('T') === allDay)
        problem(field, allDay ? 'Give a date.' : 'Give a date and time.');
    }
  }
  if (repeats !== undefined || repeatUntil !== undefined) {
    if (Boolean(repeats) !== Boolean(repeatUntil))
      problem('repeatUntil', 'A repeat has a last date.');
    else if (
      repeatUntil &&
      start !== undefined &&
      repeatUntil < start.slice(0, 10)
    )
      problem('repeatUntil', 'The last date is before the start.');
  }
}

export const CreateCalendarEntrySchema = z
  .object({
    ...calendarEntryShape,
    publish: z.boolean().optional(),
    notify: z.boolean().optional(),
  })
  .strict()
  .superRefine(calendarEntryRules);

export const UpdateCalendarEntrySchema = z
  .object(calendarEntryShape)
  .partial()
  .extend({ version: VersionSchema })
  .strict()
  .superRefine((value, ctx) => {
    const listed = CALENDAR_AUDIENCE_FIELDS.some(
      (field) => value[field] !== undefined,
    );
    if (listed && value.audienceKind === undefined) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ['audienceKind'],
        message: 'Send the whole audience together.',
      });
    } else if (value.audienceKind !== undefined) calendarEntryRules(value, ctx);
    else {
      const { audienceKind: _kind, ...rest } = value;
      calendarEntryRules({ ...rest, audienceKind: 'STAFF' }, ctx);
    }
  });

export const CalendarClashCheckSchema = z
  .object({ ...calendarEntryShape, entryId: IdSchema.optional() })
  .strict()
  .superRefine(calendarEntryRules);

export const PublishCalendarEntrySchema = z
  .object({ notify: z.boolean().optional() })
  .strict();
export const ReturnCalendarEntrySchema = z
  .object({ reason: ReasonSchema })
  .strict();

export const UpdateCalendarOccurrenceSchema = z
  .object({
    title: TitleSchema,
    start: CalendarMomentSchema,
    end: CalendarMomentSchema,
    roomId: IdSchema,
    placeText: text(CALENDAR_PLACE_MAX),
    description: LongTextSchema,
  })
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.')
  .refine(
    (value) => !(value.roomId && value.placeText),
    'Give a room or a written place, not both.',
  )
  .refine(
    (value) =>
      !value.start ||
      !value.end ||
      Date.parse(value.end) >= Date.parse(value.start),
    'The end is before the start.',
  );

export const CopyCalendarEntriesSchema = z
  .array(z.object({ entryId: IdSchema, start: CalendarMomentSchema }).strict())
  .min(1)
  .max(CALENDAR_COPY_MAX);

const CalendarActorSchema = z.object({ accountId: IdSchema, name: z.string() });
const CalendarCategoryRefSchema = z.object({
  id: IdSchema,
  name: z.string(),
  colour: z.string(),
});

export const CalendarEntrySchema = z.object({
  id: IdSchema,
  version: VersionSchema,
  title: z.string(),
  category: CalendarCategoryRefSchema,
  state: CalendarEntryStateSchema,
  audienceKind: z.enum(CALENDAR_AUDIENCE_KINDS),
  sections: z.array(NamedRefSchema),
  grades: z.array(NamedRefSchema),
  classes: z.array(NamedRefSchema),
  clubs: z.array(NamedRefSchema),
  houses: z.array(NamedRefSchema),
  people: z.array(PersonRefSchema),
  allDay: z.boolean(),
  start: CalendarMomentSchema,
  end: CalendarMomentSchema,
  room: NamedRefSchema.nullable(),
  placeText: z.string().nullable(),
  organiser: PersonRefSchema.nullable(),
  organiserText: z.string().nullable(),
  description: z.string().nullable(),
  files: z.array(FileRefSchema),
  repeats: z.enum(CALENDAR_REPEATS).nullable(),
  repeatUntil: DateSchema.nullable(),
  reminders: z.array(
    z.object({
      amount: z.number().int(),
      unit: z.enum(CALENDAR_REMINDER_UNITS),
    }),
  ),
  occurrenceChanges: z.array(
    z.object({
      originalDate: DateSchema,
      cancelled: z.boolean(),
      title: z.string().nullable(),
      start: CalendarMomentSchema.nullable(),
      end: CalendarMomentSchema.nullable(),
      room: NamedRefSchema.nullable(),
      placeText: z.string().nullable(),
      description: z.string().nullable(),
    }),
  ),
  /** The earlier entry this series carries on from, after a change to the series. */
  continuesEntryId: IdSchema.nullable(),
  writtenBy: CalendarActorSchema.nullable(),
  returnReason: z.string().nullable(),
  publishedAt: DateTimeSchema.nullable(),
  cancelledAt: DateTimeSchema.nullable(),
  cancelledBy: CalendarActorSchema.nullable(),
});
export const CalendarEntryApprovalListSchema = paginated(CalendarEntrySchema);

/** A warning only; the person can still save (CAL-19). Examinations come first. */
export const CalendarClashSchema = z.object({
  kind: z.enum(['SAME_ROOM', 'SAME_PEOPLE']),
  withKind: z.enum(['EXAMINATION', 'ENTRY', 'ACTIVITY_EVENT']),
  recordId: IdSchema,
  title: z.string(),
  start: CalendarMomentSchema,
  end: CalendarMomentSchema,
});
export const CalendarClashListSchema = z.object({
  clashes: z.array(CalendarClashSchema),
});
export const CalendarEntrySaveResultSchema = z.object({
  entry: CalendarEntrySchema,
  clashes: z.array(CalendarClashSchema),
});
export const CalendarEntryCopyResultSchema = z.object({
  entries: z.array(CalendarEntrySchema),
});

// ───── Viewing (CAL-03, CAL-04, CAL-23) ─────
export const CALENDAR_RECORD_KINDS = [
  'TERM',
  'EXAMINATION',
  'ACTIVITY_EVENT',
] as const;
export const CALENDAR_OWN_KINDS = [
  'LEAVE',
  'LIBRARY_DUE',
  'ASSIGNMENT_DEADLINE',
  'EXAMINATION_PAPER',
] as const;

const calendarItemShape = {
  title: z.string(),
  allDay: z.boolean(),
  start: CalendarMomentSchema,
  end: CalendarMomentSchema,
};
export const CalendarItemSchema = z.discriminatedUnion('source', [
  z.object({
    source: z.literal('ENTRY'),
    ...calendarItemShape,
    entryId: IdSchema,
    /** The original date of an occurrence of a series; null otherwise. */
    occurrenceDate: DateSchema.nullable(),
    category: CalendarCategoryRefSchema,
    state: CalendarEntryStateSchema,
    cancelled: z.boolean(),
    place: z.string().nullable(),
  }),
  z.object({
    source: z.literal('SCHOOL_DAY'),
    ...calendarItemShape,
    dateId: IdSchema,
    kind: CalendarDateKindSchema,
    category: CalendarCategoryRefSchema,
  }),
  z.object({
    source: z.literal('RECORD'),
    ...calendarItemShape,
    recordKind: z.enum(CALENDAR_RECORD_KINDS),
    recordId: IdSchema,
    category: CalendarCategoryRefSchema,
  }),
  z.object({
    source: z.literal('OWN'),
    ...calendarItemShape,
    recordKind: z.enum(CALENDAR_OWN_KINDS),
    recordId: IdSchema,
  }),
]);

export const CalendarViewQuerySchema = ListQuerySchema.extend({
  from: DateSchema,
  to: DateSchema,
  categoryId: IdSchema.optional(),
  sectionId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
  classId: IdSchema.optional(),
}).refine((value) => value.to >= value.from, 'The end is before the start.');
export const CalendarViewSchema = paginated(CalendarItemSchema);
export const CalendarUpcomingSchema = z.object({
  date: DateSchema,
  today: z.array(CalendarItemSchema),
  comingUp: z.array(CalendarItemSchema),
});

export const CALENDAR_PRINT_VIEWS = ['month', 'week', 'year'] as const;
/** A month or week holding `date`, or the planner of an academic year. */
export const CalendarPrintQuerySchema = z
  .object({
    view: z.enum(CALENDAR_PRINT_VIEWS),
    date: DateSchema.optional(),
    academicYearId: IdSchema.optional(),
  })
  .strict()
  .refine(
    (value) =>
      value.view === 'year'
        ? Boolean(value.academicYearId)
        : Boolean(value.date),
    {
      message:
        'Give a date for a month or week, or the academic year for a planner.',
    },
  );

// ───── Private link (CAL-24) ─────
export const CalendarLinkStatusSchema = z.object({
  on: z.boolean(),
  turnedOnAt: DateTimeSchema.nullable(),
});
/** The link is shown only when it is made. */
export const CalendarNewLinkSchema = z.object({ url: z.string().url() });
