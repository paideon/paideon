// Special days, extra school days and one-day changes.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  NamedRefSchema,
  text,
  TimeSchema,
} from '../../shared/primitives.ts';
import { CalendarWeekdaySchema } from '../calendar/days.ts';
import {
  TIMETABLE_NAME_MAX,
  TimetableEntryKindSchema,
  TimetableIdListSchema,
  TimetablePartInputSchema,
  timetablePartRules,
  TimetablePartSchema,
  TimetableTimesSchema,
  timetableUnique,
  TimetableWarningSchema,
} from './common.ts';

// ───── Extra school days (TIM-22) ─────
export const TimetableExtraDayQuerySchema = ListQuerySchema.extend({
  from: DateSchema.optional(),
  to: DateSchema.optional(),
});
export const TimetableExtraDaySchema = z.object({
  dateId: IdSchema,
  date: DateSchema,
  name: z.string(),
  classes: z.array(
    z.object({
      class: NamedRefSchema,
      followsWeekday: CalendarWeekdaySchema.nullable(),
      specialDayId: IdSchema.nullable(),
    }),
  ),
});
export const TimetableExtraDayListSchema = paginated(TimetableExtraDaySchema);
export const SetTimetableExtraDaySchema = z
  .array(
    z
      .object({
        classIds: TimetableIdListSchema.refine(
          (list) => list.length > 0,
          'Choose at least one class.',
        ),
        followsWeekday: CalendarWeekdaySchema.optional(),
        specialDayId: IdSchema.optional(),
      })
      .strict()
      .refine(
        (value) =>
          Boolean(value.followsWeekday) !== Boolean(value.specialDayId),
        'Give a weekday or a special day timetable.',
      ),
  )
  .refine(
    (list) => timetableUnique(list.flatMap((i) => i.classIds)),
    'A class is listed twice.',
  );

// ───── Special days (TIM-23) ─────
export const TIMETABLE_SPECIAL_DAY_STATES = [
  'DRAFT',
  'PUBLISHED',
  'REMOVED',
] as const;
const TimetableSpecialEntryInputSchema = z
  .object({
    id: IdSchema.optional(),
    start: TimeSchema,
    end: TimeSchema,
    kind: TimetableEntryKindSchema,
    parts: z.array(TimetablePartInputSchema).min(1).max(20),
  })
  .strict()
  .refine((value) => value.end > value.start, 'The end is not after the start.')
  .superRefine(timetablePartRules);

const timetableSpecialDayShape = {
  date: DateSchema,
  name: text(TIMETABLE_NAME_MAX),
  classIds: TimetableIdListSchema.refine(
    (list) => list.length > 0,
    'Choose at least one class.',
  ),
  entries: z.array(TimetableSpecialEntryInputSchema).max(500),
};
export const CreateTimetableSpecialDaySchema = z
  .object(timetableSpecialDayShape)
  .strict();
export const UpdateTimetableSpecialDaySchema = z
  .object(timetableSpecialDayShape)
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');
export const TimetableSpecialDayQuerySchema = ListQuerySchema.extend({
  from: DateSchema.optional(),
  to: DateSchema.optional(),
  state: z.enum(TIMETABLE_SPECIAL_DAY_STATES).optional(),
});
export const TimetableSpecialDaySchema = z.object({
  id: IdSchema,
  date: DateSchema,
  name: z.string(),
  state: z.enum(TIMETABLE_SPECIAL_DAY_STATES),
  classes: z.array(NamedRefSchema),
  entries: z.array(
    z.object({
      id: IdSchema,
      start: TimeSchema,
      end: TimeSchema,
      kind: TimetableEntryKindSchema,
      parts: z.array(TimetablePartSchema),
    }),
  ),
});
export const TimetableSpecialDayListSchema = paginated(
  TimetableSpecialDaySchema,
);

// ───── One-day changes (TIM-25) ─────
export const TIMETABLE_CHANGE_KINDS = [
  'SWAP',
  'MOVE',
  'CANCEL',
  'EXTRA',
] as const;
const TimetableNewTimeSchema = z.union([
  z.object({ slotId: IdSchema }).strict(),
  TimetableTimesSchema,
]);

export const CreateTimetableChangeSchema = z
  .object({
    date: DateSchema,
    kind: z.enum(TIMETABLE_CHANGE_KINDS),
    /** Weekly or special day entries; two for a swap. */
    entryIds: TimetableIdListSchema.optional(),
    newTime: TimetableNewTimeSchema.optional(),
    newRoomId: IdSchema.optional(),
    extraPart: TimetablePartInputSchema.omit({
      partId: true,
      medium: true,
    }).optional(),
  })
  .strict()
  .superRefine((value, ctx) => {
    const problem = (path: string, message: string) =>
      ctx.addIssue({ code: z.ZodIssueCode.custom, path: [path], message });
    const entries = value.entryIds?.length ?? 0;
    const needed = value.kind === 'EXTRA' ? 0 : value.kind === 'SWAP' ? 2 : 1;
    if (entries !== needed)
      problem('entryIds', `This change takes ${needed} lesson(s).`);
    if (value.kind === 'MOVE' && !value.newTime && !value.newRoomId)
      problem('newTime', 'Give a new time or room.');
    if (value.kind === 'EXTRA') {
      if (!value.newTime) problem('newTime', 'Give the time.');
      if (!value.extraPart) problem('extraPart', 'Describe the lesson.');
      else if (!value.extraPart.subjectId && !value.extraPart.name)
        problem('extraPart', 'Give a subject or a name.');
    } else if (value.extraPart)
      problem('extraPart', 'Only an extra lesson has its own part.');
    if (
      (value.kind === 'SWAP' || value.kind === 'CANCEL') &&
      (value.newTime || value.newRoomId)
    ) {
      problem('newTime', 'This change takes no new time or room.');
    }
  });
export const TimetableChangeQuerySchema = ListQuerySchema.extend({
  date: DateSchema,
});
export const TimetableChangeSchema = z.object({
  id: IdSchema,
  date: DateSchema,
  kind: z.enum(TIMETABLE_CHANGE_KINDS),
  entryIds: z.array(IdSchema),
  newStart: TimeSchema.nullable(),
  newEnd: TimeSchema.nullable(),
  newRoom: NamedRefSchema.nullable(),
  extraPart: TimetablePartSchema.nullable(),
  removedAt: DateTimeSchema.nullable(),
  warnings: z.array(TimetableWarningSchema),
});
export const TimetableChangeListSchema = paginated(TimetableChangeSchema);
