// Planned excuses, relief class teachers and settings.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  NamedRefSchema,
  ReasonSchema,
  TimeSchema,
} from '../../shared/primitives.ts';
import {
  AttendanceActorSchema,
  AttendanceExcuseReasonSchema,
  AttendancePlannedStatusSchema,
  AttendanceStaffRefSchema,
  AttendanceStudentRefSchema,
} from './common.ts';

export const AttendancePlannedExcuseQuerySchema = ListQuerySchema.extend({
  studentId: IdSchema.optional(),
  classId: IdSchema.optional(),
  date: DateSchema.optional(),
});
export const AttendancePlannedExcuseSchema = z.object({
  id: IdSchema,
  student: AttendanceStudentRefSchema,
  status: AttendancePlannedStatusSchema,
  excuseReason: AttendanceExcuseReasonSchema.nullable(),
  note: z.string().nullable(),
  firstDate: DateSchema,
  lastDate: DateSchema,
  cancelledAt: DateTimeSchema.nullable(),
  cancelledBy: AttendanceActorSchema.nullable(),
});
export const AttendancePlannedExcuseListSchema = paginated(
  AttendancePlannedExcuseSchema,
);
/** The dates are checked by the server, which answers ATTENDANCE_EXCUSE_DATES_INVALID. */
export const RecordAttendancePlannedExcuseSchema = z
  .object({
    studentId: IdSchema,
    status: AttendancePlannedStatusSchema,
    excuseReason: AttendanceExcuseReasonSchema.optional(),
    note: ReasonSchema.optional(),
    firstDate: DateSchema,
    lastDate: DateSchema,
  })
  .strict();

export const AttendanceReliefQuerySchema = ListQuerySchema.extend({
  classId: IdSchema.optional(),
  date: DateSchema.optional(),
});
export const AttendanceReliefAssignmentSchema = z.object({
  id: IdSchema,
  teacher: AttendanceStaffRefSchema,
  class: NamedRefSchema,
  startDate: DateSchema,
  endDate: DateSchema,
});
export const AttendanceReliefListSchema = paginated(
  AttendanceReliefAssignmentSchema,
);
export const AssignAttendanceReliefSchema = z
  .object({
    staffId: IdSchema,
    classId: IdSchema,
    startDate: DateSchema,
    endDate: DateSchema,
  })
  .strict()
  .refine(
    (value) => value.endDate >= value.startDate,
    'The end is before the start.',
  );
export const EndAttendanceReliefSchema = z
  .object({ endDate: DateSchema })
  .strict();

// The documents set no upper size; this is the chosen limit.
export const ATTENDANCE_ABSENCES_IN_A_ROW_MAX = 365;

export const AttendanceSettingsSchema = z.object({
  effectiveFrom: DateSchema,
  lateTime: TimeSchema.nullable(),
  reminderTime: TimeSchema.nullable(),
  closingTime: TimeSchema.nullable(),
  lowestPercentage: z.number().int().min(1).max(100).nullable(),
  absencesInARow: z.number().int().min(1).nullable(),
});
export const AttendanceSettingsViewSchema = z.object({
  current: AttendanceSettingsSchema.nullable(),
  coming: AttendanceSettingsSchema.nullable(),
});
/** An empty (null) lowestPercentage or absencesInARow turns that flag off. */
export const UpdateAttendanceSettingsSchema = z
  .object({
    lateTime: TimeSchema.optional(),
    reminderTime: TimeSchema.optional(),
    closingTime: TimeSchema.optional(),
    lowestPercentage: z.number().int().min(1).max(100).nullable().optional(),
    absencesInARow: z
      .number()
      .int()
      .min(1)
      .max(ATTENDANCE_ABSENCES_IN_A_ROW_MAX)
      .nullable()
      .optional(),
  })
  .strict();
