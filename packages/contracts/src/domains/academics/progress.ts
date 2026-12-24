// Academic progress, progress reports and comments.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  LongTextSchema,
  NamedRefSchema,
} from '../../shared/primitives.ts';
import {
  AcademicActorSchema,
  AcademicStaffRefSchema,
  AcademicStudentRefSchema,
} from './common.ts';
import { AcademicWorkStatusSchema } from './assignments.ts';

// ───── Comments (ACA-28) ─────

export const AcademicCommentQuerySchema = ListQuerySchema.extend({
  studentId: IdSchema,
});
export const AcademicCommentSchema = z.object({
  id: IdSchema,
  studentId: IdSchema,
  /** Null for a comment on the whole student. */
  subject: NamedRefSchema.nullable(),
  writer: AcademicStaffRefSchema,
  date: DateSchema,
  text: z.string(),
  shared: z.boolean(),
  forReport: z.boolean(),
  withdrawnAt: DateTimeSchema.nullable(),
  /** What it said before each change; empty for a student. */
  earlier: z.array(
    z.object({
      text: z.string(),
      subject: NamedRefSchema.nullable(),
      shared: z.boolean(),
      forReport: z.boolean(),
      changedBy: AcademicActorSchema,
      changedAt: DateTimeSchema,
    }),
  ),
});
export const AcademicCommentListSchema = paginated(AcademicCommentSchema);

/** The same body writes and corrects a comment. A correction keeps the student. */
export const WriteAcademicCommentSchema = z
  .object({
    studentId: IdSchema,
    subjectId: IdSchema.optional(),
    text: LongTextSchema,
    shared: z.boolean().optional(),
    forReport: z.boolean().optional(),
  })
  .strict();

// ───── Progress (ACA-27, ACA-29) ─────

const academicAssignmentCounts = {
  handedIn: z.number().int().nonnegative(),
  missing: z.number().int().nonnegative(),
};

const academicProgressSubject = z.object({
  subject: NamedRefSchema,
  ...academicAssignmentCounts,
  assignments: z.array(
    z.object({
      id: IdSchema,
      title: z.string(),
      dueAt: DateTimeSchema.nullable(),
      status: AcademicWorkStatusSchema.nullable(),
      mark: z.number().nullable(),
      maxMark: z.number().nullable(),
    }),
  ),
  comments: z.array(AcademicCommentSchema),
  /** From Examinations and results. */
  results: z.array(
    z.object({
      term: NamedRefSchema,
      mark: z.number().nullable(),
      grade: z.string().nullable(),
    }),
  ),
});

/** No combined score and no ranking (ACA-27). */
export const AcademicStudentProgressSchema = z.object({
  student: AcademicStudentRefSchema,
  class: NamedRefSchema.nullable(),
  subjects: z.array(academicProgressSubject),
  /** Comments on the whole student. */
  comments: z.array(AcademicCommentSchema),
  /** Null when the viewer may not see attendance. */
  attendance: z
    .object({
      daysPresent: z.number().int().nonnegative(),
      daysCounted: z.number().int().nonnegative(),
      percentage: z.number().min(0).max(100).nullable(),
    })
    .nullable(),
});

export const AcademicClassProgressSchema = paginated(
  z.object({
    student: AcademicStudentRefSchema,
    subjects: z.array(
      z.object({ subject: NamedRefSchema, ...academicAssignmentCounts }),
    ),
  }),
);

export const AcademicProgressReportQuerySchema = z
  .object({
    studentId: IdSchema.optional(),
    classId: IdSchema.optional(),
    from: DateSchema,
    to: DateSchema,
  })
  .strict()
  .refine(
    (v) => (v.studentId === undefined) !== (v.classId === undefined),
    'Choose a student or a class.',
  )
  .refine((v) => v.to >= v.from, 'The end is before the start.');
