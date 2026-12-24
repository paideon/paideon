// Assignments, workload, attendance, who is away and leave.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  NamedRefSchema,
  ReasonSchema,
  TimeSchema,
  YearNumberSchema,
  text,
} from '../../shared/primitives.ts';
import { StaffActorSchema } from './records.ts';

// ───── Assignments (STA-40 to STA-46, STA-68) ─────

export const STAFF_ASSIGNMENT_KINDS = [
  'CLASS_TEACHER',
  'SUBJECT_TEACHER',
  'SECTION_HEAD',
  'SUBJECT_COORDINATOR',
] as const;

export const StaffAssignmentSchema = z.object({
  id: IdSchema,
  kind: z.enum(STAFF_ASSIGNMENT_KINDS),
  staffId: IdSchema,
  staffName: z.string(),
  class: z
    .object({ id: IdSchema, name: z.string(), academicYearId: IdSchema })
    .nullable(),
  subject: NamedRefSchema.nullable(),
  section: NamedRefSchema.nullable(),
  /** For a coordinator; empty means every grade that offers the subject. */
  grades: z.array(NamedRefSchema),
  startDate: DateSchema,
  endDate: DateSchema.nullable(),
  /** Never later than the class's academic year. Before startDate means it never applied. */
  effectiveEndDate: DateSchema.nullable(),
});
export const StaffAssignmentListSchema = paginated(StaffAssignmentSchema);
export const StaffAssignmentQuerySchema = ListQuerySchema.extend({
  staffId: IdSchema.optional(),
  classId: IdSchema.optional(),
  sectionId: IdSchema.optional(),
  date: DateSchema.optional(),
});

const staffAssignmentShape = {
  staffId: IdSchema,
  startDate: DateSchema,
  endDate: DateSchema.optional(),
};
const staffAssignmentOrdered = (value: {
  startDate: string;
  endDate?: string;
}) => value.endDate === undefined || value.endDate >= value.startDate;
const staffAssignmentOrderMessage = {
  message: 'The end date is before the start date.',
  path: ['endDate'],
};

export const AssignStaffClassTeacherSchema = z
  .object({ ...staffAssignmentShape, classId: IdSchema })
  .strict()
  .refine(staffAssignmentOrdered, staffAssignmentOrderMessage);
export const AssignStaffSubjectTeacherSchema = z
  .object({ ...staffAssignmentShape, classId: IdSchema, subjectId: IdSchema })
  .strict()
  .refine(staffAssignmentOrdered, staffAssignmentOrderMessage);
export const AssignStaffSectionHeadSchema = z
  .object({ ...staffAssignmentShape, sectionId: IdSchema })
  .strict()
  .refine(staffAssignmentOrdered, staffAssignmentOrderMessage);
export const AssignStaffCoordinatorSchema = z
  .object({
    ...staffAssignmentShape,
    subjectId: IdSchema,
    /** Left out for every grade that offers the subject. */
    gradeIds: z
      .array(IdSchema)
      .min(1)
      .refine(
        (ids) => new Set(ids).size === ids.length,
        'A grade is listed twice.',
      )
      .optional(),
  })
  .strict()
  .refine(staffAssignmentOrdered, staffAssignmentOrderMessage);
/** A date one day before the start means the assignment never applied. */
export const EndStaffAssignmentSchema = z
  .object({ endDate: DateSchema })
  .strict();

// ───── Workload (STA-47) ─────

export const StaffWorkloadQuerySchema = ListQuerySchema.extend({
  staffId: IdSchema.optional(),
});
export const StaffWorkloadSchema = paginated(
  z.object({
    staffId: IdSchema,
    fullName: z.string(),
    weeklyPeriods: z.number().int().nonnegative(),
    /** A warning only. */
    overLimit: z.boolean(),
  }),
).extend({ weeklyPeriodLimit: z.number().int().positive().nullable() });

// ───── Attendance (STA-48, STA-49) ─────

export const STAFF_ATTENDANCE_STATUSES = [
  'PRESENT',
  'ABSENT',
  'ON_LEAVE',
  'OFFICIAL_DUTY',
] as const;
export const StaffAttendanceStatusSchema = z.enum(STAFF_ATTENDANCE_STATUSES);
export const STAFF_LEAVE_PORTIONS = [
  'FULL_DAYS',
  'MORNING',
  'AFTERNOON',
] as const;
export const StaffLeavePortionSchema = z.enum(STAFF_LEAVE_PORTIONS);

export const StaffAttendanceQuerySchema = ListQuerySchema.extend({
  date: DateSchema,
});

export const StaffAttendanceSheetSchema = paginated(
  z.object({
    staffId: IdSchema,
    fullName: z.string(),
    photoUrl: z.string().nullable(),
    jobTitle: z.string(),
    /** Null while the person has not been marked. */
    status: StaffAttendanceStatusSchema.nullable(),
    arrivalTime: TimeSchema.nullable(),
    departureTime: TimeSchema.nullable(),
    /** Approved leave on the date. FULL_DAYS is shown as On leave; a half is shown beside the mark. */
    leavePortion: StaffLeavePortionSchema.nullable(),
  }),
);

const staffAttendanceMarkShape = {
  staffId: IdSchema,
  status: StaffAttendanceStatusSchema,
  arrivalTime: TimeSchema.optional(),
  departureTime: TimeSchema.optional(),
};

export const SaveStaffAttendanceSchema = z
  .object({
    marks: z
      .array(
        z
          .object(staffAttendanceMarkShape)
          .strict()
          .refine(
            (m) =>
              !m.arrivalTime ||
              !m.departureTime ||
              m.departureTime >= m.arrivalTime,
            {
              message: 'The departure time is before the arrival time.',
              path: ['departureTime'],
            },
          ),
      )
      .min(1)
      .refine(
        (list) => new Set(list.map((m) => m.staffId)).size === list.length,
        'A person is listed twice.',
      ),
  })
  .strict();

export const StaffAttendanceSavedSchema = z.object({
  date: DateSchema,
  marks: z.array(
    z.object({
      staffId: IdSchema,
      status: StaffAttendanceStatusSchema,
      arrivalTime: TimeSchema.nullable(),
      departureTime: TimeSchema.nullable(),
    }),
  ),
});

export const StaffAttendanceHistoryQuerySchema = ListQuerySchema.extend({
  from: DateSchema.optional(),
  to: DateSchema.optional(),
});
export const StaffAttendanceHistorySchema = paginated(
  z.object({
    date: DateSchema,
    status: StaffAttendanceStatusSchema,
    arrivalTime: TimeSchema.nullable(),
    departureTime: TimeSchema.nullable(),
    leavePortion: StaffLeavePortionSchema.nullable(),
  }),
);

export const StaffAwayQuerySchema = ListQuerySchema.extend({
  date: DateSchema,
});
/** No leave type or reason (STA-59). */
export const StaffAwayListSchema = paginated(
  z.object({
    staffId: IdSchema,
    fullName: z.string(),
    photoUrl: z.string().nullable(),
    jobTitle: z.string(),
    wholeDay: z.boolean(),
  }),
);

// ───── Leave types (STA-50, STA-51) ─────

const StaffLeaveAllowanceSchema = z.number().min(0).max(366).multipleOf(0.5);
const staffMedicalAsksNothing = (value: {
  medical: boolean;
  asksReason: boolean;
}) => !(value.medical && value.asksReason);
const staffMedicalMessage = {
  message: 'A medical leave type asks for no reason.',
  path: ['asksReason'],
};

export const StaffLeaveTypeSchema = z.object({
  id: IdSchema,
  name: z.string(),
  /** Days in a calendar year; null means no limit. */
  yearlyAllowance: z.number().nullable(),
  medical: z.boolean(),
  asksReason: z.boolean(),
  archived: z.boolean(),
});
export const StaffLeaveTypeListSchema = paginated(StaffLeaveTypeSchema);

const staffLeaveTypeShape = {
  name: text(80),
  medical: z.boolean(),
  asksReason: z.boolean(),
  archived: z.boolean().optional(),
};
export const CreateStaffLeaveTypeSchema = z
  .object({
    ...staffLeaveTypeShape,
    yearlyAllowance: StaffLeaveAllowanceSchema.optional(),
  })
  .strict()
  .refine(staffMedicalAsksNothing, staffMedicalMessage);
/** null removes the allowance; leaving it out keeps it. */
export const UpdateStaffLeaveTypeSchema = z
  .object({
    ...staffLeaveTypeShape,
    yearlyAllowance: StaffLeaveAllowanceSchema.nullable().optional(),
  })
  .strict()
  .refine(staffMedicalAsksNothing, staffMedicalMessage);

// ───── Leave requests (STA-52 to STA-58) ─────

export const STAFF_LEAVE_STATUSES = [
  'WAITING',
  'APPROVED',
  'REJECTED',
  'CANCELLED',
] as const;

type StaffLeaveDates = {
  firstDate: string;
  lastDate: string;
  portion: (typeof STAFF_LEAVE_PORTIONS)[number];
};
const staffLeaveDatesRule = (value: StaffLeaveDates, ctx: z.RefinementCtx) => {
  if (value.lastDate < value.firstDate) {
    ctx.addIssue({
      code: z.ZodIssueCode.custom,
      path: ['lastDate'],
      message: 'The last date is before the first date.',
    });
  }
  if (value.portion !== 'FULL_DAYS' && value.firstDate !== value.lastDate) {
    ctx.addIssue({
      code: z.ZodIssueCode.custom,
      path: ['portion'],
      message: 'Half a day is for one date only.',
    });
  }
};

export const StaffLeaveRequestSchema = z.object({
  id: IdSchema,
  staffId: IdSchema,
  staffName: z.string(),
  type: NamedRefSchema,
  firstDate: DateSchema,
  lastDate: DateSchema,
  portion: StaffLeavePortionSchema,
  reason: z.string().nullable(),
  status: z.enum(STAFF_LEAVE_STATUSES),
  /** School days, worked out from the calendar. */
  daysCounted: z.number().nonnegative(),
  decidedBy: StaffActorSchema.nullable(),
  decidedAt: DateTimeSchema.nullable(),
  decisionReason: z.string().nullable(),
  changes: z.array(
    z.object({
      kind: z.enum(['DATES_CHANGED', 'CANCELLED']),
      changedBy: StaffActorSchema,
      changedAt: DateTimeSchema,
      reason: z.string().nullable(),
      previousFirstDate: DateSchema,
      previousLastDate: DateSchema,
      previousPortion: StaffLeavePortionSchema,
      newFirstDate: DateSchema.nullable(),
      newLastDate: DateSchema.nullable(),
      newPortion: StaffLeavePortionSchema.nullable(),
    }),
  ),
});
export const StaffLeaveRequestListSchema = paginated(StaffLeaveRequestSchema);
export const StaffLeaveRequestQuerySchema = ListQuerySchema.extend({
  staffId: IdSchema.optional(),
  status: z.enum(STAFF_LEAVE_STATUSES).optional(),
  from: DateSchema.optional(),
  to: DateSchema.optional(),
});

export const StaffLeaveBalanceSchema = z.object({
  year: z.number().int(),
  type: NamedRefSchema,
  yearlyAllowance: z.number().nullable(),
  /** Days of approved leave in the year. */
  used: z.number().nonnegative(),
  /** Below zero when over the allowance; null without a limit. */
  remaining: z.number().nullable(),
});
export const StaffLeaveBalanceQuerySchema = z.object({
  year: YearNumberSchema.optional(),
});
export const StaffLeaveBalancesSchema = z.object({
  year: z.number().int(),
  balances: z.array(StaffLeaveBalanceSchema),
});

export const CreateStaffLeaveRequestSchema = z
  .object({
    /** Left out for yourself. */
    staffId: IdSchema.optional(),
    typeId: IdSchema,
    firstDate: DateSchema,
    lastDate: DateSchema,
    portion: StaffLeavePortionSchema,
    reason: ReasonSchema.optional(),
  })
  .strict()
  .superRefine(staffLeaveDatesRule);

export const StaffLeaveSubmittedSchema = z.object({
  request: StaffLeaveRequestSchema,
  daysCounted: z.number().nonnegative(),
  /** One for each calendar year the leave touches. */
  balances: z.array(StaffLeaveBalanceSchema),
  overAllowance: z.boolean(),
});

/** The reason is needed over the allowance. */
export const ApproveStaffLeaveSchema = z
  .object({ reason: ReasonSchema.optional() })
  .strict();
export const RejectStaffLeaveSchema = z
  .object({ reason: ReasonSchema })
  .strict();
/** The reason is needed once the leave has started. */
export const CancelStaffLeaveSchema = z
  .object({ reason: ReasonSchema.optional() })
  .strict();
export const ChangeStaffLeaveSchema = z
  .object({
    firstDate: DateSchema,
    lastDate: DateSchema,
    portion: StaffLeavePortionSchema,
    reason: ReasonSchema,
  })
  .strict()
  .superRefine(staffLeaveDatesRule);
