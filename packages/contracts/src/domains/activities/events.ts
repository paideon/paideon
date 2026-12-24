// Events: approval, registration, consent, items, results and the report
// (ACT-11 to ACT-17).

import { z } from 'zod';
import {
  ListQuerySchema,
  paginated,
  queryBoolean,
} from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  LongTextSchema,
  NamedRefSchema,
  ReasonSchema,
  text,
  TitleSchema,
} from '../../shared/primitives.ts';
import { CALENDAR_PLACE_MAX } from '../calendar/entries.ts';
import {
  ActivityActorSchema,
  ActivityIdListSchema,
  ActivityStudentRefSchema,
  ActivityTeacherSchema,
  ACTIVITY_IDS_MAX,
  ACTIVITY_TEACHERS_MAX,
} from './common.ts';
import { ActivityPointEntrySchema } from './houses.ts';
import { ActivityEventKindSchema, ACTIVITY_PLACE_MAX } from './setup.ts';

export const ACTIVITY_EVENT_STATES = [
  'DRAFT',
  'WAITING',
  'APPROVED',
  'CANCELLED',
] as const;
export const ActivityEventStateSchema = z.enum(ACTIVITY_EVENT_STATES);
export const ACTIVITY_AUDIENCE_KINDS = [
  'WHOLE_SCHOOL',
  'STAFF',
  'SECTION',
  'GRADE',
  'CLASS',
  'CLUB',
  'HOUSE',
  'PERSON',
] as const;
export const ActivityAudienceKindSchema = z.enum(ACTIVITY_AUDIENCE_KINDS);
export const ACTIVITY_REGISTRATION_STATES = [
  'REGISTERED',
  'CANCELLED',
] as const;
export const ActivityRegistrationStateSchema = z.enum(
  ACTIVITY_REGISTRATION_STATES,
);
export const ACTIVITY_EVENT_PLACES_MAX = 100000;

const ACTIVITY_WIDE_AUDIENCES: readonly string[] = ['WHOLE_SCHOOL', 'STAFF'];

/** Chosen as the audience of a calendar entry is (CAL-10). */
export const ActivityAudienceListSchema = z
  .array(
    z
      .object({
        kind: ActivityAudienceKindSchema,
        targetIds: ActivityIdListSchema.min(1).optional(),
      })
      .strict(),
  )
  .min(1)
  .max(ACTIVITY_AUDIENCE_KINDS.length)
  .superRefine((audiences, context) => {
    const issue = (message: string) =>
      context.addIssue({ code: z.ZodIssueCode.custom, message });
    if (
      new Set(audiences.map((audience) => audience.kind)).size !==
      audiences.length
    )
      issue('List each kind of audience once.');
    for (const audience of audiences) {
      const wide = ACTIVITY_WIDE_AUDIENCES.includes(audience.kind);
      if (wide && audiences.length > 1)
        issue('The whole school, or teachers and staff, stands alone.');
      if (wide === (audience.targetIds !== undefined))
        issue(
          wide ? 'This audience takes no targets.' : 'Choose who is meant.',
        );
    }
  });

const eventShape = {
  name: TitleSchema,
  kind: ActivityEventKindSchema,
  start: DateTimeSchema,
  end: DateTimeSchema,
  venue: text(CALENDAR_PLACE_MAX).nullish(),
  audiences: ActivityAudienceListSchema,
  description: LongTextSchema.nullish(),
  teacherIds: z.array(IdSchema).min(1).max(ACTIVITY_TEACHERS_MAX),
};
// Wrong dates are ACTIVITIES_EVENT_INVALID, so use activityEventDatesError() on
// the event as it will be saved.
export const CreateActivityEventSchema = z.object(eventShape).strict();
export const UpdateActivityEventSchema = CreateActivityEventSchema.partial();

export function activityEventDatesError(
  start: string,
  end: string,
): 'ACTIVITIES_EVENT_INVALID' | null {
  return Date.parse(end) > Date.parse(start)
    ? null
    : 'ACTIVITIES_EVENT_INVALID';
}

export const ActivityEventSchema = z.object({
  id: IdSchema,
  name: z.string(),
  kind: ActivityEventKindSchema,
  start: DateTimeSchema,
  end: DateTimeSchema,
  venue: z.string().nullable(),
  description: z.string().nullable(),
  state: ActivityEventStateSchema,
  audiences: z.array(
    z.object({
      kind: ActivityAudienceKindSchema,
      targets: z.array(NamedRefSchema),
    }),
  ),
  teachersInCharge: z.array(ActivityTeacherSchema),
  returnComment: z.string().nullable(),
  cancelReason: z.string().nullable(),
  /** Set from approval on. */
  calendarEntryId: IdSchema.nullable(),
  registration: z.object({
    open: z.boolean(),
    deadline: DateTimeSchema.nullable(),
    /** Both empty means the audience. */
    eligibility: z.object({
      grades: z.array(NamedRefSchema),
      houses: z.array(NamedRefSchema),
    }),
    places: z.number().int().positive().nullable(),
    registered: z.number().int().nonnegative(),
  }),
});
export const ActivityEventListSchema = paginated(ActivityEventSchema);
export const ActivityEventQuerySchema = ListQuerySchema.extend({
  state: ActivityEventStateSchema.optional(),
  kind: ActivityEventKindSchema.optional(),
  from: DateSchema.optional(),
  to: DateSchema.optional(),
});

export const ReturnActivityEventSchema = z
  .object({ comment: ReasonSchema })
  .strict();
export const CancelActivityEventSchema = z
  .object({ reason: ReasonSchema })
  .strict();
/** The approval has no body; this asks for a draft announcement (ACT-12). */
export const ApproveActivityEventQuerySchema = z.object({
  draftAnnouncement: queryBoolean.optional(),
});
export const ActivityEventApprovedSchema = z.object({
  event: ActivityEventSchema,
  announcementId: IdSchema.nullable(),
});

// Registration and consent
export const SetActivityRegistrationSchema = z
  .object({
    open: z.boolean(),
    deadline: DateTimeSchema.nullish(),
    eligibility: z
      .object({
        gradeIds: ActivityIdListSchema.optional(),
        houseIds: ActivityIdListSchema.optional(),
      })
      .strict()
      .optional(),
    places: z.number().int().min(1).max(ACTIVITY_EVENT_PLACES_MAX).nullish(),
  })
  .strict();

export const ActivityConsentSchema = z.object({
  studentId: IdSchema,
  received: z.boolean(),
  date: DateSchema.nullable(),
});

export const ActivityRegistrationSchema = z.object({
  id: IdSchema,
  eventId: IdSchema,
  student: ActivityStudentRefSchema,
  state: ActivityRegistrationStateSchema,
  registeredBy: ActivityActorSchema,
  registeredAt: DateTimeSchema,
  /** Trips only; null until it is recorded. */
  consent: ActivityConsentSchema.nullable(),
  items: z.array(NamedRefSchema),
});
export const ActivityRegistrationListSchema = paginated(
  ActivityRegistrationSchema,
);
export const ActivityRegistrationQuerySchema = ListQuerySchema.extend({
  state: ActivityRegistrationStateSchema.optional(),
});
/** Leave studentId out to register yourself. */
export const RegisterActivityEventSchema = z
  .object({
    studentId: IdSchema.optional(),
    itemIds: ActivityIdListSchema.optional(),
  })
  .strict();

export const RecordActivityConsentsSchema = z
  .array(
    z
      .object({
        studentId: IdSchema,
        received: z.boolean(),
        date: DateSchema.optional(),
      })
      .strict()
      .refine((consent) => consent.received === (consent.date !== undefined), {
        message: 'Give the date when consent was received, and only then.',
        path: ['date'],
      }),
  )
  .min(1)
  .max(ACTIVITY_IDS_MAX)
  .refine(
    (rows) => new Set(rows.map((row) => row.studentId)).size === rows.length,
    'List each student once.',
  );
export const ActivityConsentListSchema = z.array(ActivityConsentSchema);

// Items, entrants and results
const itemShape = {
  name: TitleSchema,
  gradeIds: ActivityIdListSchema.optional(),
  houseLimit: z.number().int().min(1).max(ACTIVITY_IDS_MAX).nullish(),
  placesRecorded: z.number().int().min(1).max(ACTIVITY_PLACE_MAX).optional(),
};
export const CreateActivityItemSchema = z.object(itemShape).strict();
export const UpdateActivityItemSchema = CreateActivityItemSchema.partial();

export const ActivityItemResultSchema = z.object({
  place: z.number().int().positive(),
  student: ActivityStudentRefSchema,
});
export const ActivityItemSchema = z.object({
  id: IdSchema,
  eventId: IdSchema,
  name: z.string(),
  grades: z.array(NamedRefSchema),
  houseLimit: z.number().int().positive().nullable(),
  placesRecorded: z.number().int().positive(),
  entrants: z.array(ActivityStudentRefSchema),
  results: z.array(ActivityItemResultSchema),
});
export const ActivityItemListSchema = paginated(ActivityItemSchema);

export const SetActivityEntrantsSchema = z
  .object({
    studentIds: ActivityIdListSchema.refine(
      (ids) => new Set(ids).size === ids.length,
      'List each student once.',
    ),
  })
  .strict();

// A repeated place is ACTIVITIES_RESULT_INVALID: use activityResultError().
// An empty list takes the results back.
export const RecordActivityResultsSchema = z
  .array(
    z
      .object({
        place: z.number().int().min(1).max(ACTIVITY_PLACE_MAX),
        studentId: IdSchema,
      })
      .strict(),
  )
  .max(ACTIVITY_PLACE_MAX);

export function activityResultError(
  rows: readonly { place: number; studentId: string }[],
): 'ACTIVITIES_RESULT_INVALID' | null {
  const places = new Set(rows.map((row) => row.place)).size;
  const students = new Set(rows.map((row) => row.studentId)).size;
  return places === rows.length && students === rows.length
    ? null
    : 'ACTIVITIES_RESULT_INVALID';
}

export const ActivityResultsSavedSchema = z.object({
  item: ActivityItemSchema,
  pointEntries: z.array(ActivityPointEntrySchema),
});

// The report. The number who took part is counted, not typed.
export const ActivityEventReportSchema = z.object({
  eventId: IdSchema,
  text: z.string().nullable(),
  writtenBy: ActivityActorSchema.nullable(),
  writtenAt: DateTimeSchema.nullable(),
  takenPart: z.number().int().nonnegative(),
  results: z.array(ActivityItemResultSchema.extend({ item: NamedRefSchema })),
});
export const SetActivityEventReportSchema = z
  .object({ text: LongTextSchema })
  .strict();
