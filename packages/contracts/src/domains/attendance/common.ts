import { z } from 'zod';
import {
  IdSchema,
  PersonRefSchema,
  ReasonSchema,
  TimeSchema,
} from '../../shared/primitives.ts';

export const ATTENDANCE_STATUSES = [
  'PRESENT',
  'ABSENT',
  'LATE',
  'EXCUSED',
  'OFFICIAL_DUTY',
] as const;
export const AttendanceStatusSchema = z.enum(ATTENDANCE_STATUSES);
/** What can be recorded in advance (ATT-16). */
export const AttendancePlannedStatusSchema = z.enum([
  'EXCUSED',
  'OFFICIAL_DUTY',
]);
export const ATTENDANCE_EXCUSE_REASONS = [
  'MEDICAL',
  'SCHOOL_ACTIVITY',
  'BEREAVEMENT_OR_EMERGENCY',
  'OTHER',
] as const;
export const AttendanceExcuseReasonSchema = z.enum(ATTENDANCE_EXCUSE_REASONS);
export const ATTENDANCE_CLASS_STATES = [
  'HOLIDAY',
  'NOT_STARTED',
  'INCOMPLETE',
  'COMPLETE',
] as const;
export const AttendanceClassStateSchema = z.enum(ATTENDANCE_CLASS_STATES);

// The documents set no size; this is the chosen limit for one request.
export const ATTENDANCE_MARKS_MAX = 200;

export const AttendanceStudentRefSchema = PersonRefSchema.extend({
  studentId: IdSchema,
});
export const AttendanceStaffRefSchema = z.object({
  staffId: IdSchema,
  name: z.string(),
});
export const AttendanceActorSchema = z.object({
  accountId: IdSchema,
  name: z.string(),
});

export const AttendanceMarkValuesSchema = z.object({
  status: AttendanceStatusSchema,
  excuseReason: AttendanceExcuseReasonSchema.nullable(),
  note: z.string().nullable(),
  arrivalTime: TimeSchema.nullable(),
  leftEarlyTime: TimeSchema.nullable(),
  leftEarlyReason: z.string().nullable(),
});

export const attendanceMarkFields = {
  status: AttendanceStatusSchema,
  excuseReason: AttendanceExcuseReasonSchema.optional(),
  note: ReasonSchema.optional(),
  arrivalTime: TimeSchema.optional(),
  leftEarlyTime: TimeSchema.optional(),
  leftEarlyReason: ReasonSchema.optional(),
};

/** A mark as it is sent. The rules with their own error codes are attendanceMarkError. */
export const AttendanceMarkInputSchema = z
  .object({ studentId: IdSchema, ...attendanceMarkFields })
  .strict()
  .refine(
    (mark) =>
      mark.arrivalTime === undefined ||
      mark.status === 'PRESENT' ||
      mark.status === 'LATE',
    {
      path: ['arrivalTime'],
      message: 'Only a present or late mark has an arrival time.',
    },
  );
export type AttendanceMarkInput = z.infer<typeof AttendanceMarkInputSchema>;

export const AttendanceMarkListSchema = z
  .array(AttendanceMarkInputSchema)
  .min(1)
  .max(ATTENDANCE_MARKS_MAX)
  .refine(
    (marks) =>
      new Set(marks.map((mark) => mark.studentId)).size === marks.length,
    'A student is listed twice.',
  );

/**
 * The code a mark is refused with, or null (ATT-11, ATT-15). These rules have
 * their own codes, so they are not part of the request schema.
 */
export function attendanceMarkError(
  mark: Omit<AttendanceMarkInput, 'studentId'>,
): 'ATTENDANCE_EXCUSE_INVALID' | 'ATTENDANCE_LEFT_EARLY_INVALID' | null {
  const excused = mark.status === 'EXCUSED';
  if (excused !== (mark.excuseReason !== undefined))
    return 'ATTENDANCE_EXCUSE_INVALID';
  if (mark.excuseReason === 'OTHER' && !mark.note)
    return 'ATTENDANCE_EXCUSE_INVALID';
  if (mark.excuseReason === 'MEDICAL' && mark.note !== undefined)
    return 'ATTENDANCE_EXCUSE_INVALID';
  const attended = mark.status === 'PRESENT' || mark.status === 'LATE';
  const { arrivalTime, leftEarlyTime, leftEarlyReason } = mark;
  if (!attended && (leftEarlyTime ?? leftEarlyReason) !== undefined)
    return 'ATTENDANCE_LEFT_EARLY_INVALID';
  if ((leftEarlyTime === undefined) !== (leftEarlyReason === undefined))
    return 'ATTENDANCE_LEFT_EARLY_INVALID';
  if (
    arrivalTime !== undefined &&
    leftEarlyTime !== undefined &&
    leftEarlyTime < arrivalTime
  ) {
    return 'ATTENDANCE_LEFT_EARLY_INVALID';
  }
  return null;
}
