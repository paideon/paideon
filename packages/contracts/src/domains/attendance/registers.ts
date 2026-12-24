// Registers and correction requests.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  NamedRefSchema,
  ReasonSchema,
  VersionSchema,
} from '../../shared/primitives.ts';
import {
  AttendanceActorSchema,
  AttendanceClassStateSchema,
  AttendanceExcuseReasonSchema,
  AttendanceMarkListSchema,
  AttendanceMarkValuesSchema,
  AttendancePlannedStatusSchema,
  AttendanceStaffRefSchema,
  AttendanceStudentRefSchema,
} from './common.ts';

export const AttendanceClassesQuerySchema = ListQuerySchema.extend({
  date: DateSchema,
  sectionId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
  state: AttendanceClassStateSchema.optional(),
});
export const AttendanceClassListSchema = paginated(
  z.object({
    class: NamedRefSchema,
    gradeId: IdSchema,
    state: AttendanceClassStateSchema,
    studentCount: z.number().int().nonnegative(),
    markedCount: z.number().int().nonnegative(),
    completedAt: DateTimeSchema.nullable(),
    reliefTeacher: AttendanceStaffRefSchema.nullable(),
  }),
);

export const AttendanceRegisterSchema = z.object({
  class: NamedRefSchema,
  date: DateSchema,
  state: AttendanceClassStateSchema,
  /** null until the register is first saved. */
  version: VersionSchema.nullable(),
  completedAt: DateTimeSchema.nullable(),
  closed: z.boolean(),
  yearEnded: z.boolean(),
  /** false when the day stopped being a school day after the register was saved (ATT-04). */
  counted: z.boolean(),
  students: z.array(
    z.object({
      student: AttendanceStudentRefSchema,
      mark: AttendanceMarkValuesSchema.nullable(),
      /** Already filled in on the screen, and counted only once saved (ATT-16). */
      plannedExcuse: z
        .object({
          status: AttendancePlannedStatusSchema,
          excuseReason: AttendanceExcuseReasonSchema.nullable(),
          note: z.string().nullable(),
        })
        .nullable(),
      waitingRequestId: IdSchema.nullable(),
    }),
  ),
});

export const SaveAttendanceRegisterSchema = z
  .object({
    marks: AttendanceMarkListSchema,
    /** The version the person started from. */
    version: VersionSchema.optional(),
    fromDraft: z.boolean().optional(),
    /** Needed after closing. */
    reason: ReasonSchema.optional(),
  })
  .strict();
export const AttendanceSaveResultSchema = z.object({
  register: AttendanceRegisterSchema,
  /** The save replaced changes made after `version` (ATT-21). */
  replacedChanges: z.boolean(),
});

export const AttendanceHistorySchema = paginated(
  z.object({
    id: IdSchema,
    student: AttendanceStudentRefSchema,
    /** null when first entered after closing. */
    oldValues: AttendanceMarkValuesSchema.nullable(),
    newValues: AttendanceMarkValuesSchema,
    changedBy: AttendanceActorSchema,
    changedAt: DateTimeSchema,
    reason: z.string().nullable(),
    requestId: IdSchema.nullable(),
  }),
);

// ───── Correction requests (ATT-23) ─────
export const ATTENDANCE_REQUEST_STATES = [
  'WAITING',
  'APPROVED',
  'REJECTED',
  'WITHDRAWN',
  'CLOSED',
] as const;
export const AttendanceRequestStateSchema = z.enum(ATTENDANCE_REQUEST_STATES);

export const AttendanceCorrectionRequestSchema = z.object({
  id: IdSchema,
  class: NamedRefSchema,
  date: DateSchema,
  student: AttendanceStudentRefSchema,
  currentMark: AttendanceMarkValuesSchema.nullable(),
  proposedMark: AttendanceMarkValuesSchema,
  reason: z.string(),
  state: AttendanceRequestStateSchema,
  requestedBy: AttendanceActorSchema,
  requestedAt: DateTimeSchema,
  decidedBy: AttendanceActorSchema.nullable(),
  decidedAt: DateTimeSchema.nullable(),
  rejectionReason: z.string().nullable(),
});
export const RequestAttendanceCorrectionsSchema = z
  .object({
    classId: IdSchema,
    date: DateSchema,
    reason: ReasonSchema,
    marks: AttendanceMarkListSchema,
  })
  .strict();
/** One request for each student. */
export const AttendanceCorrectionsCreatedSchema = z.object({
  requests: z.array(AttendanceCorrectionRequestSchema),
});
export const AttendanceCorrectionListSchema = paginated(
  AttendanceCorrectionRequestSchema,
);
export const RejectAttendanceCorrectionSchema = z
  .object({ reason: ReasonSchema })
  .strict();
