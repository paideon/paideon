import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  IdSchema,
  NamedRefSchema,
  text,
  TimeSchema,
} from '../../shared/primitives.ts';
import { CalendarWeekdaySchema } from '../calendar/days.ts';
import {
  TIMETABLE_NAME_MAX,
  TIMETABLE_NOTE_MAX,
  TIMETABLE_SLOT_KINDS,
  timetableUnique,
} from './common.ts';

// ───── Period patterns (TIM-02) ─────
const TimetableSlotInputSchema = z
  .object({
    /** Kept when an existing slot is changed. */
    id: IdSchema.optional(),
    kind: z.enum(TIMETABLE_SLOT_KINDS),
    name: text(TIMETABLE_NAME_MAX).optional(),
    start: TimeSchema,
    end: TimeSchema,
  })
  .strict()
  .refine((slot) => slot.end > slot.start, 'The end is not after the start.')
  .refine(
    (slot) => slot.kind !== 'OTHER' || Boolean(slot.name),
    'Name the slot.',
  );

const TimetablePatternDayInputSchema = z
  .object({
    weekday: CalendarWeekdaySchema,
    morningEnds: TimeSchema,
    slots: z.array(TimetableSlotInputSchema).min(1).max(40),
  })
  .strict()
  .refine((day) => {
    const sorted = [...day.slots].sort((a, b) =>
      a.start.localeCompare(b.start),
    );
    return sorted.every(
      (slot, i) => i === 0 || slot.start >= sorted[i - 1]!.end,
    );
  }, 'Slots overlap.');

const timetablePatternShape = {
  name: text(TIMETABLE_NAME_MAX),
  days: z
    .array(TimetablePatternDayInputSchema)
    .min(1)
    .refine(
      (days) => timetableUnique(days.map((d) => d.weekday)),
      'A weekday is listed twice.',
    ),
};
export const CreateTimetablePatternSchema = z
  .object(timetablePatternShape)
  .strict();
export const UpdateTimetablePatternSchema = z
  .object(timetablePatternShape)
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');

export const TimetableSlotSchema = z.object({
  id: IdSchema,
  kind: z.enum(TIMETABLE_SLOT_KINDS),
  name: z.string().nullable(),
  start: TimeSchema,
  end: TimeSchema,
});
export const TimetablePatternSchema = z.object({
  id: IdSchema,
  name: z.string(),
  archived: z.boolean(),
  days: z.array(
    z.object({
      weekday: CalendarWeekdaySchema,
      morningEnds: TimeSchema,
      slots: z.array(TimetableSlotSchema),
    }),
  ),
});
export const TimetablePatternListSchema = paginated(TimetablePatternSchema);

// ───── Settings ─────
export const TimetableSettingsSchema = z.object({
  freePeriodsAllowed: z.boolean(),
  dailyReliefLimit: z.number().int().min(1).nullable(),
});
export const UpdateTimetableSettingsSchema = z
  .object({
    freePeriodsAllowed: z.boolean(),
    dailyReliefLimit: z.number().int().min(1).max(20).nullable(),
  })
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');

// ───── Class setup (TIM-02, TIM-08) ─────
export const TimetableClassSetupQuerySchema = ListQuerySchema.extend({
  yearId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
});
export const TimetableClassSetupSchema = z.object({
  classId: IdSchema,
  className: z.string(),
  pattern: NamedRefSchema.nullable(),
  homeRoom: NamedRefSchema.nullable(),
});
export const TimetableClassSetupListSchema = paginated(
  TimetableClassSetupSchema,
);
export const SetTimetableClassSetupSchema = z
  .object({ patternId: IdSchema, homeRoomId: IdSchema.nullish() })
  .strict();

// ───── Subject periods (TIM-07) ─────
const TimetableSubjectPeriodListSchema = z
  .array(
    z
      .object({
        subjectId: IdSchema,
        periodsPerWeek: z.number().int().min(1).max(60),
      })
      .strict(),
  )
  .max(100)
  .refine(
    (list) => timetableUnique(list.map((i) => i.subjectId)),
    'A subject is listed twice.',
  );
export const SetTimetableGradePeriodsSchema = TimetableSubjectPeriodListSchema;
export const SetTimetableClassPeriodsSchema = z.union([
  TimetableSubjectPeriodListSchema,
  z.object({ copyGradeList: z.literal(true) }).strict(),
]);
export const TimetableSubjectPeriodsQuerySchema = ListQuerySchema.extend({
  yearId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
});
export const TimetableSubjectPeriodsSchema = z.object({
  target: z.enum(['GRADE', 'CLASS']),
  targetId: IdSchema,
  name: z.string(),
  items: z.array(
    z.object({ subject: NamedRefSchema, periodsPerWeek: z.number().int() }),
  ),
});
export const TimetableSubjectPeriodsListSchema = paginated(
  TimetableSubjectPeriodsSchema,
);

// ───── Unavailability (TIM-09) ─────
const timetableTime = z
  .object({
    weekday: CalendarWeekdaySchema,
    start: TimeSchema,
    end: TimeSchema,
    note: text(TIMETABLE_NOTE_MAX).optional(),
  })
  .strict()
  .refine(
    (value) => value.end > value.start,
    'The end is not after the start.',
  );
export const SetTimetableUnavailabilitySchema = z.array(timetableTime).max(100);
export const TimetableUnavailabilitySchema = z.object({
  staffId: IdSchema,
  name: z.string(),
  times: z.array(
    z.object({
      weekday: CalendarWeekdaySchema,
      start: TimeSchema,
      end: TimeSchema,
      note: z.string().nullable(),
    }),
  ),
});
export const TimetableUnavailabilityListSchema = paginated(
  TimetableUnavailabilitySchema,
);
