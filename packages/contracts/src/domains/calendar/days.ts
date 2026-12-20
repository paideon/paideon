// School days, national holidays and categories.

import { z } from 'zod';
import {
  ListQuerySchema,
  paginated,
  queryBoolean,
} from '../../shared/pagination.ts';
import {
  ColourSchema,
  DateSchema,
  IdSchema,
  NamedRefSchema,
  text,
  TitleSchema,
  YearNumberSchema,
} from '../../shared/primitives.ts';

export const CALENDAR_WEEKDAYS = [
  'MONDAY',
  'TUESDAY',
  'WEDNESDAY',
  'THURSDAY',
  'FRIDAY',
  'SATURDAY',
  'SUNDAY',
] as const;
export const CalendarWeekdaySchema = z.enum(CALENDAR_WEEKDAYS);
export const CALENDAR_DEFAULT_WEEKLY_DAYS = [
  'MONDAY',
  'TUESDAY',
  'WEDNESDAY',
  'THURSDAY',
  'FRIDAY',
] as const;
export const CALENDAR_DATE_KINDS = ['CLOSED', 'EXTRA_SCHOOL_DAY'] as const;
export const CalendarDateKindSchema = z.enum(CALENDAR_DATE_KINDS);

const calendarUnique = (values: readonly string[]) =>
  new Set(values).size === values.length;
export const CalendarIdListSchema = z
  .array(IdSchema)
  .max(500)
  .refine(calendarUnique, 'An item is listed twice.');

// ───── School days (CAL-05 to CAL-07) ─────
export const CalendarDateSchema = z.object({
  id: IdSchema,
  date: DateSchema,
  kind: CalendarDateKindSchema,
  name: z.string(),
  wholeSchool: z.boolean(),
  grades: z.array(NamedRefSchema),
  classes: z.array(NamedRefSchema),
  nationalHolidayId: IdSchema.nullable(),
});
export const CalendarSchoolDaysQuerySchema = ListQuerySchema.extend({
  from: DateSchema,
  to: DateSchema,
  gradeId: IdSchema.optional(),
  classId: IdSchema.optional(),
}).refine((value) => value.to >= value.from, 'The end is before the start.');
export const CalendarSchoolDaysSchema = paginated(CalendarDateSchema).extend({
  weeklyDays: z.array(CalendarWeekdaySchema),
});

export const SetCalendarWeeklyDaysSchema = z
  .object({
    days: z
      .array(CalendarWeekdaySchema)
      .min(1)
      .refine(calendarUnique, 'A day is listed twice.'),
    confirm: z.boolean().optional(),
  })
  .strict();
export const CalendarWeeklyDaysSchema = z.object({
  weeklyDays: z.array(CalendarWeekdaySchema),
  affectedRegisters: z.number().int().nonnegative(),
});

/** Leave out both gradeIds and classIds for the whole school. */
export const AddCalendarDateSchema = z
  .object({
    date: DateSchema,
    kind: CalendarDateKindSchema,
    name: TitleSchema,
    gradeIds: CalendarIdListSchema.refine(
      (list) => list.length > 0,
      'Choose at least one.',
    ).optional(),
    classIds: CalendarIdListSchema.refine(
      (list) => list.length > 0,
      'Choose at least one.',
    ).optional(),
    confirm: z.boolean().optional(),
  })
  .strict();
export const RemoveCalendarDateSchema = z
  .object({ confirm: z.boolean().optional() })
  .strict();
export const CalendarDateResultSchema = z.object({
  date: CalendarDateSchema,
  affectedRegisters: z.number().int().nonnegative(),
});

// ───── National holidays (CAL-08, CAL-09) ─────
const CalendarHolidayValueSchema = z.object({
  date: DateSchema,
  name: z.string(),
});
export const CalendarNationalHolidayQuerySchema = z
  .object({ year: YearNumberSchema })
  .strict();
export const CALENDAR_HOLIDAY_CHANGES = ['NEW', 'CHANGED', 'REMOVED'] as const;
export const CalendarNationalHolidaysSchema = z.object({
  holidays: z.array(
    z.object({
      nationalHolidayId: IdSchema,
      date: DateSchema,
      name: z.string(),
      /** The school's record made from it, if there is one. */
      dateId: IdSchema.nullable(),
      /** Another record already covers a class on the date, so it cannot be added. */
      blocked: z.boolean(),
    }),
  ),
  changes: z.array(
    z.object({
      nationalHolidayId: IdSchema,
      change: z.enum(CALENDAR_HOLIDAY_CHANGES),
      /** null means the holiday was removed from the list. */
      published: CalendarHolidayValueSchema.nullable(),
      /** What the school was last shown or holds. */
      current: CalendarHolidayValueSchema.nullable(),
    }),
  ),
});
export const DecideCalendarNationalHolidaysSchema = z
  .object({
    decisions: z
      .array(
        z.object({ nationalHolidayId: IdSchema, accept: z.boolean() }).strict(),
      )
      .min(1)
      .max(100)
      .refine(
        (list) => calendarUnique(list.map((d) => d.nationalHolidayId)),
        'A holiday is listed twice.',
      ),
    confirm: z.boolean().optional(),
  })
  .strict();
export const CalendarNationalHolidayDecisionResultSchema = z.object({
  added: z.array(CalendarDateSchema),
  changed: z.array(CalendarDateSchema),
  removed: z.array(CalendarDateSchema),
  notAdded: z.array(
    z.object({
      nationalHolidayId: IdSchema,
      date: DateSchema,
      name: z.string(),
    }),
  ),
  affectedRegisters: z.number().int().nonnegative(),
});

// ───── Categories (CAL-02) ─────
export const CALENDAR_PROVIDED_CATEGORIES = [
  'HOLIDAY',
  'EXTRA_SCHOOL_DAY',
  'TERM_DATE',
  'EXAMINATION',
  'SCHOOL_EVENT',
  'SPORTS',
  'CULTURAL',
  'TRIP',
  'MEETING',
  'DEADLINE',
  'SPECIAL_DAY',
] as const;
/** Shown from their own records, never chosen for an added entry (CAL-03). */
export const CALENDAR_RECORDED_ELSEWHERE_CATEGORIES = [
  'HOLIDAY',
  'EXTRA_SCHOOL_DAY',
  'TERM_DATE',
] as const;
export const CALENDAR_CATEGORY_NAME_MAX = 60;

export const CalendarCategorySchema = z.object({
  id: IdSchema,
  name: z.string(),
  colour: z.string(),
  provided: z.boolean(),
  providedKey: z.enum(CALENDAR_PROVIDED_CATEGORIES).nullable(),
  archived: z.boolean(),
});
export const CalendarCategoryQuerySchema = ListQuerySchema.extend({
  archived: queryBoolean.optional(),
});
export const CalendarCategoryListSchema = paginated(CalendarCategorySchema);
export const CreateCalendarCategorySchema = z
  .object({ name: text(CALENDAR_CATEGORY_NAME_MAX), colour: ColourSchema })
  .strict();
export const UpdateCalendarCategorySchema = z
  .object({
    name: text(CALENDAR_CATEGORY_NAME_MAX),
    colour: ColourSchema,
    archived: z.boolean(),
  })
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');
