import { z } from 'zod';

export const CalendarDateKindEnum = z.enum(['CLOSED', 'EXTRA_SCHOOL_DAY']);
export const WeeklySchoolDaysSchema = z
  .object({
    days: z.array(z.number().int().min(1).max(7)).min(1).max(7),
  })
  .strict();
export type WeeklySchoolDaysData = z.infer<typeof WeeklySchoolDaysSchema>;
export const CalendarDateInputSchema = z
  .object({
    date: z.string().regex(/^\d{4}-\d{2}-\d{2}$/),
    kind: CalendarDateKindEnum,
    name: z.string().trim().min(1).max(120),
    wholeSchool: z.boolean(),
    grades: z.array(z.number().int().min(1).max(13)).default([]),
    classIds: z.array(z.string().min(1)).default([]),
  })
  .strict();
export type CalendarDateInputData = z.infer<typeof CalendarDateInputSchema>;
export const CalendarDateSchema = z.object({
  id: z.string(),
  date: z.string(),
  kind: CalendarDateKindEnum,
  name: z.string(),
  wholeSchool: z.boolean(),
  grades: z.array(z.number().int()),
  classIds: z.array(z.string()),
});
export const SchoolDaysSchema = z.object({
  weeklyDays: z.array(z.number().int().min(1).max(7)),
  dates: z.array(CalendarDateSchema),
});
