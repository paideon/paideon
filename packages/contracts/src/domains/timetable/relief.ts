import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  LongTextSchema,
  NamedRefSchema,
  TimeSchema,
} from '../../shared/primitives.ts';
import { TimetableStaffRefSchema, TimetableWarningSchema } from './common.ts';

export const TIMETABLE_COVER_OUTCOMES = [
  'RELIEF_TEACHER',
  'JOINED',
  'SELF_STUDY',
  'CANCELLED',
] as const;

export const TimetableDateQuerySchema = z.object({ date: DateSchema }).strict();

export const ArrangeTimetableCoverSchema = z
  .object({
    date: DateSchema,
    partId: IdSchema,
    awayStaffId: IdSchema.optional(),
    outcome: z.enum(TIMETABLE_COVER_OUTCOMES),
    staffId: IdSchema.optional(),
    joinedPartId: IdSchema.optional(),
    instructions: LongTextSchema.optional(),
  })
  .strict()
  .superRefine((value, ctx) => {
    const problem = (path: string, message: string) =>
      ctx.addIssue({ code: z.ZodIssueCode.custom, path: [path], message });
    if (value.outcome === 'RELIEF_TEACHER' && !value.staffId)
      problem('staffId', 'Choose the teacher.');
    if (
      (value.outcome === 'JOINED' || value.outcome === 'CANCELLED') &&
      value.staffId
    )
      problem('staffId', 'No teacher is chosen here.');
    if ((value.outcome === 'JOINED') !== Boolean(value.joinedPartId))
      problem('joinedPartId', 'Name the lesson joined, only when joining.');
    if (value.joinedPartId === value.partId)
      problem('joinedPartId', 'A lesson cannot join itself.');
    if (value.staffId && value.staffId === value.awayStaffId)
      problem('staffId', 'That teacher is away.');
  });

export const TimetableCoverSchema = z.object({
  id: IdSchema,
  date: DateSchema,
  partId: IdSchema,
  awayTeacher: TimetableStaffRefSchema.nullable(),
  outcome: z.enum(TIMETABLE_COVER_OUTCOMES),
  teacher: TimetableStaffRefSchema.nullable(),
  joinedPartId: IdSchema.nullable(),
  instructions: z.string().nullable(),
  cancelledAt: DateTimeSchema.nullable(),
});
export const TimetableCoverResultSchema = z.object({
  arrangement: TimetableCoverSchema,
  warnings: z.array(TimetableWarningSchema),
  /** The teacher away is a class teacher and someone must take the register (TIM-30). */
  registerChoiceNeeded: z.boolean(),
});

export const AddTimetableCoverNeedSchema = z
  .object({
    staffId: IdSchema,
    date: DateSchema,
    start: TimeSchema.optional(),
    end: TimeSchema.optional(),
  })
  .strict()
  .refine(
    (v) => Boolean(v.start) === Boolean(v.end),
    'Give both times or neither.',
  )
  .refine(
    (v) => !v.start || !v.end || v.end > v.start,
    'The end is not after the start.',
  );
export const TimetableCoverNeedSchema = z.object({
  id: IdSchema,
  teacher: TimetableStaffRefSchema,
  date: DateSchema,
  start: TimeSchema.nullable(),
  end: TimeSchema.nullable(),
  removedAt: DateTimeSchema.nullable(),
});

const timetableReliefLessonShape = {
  partId: IdSchema,
  start: TimeSchema,
  end: TimeSchema,
  classes: z.array(NamedRefSchema),
  subject: NamedRefSchema.nullable(),
  name: z.string().nullable(),
  room: NamedRefSchema.nullable(),
};
export const TimetableReliefDaySchema = z.object({
  date: DateSchema,
  lessons: z.array(
    z.object({
      ...timetableReliefLessonShape,
      awayTeacher: TimetableStaffRefSchema.nullable(),
      /** False when another of its teachers is present (TIM-26). */
      needsCover: z.boolean(),
      arrangement: TimetableCoverSchema.nullable(),
    }),
  ),
  addedTeachers: z.array(TimetableCoverNeedSchema),
});
/** No reason for anyone's absence is shown (TIM-26). */
export const TimetableReliefSheetSchema = z.object({
  date: DateSchema,
  rows: z.array(
    z.object({
      ...timetableReliefLessonShape,
      awayTeacher: TimetableStaffRefSchema.nullable(),
      outcome: z.enum(TIMETABLE_COVER_OUTCOMES).nullable(),
      teacher: TimetableStaffRefSchema.nullable(),
      instructions: z.string().nullable(),
    }),
  ),
});
export const TimetableSuggestionQuerySchema = z
  .object({
    date: DateSchema,
    partId: IdSchema,
    awayStaffId: IdSchema.optional(),
  })
  .strict();
export const TimetableSuggestionsSchema = z.object({
  teachers: z.array(
    z.object({
      staffId: IdSchema,
      name: z.string(),
      reason: z.enum(['SAME_SUBJECT', 'SAME_CLASS', 'FEWEST_RELIEF']),
      reliefPeriodsLast30Days: z.number().int().nonnegative(),
      warnings: z.array(TimetableWarningSchema),
    }),
  ),
});

export const TimetableReliefReportQuerySchema = ListQuerySchema.extend({
  from: DateSchema,
  to: DateSchema,
}).refine((value) => value.to >= value.from, 'The end is before the start.');
export const TimetableReliefReportSchema = paginated(
  TimetableStaffRefSchema.extend({
    reliefPeriods: z.number().int().nonnegative(),
    supervisionPeriods: z.number().int().nonnegative(),
  }),
).extend({
  cancelledLessons: z.array(
    z.object({
      date: DateSchema,
      start: TimeSchema,
      classes: z.array(NamedRefSchema),
      subject: NamedRefSchema.nullable(),
    }),
  ),
});
