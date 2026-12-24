import { z } from 'zod';
import {
  IdSchema,
  NamedRefSchema,
  text,
  TimeSchema,
} from '../../shared/primitives.ts';
import { CalendarWeekdaySchema } from '../calendar/days.ts';

export const TIMETABLE_SLOT_KINDS = ['TEACHING', 'INTERVAL', 'OTHER'] as const;
export const TIMETABLE_ENTRY_KINDS = ['LESSON', 'ACTIVITY', 'SPLIT'] as const;
export const TIMETABLE_MEDIUMS = ['SINHALA', 'TAMIL', 'ENGLISH'] as const;
export const TimetableEntryKindSchema = z.enum(TIMETABLE_ENTRY_KINDS);

// The documents set no sizes; these are the chosen limits.
export const TIMETABLE_NAME_MAX = 80;
export const TIMETABLE_NOTE_MAX = 200;

export const timetableUnique = (values: readonly (string | number)[]) =>
  new Set(values).size === values.length;
export const TimetableIdListSchema = z
  .array(IdSchema)
  .max(100)
  .refine(timetableUnique, 'An item is listed twice.');
/** One or several IDs in a query string. */
export const TimetableQueryIdsSchema = z
  .union([IdSchema, z.array(IdSchema)])
  .transform((value) => (Array.isArray(value) ? value : [value]));

export const TimetableTimesSchema = z
  .object({ start: TimeSchema, end: TimeSchema })
  .strict()
  .refine(
    (value) => value.end > value.start,
    'The end is not after the start.',
  );

export const TimetableStaffRefSchema = z.object({
  staffId: IdSchema,
  name: z.string(),
});

/** A lesson, activity or group as it is sent. partId keeps an existing part, and so its group. */
export const TimetablePartInputSchema = z
  .object({
    partId: IdSchema.optional(),
    name: text(TIMETABLE_NAME_MAX).optional(),
    subjectId: IdSchema.optional(),
    classIds: TimetableIdListSchema.refine(
      (list) => list.length > 0,
      'Choose at least one class.',
    ),
    teacherIds: TimetableIdListSchema,
    roomId: IdSchema.optional(),
    medium: z.enum(TIMETABLE_MEDIUMS).optional(),
  })
  .strict();
export type TimetablePartInput = z.infer<typeof TimetablePartInputSchema>;

/** TIM-04, TIM-05: what an entry of each kind holds. */
export function timetablePartRules(
  value: {
    kind?: (typeof TIMETABLE_ENTRY_KINDS)[number];
    parts?: TimetablePartInput[];
  },
  ctx: z.RefinementCtx,
): void {
  const { kind, parts } = value;
  if (kind === undefined || parts === undefined) return;
  const problem = (message: string) =>
    ctx.addIssue({ code: z.ZodIssueCode.custom, path: ['parts'], message });
  if (kind === 'SPLIT' ? parts.length < 2 : parts.length !== 1) {
    problem(
      kind === 'SPLIT'
        ? 'A split has two or more groups.'
        : 'A lesson or activity has one part.',
    );
  }
  for (const part of parts) {
    if (kind !== 'ACTIVITY' && !part.subjectId) problem('Choose a subject.');
    if (kind === 'ACTIVITY' && part.subjectId)
      problem('An activity has no subject.');
    if (kind !== 'LESSON' && !part.name) problem('Give a name.');
    if (kind !== 'SPLIT' && part.medium)
      problem('Only a group is for one medium.');
  }
  if (!timetableUnique(parts.flatMap((part) => part.teacherIds)))
    problem('A teacher is in two groups.');
  if (!timetableUnique(parts.flatMap((part) => part.roomId ?? [])))
    problem('A room is used by two groups.');
}

export const TimetablePartSchema = z.object({
  id: IdSchema,
  name: z.string().nullable(),
  subject: NamedRefSchema.nullable(),
  classes: z.array(NamedRefSchema),
  teachers: z.array(TimetableStaffRefSchema),
  room: NamedRefSchema.nullable(),
  medium: z.enum(TIMETABLE_MEDIUMS).nullable(),
  groupId: IdSchema.nullable(),
});

export const TimetableClashSchema = z.object({
  kind: z.enum(['TEACHER', 'STUDENT', 'CLASS', 'ROOM', 'OUTSIDE_PERIOD']),
  weekday: CalendarWeekdaySchema,
  start: TimeSchema,
  end: TimeSchema,
  withSection: NamedRefSchema.nullable(),
  message: z.string(),
});
export const TIMETABLE_WARNINGS = [
  'WORKLOAD',
  'UNAVAILABLE',
  'ROOM_TOO_SMALL',
  'NO_TEACHER',
  'DAILY_RELIEF_LIMIT',
  'EMPTY_PERIOD',
  'NO_GROUP',
] as const;
export const TimetableWarningSchema = z.object({
  code: z.enum(TIMETABLE_WARNINGS),
  message: z.string(),
});
