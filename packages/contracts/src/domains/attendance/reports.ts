// Viewing and reports. Every figure is worked out, never stored (ATT-28).

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  IdSchema,
  NamedRefSchema,
} from '../../shared/primitives.ts';
import {
  AttendanceClassStateSchema,
  AttendanceMarkValuesSchema,
  AttendanceStatusSchema,
  AttendanceStudentRefSchema,
} from './common.ts';

const attendanceCount = z.number().int().nonnegative();
const attendancePercentage = z.number().min(0).max(100).nullable();

export const AttendanceTotalsSchema = z.object({
  present: attendanceCount,
  absent: attendanceCount,
  late: attendanceCount,
  excused: attendanceCount,
  officialDuty: attendanceCount,
  markedDays: attendanceCount,
  /** null when no day has a status. */
  percentage: attendancePercentage,
});

export const AttendanceHistoryQuerySchema = ListQuerySchema.extend({
  academicYearId: IdSchema.optional(),
});
export const AttendanceStudentViewSchema = paginated(
  AttendanceMarkValuesSchema.extend({
    date: DateSchema,
    className: z.string(),
  }),
).extend({
  student: AttendanceStudentRefSchema,
  academicYearId: IdSchema,
  /** The years that have attendance, to choose from. */
  years: z.array(NamedRefSchema),
  totals: AttendanceTotalsSchema,
});

export const AttendanceSummaryQuerySchema = ListQuerySchema.extend({
  classId: IdSchema,
});
export const AttendanceSummaryListSchema = paginated(
  z.object({
    student: AttendanceStudentRefSchema,
    percentage: attendancePercentage,
    todayStatus: AttendanceStatusSchema.nullable(),
  }),
);

export const AttendanceFlagListSchema = paginated(
  z.object({
    student: AttendanceStudentRefSchema,
    class: NamedRefSchema,
    /** Set when below the lowest percentage (ATT-31). */
    lowPercentage: z.number().min(0).max(100).nullable(),
    /** Set when the run of absences reaches the school's number. */
    absencesInARow: z.number().int().min(1).nullable(),
  }),
);

export const ATTENDANCE_RANGE_MAX_DAYS = 400;
const attendanceRange = { from: DateSchema, to: DateSchema };
const attendanceRangeRule = (value: { from: string; to: string }) =>
  value.to >= value.from &&
  Date.parse(value.to) - Date.parse(value.from) <=
    ATTENDANCE_RANGE_MAX_DAYS * 86_400_000;
const attendancePart = {
  sectionId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
  classId: IdSchema.optional(),
};
export const AttendanceMonthSchema = z
  .string()
  .regex(/^\d{4}-(0[1-9]|1[0-2])$/, 'Use a month like 2026-01.');

export const AttendanceClassRegisterQuerySchema = z.object({
  classId: IdSchema,
  month: AttendanceMonthSchema,
});
export const AttendanceClassRegisterReportSchema = z.object({
  class: NamedRefSchema,
  month: AttendanceMonthSchema,
  days: z.array(z.object({ date: DateSchema, schoolDay: z.boolean() })),
  students: z.array(
    z.object({
      student: AttendanceStudentRefSchema,
      marks: z.array(
        z.object({ date: DateSchema, status: AttendanceStatusSchema }),
      ),
      totals: AttendanceTotalsSchema,
    }),
  ),
});

export const AttendanceStatisticsQuerySchema = ListQuerySchema.extend({
  ...attendanceRange,
  ...attendancePart,
}).refine(attendanceRangeRule, 'Choose a range of at most 400 days.');
export const AttendanceStatisticsSchema = paginated(
  z.object({
    class: NamedRefSchema,
    grade: NamedRefSchema,
    totals: AttendanceTotalsSchema,
  }),
).extend({
  grades: z.array(
    z.object({ grade: NamedRefSchema, totals: AttendanceTotalsSchema }),
  ),
});

export const AttendanceDailySummaryQuerySchema = ListQuerySchema.extend({
  date: DateSchema,
  ...attendancePart,
});
export const AttendanceDailySummarySchema = paginated(
  z.object({
    class: NamedRefSchema,
    state: AttendanceClassStateSchema,
    totals: AttendanceTotalsSchema,
    unmarked: attendanceCount,
  }),
).extend({
  date: DateSchema,
  classes: z.object({
    holiday: attendanceCount,
    notStarted: attendanceCount,
    incomplete: attendanceCount,
    complete: attendanceCount,
  }),
  overall: AttendanceTotalsSchema,
  unmarked: attendanceCount,
});

export const AttendanceLowQuerySchema = ListQuerySchema.extend(attendancePart);
export const AttendanceLowListSchema = paginated(
  z.object({
    student: AttendanceStudentRefSchema,
    class: NamedRefSchema,
    percentage: z.number().min(0).max(100),
  }),
).extend({ lowestPercentage: z.number().int().min(1).max(100).nullable() });

export const AttendanceMissingQuerySchema = ListQuerySchema.extend({
  ...attendanceRange,
  ...attendancePart,
}).refine(attendanceRangeRule, 'Choose a range of at most 400 days.');
export const AttendanceMissingListSchema = paginated(
  z.object({
    class: NamedRefSchema,
    date: DateSchema,
    state: z.enum(['NOT_STARTED', 'INCOMPLETE']),
  }),
);

export const ATTENDANCE_REPORTS = [
  'class-register',
  'student-history',
  'statistics',
  'daily-summary',
  'low-attendance',
  'missing-registers',
] as const;
export const ATTENDANCE_EXPORT_FORMATS = ['xlsx', 'csv'] as const;
/** The report named, with the same filters as its screen. */
export const AttendanceExportQuerySchema = z
  .object({
    report: z.enum(ATTENDANCE_REPORTS),
    format: z.enum(ATTENDANCE_EXPORT_FORMATS),
    ...attendancePart,
    studentId: IdSchema.optional(),
    academicYearId: IdSchema.optional(),
    month: AttendanceMonthSchema.optional(),
    date: DateSchema.optional(),
    from: DateSchema.optional(),
    to: DateSchema.optional(),
  })
  .superRefine((value, ctx) => {
    const needed = {
      'class-register': ['classId', 'month'],
      'student-history': ['studentId'],
      statistics: ['from', 'to'],
      'daily-summary': ['date'],
      'low-attendance': [],
      'missing-registers': ['from', 'to'],
    } as const;
    for (const field of needed[value.report]) {
      if (value[field] === undefined)
        ctx.addIssue({
          code: z.ZodIssueCode.custom,
          path: [field],
          message: 'Required.',
        });
    }
  });
