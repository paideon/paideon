// Class moves, promotion, leaving and returning, alumni, digital IDs, settings.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  MoneySchema,
  ReasonSchema,
  VersionSchema,
  text,
} from '../../shared/primitives.ts';
import {
  StudentActorSchema,
  StudentAdmissionNumberSchema,
  StudentClassRefSchema,
  StudentStateSchema,
} from './records.ts';

export const STUDENT_DEFAULT_FIRST_EMAIL_GRADE_ORDER = 6;

export const STUDENT_LEAVE_KINDS = [
  'TRANSFERRED',
  'WITHDRAWN',
  'COMPLETED_SCHOOL',
] as const;
export const StudentLeaveKindSchema = z.enum(STUDENT_LEAVE_KINDS);
export const STUDENT_PROMOTION_OUTCOMES = [
  'PROMOTE',
  'REPEAT',
  'LEAVE',
] as const;

export const MoveStudentClassSchema = z
  .object({ classId: IdSchema, date: DateSchema })
  .strict();

export const StudentHistorySchema = z.object({
  classes: z.array(
    z.object({
      class: StudentClassRefSchema,
      academicYearName: z.string(),
      startDate: DateSchema,
      endDate: DateSchema.nullable(),
    }),
  ),
  admissionNumbers: z.array(
    z.object({
      number: z.string(),
      from: DateSchema,
      to: DateSchema.nullable(),
    }),
  ),
  leavings: z.array(
    z.object({
      id: IdSchema,
      kind: StudentLeaveKindSchema,
      date: DateSchema,
      reason: z.string(),
      destinationSchool: z.string().nullable(),
      fromState: z.enum(['ACTIVE', 'DRAFT', 'SHORT_BORROWER_RECORD']),
      promotionId: IdSchema.nullable(),
      undoneAt: DateTimeSchema.nullable(),
      undoneBy: StudentActorSchema.nullable(),
      undoReason: z.string().nullable(),
    }),
  ),
});

// ───── Promotion ─────

export const PrepareStudentPromotionSchema = z
  .object({ fromYearId: IdSchema, toYearId: IdSchema })
  .strict()
  .refine((value) => value.fromYearId !== value.toYearId, {
    message: 'Choose two different years.',
    path: ['toYearId'],
  });

const StudentPromotionChangeSchema = z
  .object({
    studentId: IdSchema,
    outcome: z.enum(STUDENT_PROMOTION_OUTCOMES),
    toClassId: IdSchema.optional(),
    leaveKind: StudentLeaveKindSchema.optional(),
    leaveReason: ReasonSchema.optional(),
    destinationSchool: text(200).optional(),
  })
  .strict()
  .superRefine((item, ctx) => {
    const need = (ok: boolean, path: string, message: string) => {
      if (!ok)
        ctx.addIssue({ code: z.ZodIssueCode.custom, path: [path], message });
    };
    if (item.outcome === 'LEAVE') {
      need(
        item.leaveKind !== undefined,
        'leaveKind',
        'Choose how the student leaves.',
      );
      need(item.leaveReason !== undefined, 'leaveReason', 'Give the reason.');
      need(
        item.toClassId === undefined,
        'toClassId',
        'A student who leaves has no new class.',
      );
    } else {
      need(item.toClassId !== undefined, 'toClassId', 'Choose the class.');
      need(
        item.leaveKind === undefined &&
          item.leaveReason === undefined &&
          item.destinationSchool === undefined,
        'leaveKind',
        'Leaving details are only for a student who leaves.',
      );
    }
  });

export const UpdateStudentPromotionSchema = z
  .object({ items: z.array(StudentPromotionChangeSchema).min(1) })
  .strict()
  .refine(
    (value) =>
      new Set(value.items.map((i) => i.studentId)).size === value.items.length,
    {
      message: 'A student is listed twice.',
      path: ['items'],
    },
  );

export const StudentLeavingWarningsSchema = z.object({
  unreturnedBooks: z.array(
    z.object({ loanId: IdSchema, title: z.string(), dueDate: DateSchema }),
  ),
  unpaidFines: z.array(
    z.object({
      fineId: IdSchema,
      description: z.string(),
      amount: MoneySchema,
    }),
  ),
});

export const StudentPromotionSchema = z.object({
  id: IdSchema,
  fromYearId: IdSchema,
  toYearId: IdSchema,
  status: z.enum(['PREPARED', 'APPROVED', 'UNDONE']),
  version: VersionSchema,
  approvedBy: StudentActorSchema.nullable(),
  approvedAt: DateTimeSchema.nullable(),
  undoneBy: StudentActorSchema.nullable(),
  undoneAt: DateTimeSchema.nullable(),
  /** False once attendance has been taken in the new year (STU-29). */
  canUndo: z.boolean(),
  items: z.array(
    z.object({
      studentId: IdSchema,
      fullName: z.string(),
      admissionNumber: z.string(),
      state: StudentStateSchema.nullable(),
      fromClass: StudentClassRefSchema,
      outcome: z.enum(STUDENT_PROMOTION_OUTCOMES).nullable(),
      toClass: StudentClassRefSchema.nullable(),
      leaveKind: StudentLeaveKindSchema.nullable(),
      leaveReason: z.string().nullable(),
      destinationSchool: z.string().nullable(),
      warnings: StudentLeavingWarningsSchema,
      /** What stops approval. */
      problems: z.array(
        z.enum(['NO_OUTCOME', 'NO_CLASS', 'WAITING_FOR_APPROVAL', 'CHANGED']),
      ),
    }),
  ),
  /** Active students who will need a school email and have none (STU-30). */
  missingEmail: z.array(
    z.object({ studentId: IdSchema, fullName: z.string() }),
  ),
});

// ───── Leaving and returning ─────

export const RecordStudentLeavingSchema = z
  .object({
    kind: StudentLeaveKindSchema,
    date: DateSchema,
    reason: ReasonSchema,
    destinationSchool: text(200).optional(),
  })
  .strict();

export const UndoStudentLeavingSchema = z
  .object({
    reason: ReasonSchema,
    /** Needed when the earlier academic year has ended. */
    classId: IdSchema.optional(),
  })
  .strict();

export const ReturnStudentSchema = z
  .object({
    classId: IdSchema,
    newAdmissionNumber: StudentAdmissionNumberSchema.optional(),
  })
  .strict();

export const StudentAlumniListSchema = paginated(
  z.object({
    id: IdSchema,
    paideonId: z.string(),
    fullName: z.string(),
    photoUrl: z.string().nullable(),
    admissionNumber: z.string(),
    completedOn: DateSchema,
    lastClass: StudentClassRefSchema.nullable(),
  }),
);
export const StudentAlumniQuerySchema = ListQuerySchema;

// ───── Digital ID and settings ─────

export const StudentDigitalIdSchema = z.object({
  schoolName: z.string(),
  schoolLogoUrl: z.string().nullable(),
  fullName: z.string(),
  photoUrl: z.string().nullable(),
  className: z.string(),
  paideonId: z.string(),
  /** Only the Paideon ID (STU-41). */
  qrValue: z.string(),
});

export const PrintStudentIdCardsSchema = z
  .object({
    studentIds: z.array(IdSchema).min(1).optional(),
    classId: IdSchema.optional(),
  })
  .strict()
  .refine(
    (value) =>
      (value.studentIds === undefined) !== (value.classId === undefined),
    'Choose students or a class.',
  );

export const StudentSettingsSchema = z.object({
  /** Null until the school chooses; Grade 6 then applies (STU-03). */
  firstEmailGradeId: IdSchema.nullable(),
});
export const UpdateStudentSettingsSchema = z
  .object({ firstEmailGradeId: IdSchema })
  .strict();
