// What people see: a day or week of a class, teacher, room or themselves.

import { z } from 'zod';
import {
  DateSchema,
  IdSchema,
  NamedRefSchema,
  TimeSchema,
} from '../../shared/primitives.ts';
import { TimetableEntryKindSchema, TimetableStaffRefSchema } from './common.ts';
import { TIMETABLE_CHANGE_KINDS } from './dates.ts';
import { TIMETABLE_COVER_OUTCOMES } from './relief.ts';

export const TIMETABLE_SPANS = ['day', 'week'] as const;
/** `date` alone is that day; with view=week, the week holding it. */
export const TimetableViewQuerySchema = z
  .object({
    date: DateSchema.optional(),
    view: z.enum(TIMETABLE_SPANS).default('day'),
  })
  .strict();

export const TimetableLessonSchema = z.object({
  source: z.enum(['WEEKLY', 'SPECIAL', 'EXAMINATION', 'EXTRA']),
  partId: IdSchema.nullable(),
  entryId: IdSchema.nullable(),
  start: TimeSchema,
  end: TimeSchema,
  kind: TimetableEntryKindSchema.nullable(),
  subject: NamedRefSchema.nullable(),
  name: z.string().nullable(),
  classes: z.array(NamedRefSchema),
  teachers: z.array(TimetableStaffRefSchema),
  room: NamedRefSchema.nullable(),
  change: z.enum(TIMETABLE_CHANGE_KINDS).nullable(),
  cover: z
    .object({
      outcome: z.enum(TIMETABLE_COVER_OUTCOMES),
      teacher: TimetableStaffRefSchema.nullable(),
      instructions: z.string().nullable(),
    })
    .nullable(),
});
export const TimetableViewSchema = z.object({
  days: z.array(
    z.object({
      date: DateSchema,
      schoolDay: z.boolean(),
      lessons: z.array(TimetableLessonSchema),
    }),
  ),
  /** The start date of a published version not yet in force (TIM-17). */
  upcomingFrom: DateSchema.nullable(),
});

export const TimetableGridQuerySchema = z
  .object({ date: DateSchema, sectionId: IdSchema.optional() })
  .strict();
export const TimetableGridSchema = z.object({
  date: DateSchema,
  classes: z.array(
    z.object({
      class: NamedRefSchema,
      lessons: z.array(TimetableLessonSchema),
    }),
  ),
});
export const TimetableFreeQuerySchema = z
  .object({ date: DateSchema, start: TimeSchema, end: TimeSchema })
  .strict()
  .refine(
    (value) => value.end > value.start,
    'The end is not after the start.',
  );

export const TIMETABLE_PRINTS = [
  'mine',
  'class',
  'teacher',
  'room',
  'grid',
  'relief-sheet',
  'relief-report',
] as const;
export const TimetablePrintQuerySchema = z
  .object({
    what: z.enum(TIMETABLE_PRINTS),
    /** The class, staff member or room. */
    id: IdSchema.optional(),
    sectionId: IdSchema.optional(),
    date: DateSchema.optional(),
    view: z.enum(TIMETABLE_SPANS).optional(),
    from: DateSchema.optional(),
    to: DateSchema.optional(),
  })
  .strict()
  .refine(
    (v) => !['class', 'teacher', 'room'].includes(v.what) || Boolean(v.id),
    'Say which one.',
  )
  .refine(
    (v) => v.what !== 'relief-report' || (Boolean(v.from) && Boolean(v.to)),
    'Give the dates.',
  );
export const TimetableExportQuerySchema = z
  .object({
    yearId: IdSchema.optional(),
    sectionId: IdSchema.optional(),
    date: DateSchema.optional(),
  })
  .strict();
