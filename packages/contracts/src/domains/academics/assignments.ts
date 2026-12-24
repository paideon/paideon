// Assignments, work groups, hand-ins, marks and returns.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  FileRefSchema,
  IdSchema,
  LongTextSchema,
  NameSchema,
  NamedRefSchema,
  TitleSchema,
} from '../../shared/primitives.ts';
import {
  ACADEMICS_BULK_MAX,
  ACADEMICS_TARGETS_MAX,
  AcademicActorSchema,
  AcademicLinkSchema,
  AcademicLinksSchema,
  AcademicLongTextSchema,
  AcademicMarkSchema,
  AcademicStaffRefSchema,
  AcademicStudentIdsSchema,
  AcademicStudentRefSchema,
  AcademicTargetSchema,
  AcademicTargetsSchema,
  academicUnique,
} from './common.ts';

export const ACADEMICS_HAND_IN_MODES = ['ONLINE', 'PAPER', 'NOTHING'] as const;
export const AcademicHandInModeSchema = z.enum(ACADEMICS_HAND_IN_MODES);
/** Worked out, not stored (ACA-23). */
export const ACADEMICS_WORK_STATUSES = [
  'NOT_HANDED_IN',
  'HANDED_IN',
  'LATE',
  'MISSING',
  'EXCUSED',
  'REDO_REQUESTED',
  'RETURNED',
] as const;
export const AcademicWorkStatusSchema = z.enum(ACADEMICS_WORK_STATUSES);

const academicMaxMark = z.number().positive().max(9999.99).multipleOf(0.01);

export const AcademicAssignmentQuerySchema = ListQuerySchema.extend({
  subjectId: IdSchema.optional(),
  classId: IdSchema.optional(),
  groupId: IdSchema.optional(),
  /** Due dates in this range. */
  from: DateSchema.optional(),
  to: DateSchema.optional(),
});

export const AcademicAssignmentSchema = z.object({
  id: IdSchema,
  title: z.string(),
  instructions: z.string().nullable(),
  subject: NamedRefSchema,
  targets: z.array(AcademicTargetSchema),
  releaseAt: DateTimeSchema,
  dueAt: DateTimeSchema.nullable(),
  maxMark: z.number().nullable(),
  handIn: AcademicHandInModeSchema,
  lateAllowed: z.boolean(),
  groupWork: z.boolean(),
  withdrawnAt: DateTimeSchema.nullable(),
  setBy: AcademicStaffRefSchema,
  files: z.array(FileRefSchema),
  /** For a student: their own status, and the mark once returned (ACA-25). */
  own: z
    .object({
      status: AcademicWorkStatusSchema.nullable(),
      dueAt: DateTimeSchema.nullable(),
      mark: z.number().nullable(),
    })
    .nullable(),
});
export const AcademicAssignmentListSchema = paginated(AcademicAssignmentSchema);

const academicIdsInQuery = z
  .union([IdSchema, z.array(IdSchema).max(ACADEMICS_TARGETS_MAX)])
  .transform((value) => [value].flat());
export const AcademicAssignmentLoadQuerySchema = z
  .object({
    date: DateSchema,
    classIds: academicIdsInQuery.optional(),
    groupIds: academicIdsInQuery.optional(),
  })
  .strict()
  .refine(
    (value) => value.classIds !== undefined || value.groupIds !== undefined,
    'Choose a class or a group.',
  );
export const AcademicAssignmentLoadSchema = z.object({
  date: DateSchema,
  targets: z.array(
    z.object({
      target: AcademicTargetSchema,
      assignments: z.array(
        z.object({
          id: IdSchema,
          title: z.string(),
          subject: NamedRefSchema,
          dueAt: DateTimeSchema,
        }),
      ),
    }),
  ),
});

const academicAssignmentFields = {
  title: TitleSchema,
  instructions: LongTextSchema,
  subjectId: IdSchema,
  targets: AcademicTargetsSchema,
  releaseAt: DateTimeSchema,
  dueAt: DateTimeSchema,
  maxMark: academicMaxMark,
  handIn: AcademicHandInModeSchema,
  lateAllowed: z.boolean(),
  groupWork: z.boolean(),
};

/** Dates that are not allowed answer ACADEMICS_ASSIGNMENT_INVALID. */
export const CreateAcademicAssignmentSchema = z
  .object({
    ...academicAssignmentFields,
    instructions: academicAssignmentFields.instructions.optional(),
    dueAt: academicAssignmentFields.dueAt.optional(),
    maxMark: academicAssignmentFields.maxMark.optional(),
    lateAllowed: z.boolean().default(true),
    groupWork: z.boolean().default(false),
  })
  .strict();
export const UpdateAcademicAssignmentSchema = z
  .object({
    ...academicAssignmentFields,
    instructions: academicAssignmentFields.instructions.nullable(),
    dueAt: academicAssignmentFields.dueAt.nullable(),
    maxMark: academicAssignmentFields.maxMark.nullable(),
  })
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');
export const AcademicAssignmentCreatedSchema = z.object({
  assignment: AcademicAssignmentSchema,
  /** Null when there is no due date. */
  load: AcademicAssignmentLoadSchema.nullable(),
});

// ───── Work groups (ACA-21) ─────

export const SetAcademicWorkGroupsSchema = z
  .array(
    z
      .object({ name: NameSchema, studentIds: AcademicStudentIdsSchema })
      .strict(),
  )
  .max(ACADEMICS_BULK_MAX)
  .refine(
    (list) => academicUnique(list.map((g) => g.name.toLowerCase())),
    'Two groups have the same name.',
  );
export const AcademicWorkGroupSchema = z.object({
  id: IdSchema,
  name: z.string(),
  students: z.array(AcademicStudentRefSchema),
});
export const AcademicWorkGroupsSchema = z.object({
  groups: z.array(AcademicWorkGroupSchema),
});

// ───── Student work (ACA-19 to ACA-23) ─────

export const AcademicWorkRowSchema = z.object({
  /** The first member, for a work group. */
  student: AcademicStudentRefSchema,
  workGroup: AcademicWorkGroupSchema.nullable(),
  /** Null when there is nothing to hand in. */
  status: AcademicWorkStatusSchema.nullable(),
  dueAt: DateTimeSchema.nullable(),
  excused: z.boolean(),
  handedInAt: DateTimeSchema.nullable(),
  mark: z.number().nullable(),
  returnedAt: DateTimeSchema.nullable(),
});
export const AcademicWorkListSchema = paginated(AcademicWorkRowSchema).extend({
  counts: z.object({
    /** Handed in and not yet marked. */
    newHandIns: z.number().int().nonnegative(),
    late: z.number().int().nonnegative(),
  }),
});

export const AcademicHandInSchema = z.object({
  id: IdSchema,
  handedInAt: DateTimeSchema,
  onPaper: z.boolean(),
  late: z.boolean(),
  text: z.string().nullable(),
  links: z.array(AcademicLinkSchema),
  files: z.array(FileRefSchema),
  handedInBy: AcademicActorSchema,
});
export const AcademicMarkChangeSchema = z.object({
  oldMark: z.number().nullable(),
  newMark: z.number().nullable(),
  oldComment: z.string().nullable(),
  newComment: z.string().nullable(),
  changedBy: AcademicActorSchema,
  changedAt: DateTimeSchema,
});

/** A student sees no mark, comment or corrected file before the work is returned. */
export const AcademicStudentWorkSchema = AcademicWorkRowSchema.extend({
  assignment: AcademicAssignmentSchema,
  redo: z
    .object({
      requestedAt: DateTimeSchema,
      dueAt: DateTimeSchema,
      comment: z.string().nullable(),
    })
    .nullable(),
  comment: z.string().nullable(),
  feedbackFiles: z.array(FileRefSchema),
  handIns: z.array(AcademicHandInSchema),
  /** Changes after returning; empty for a student, who sees the present value. */
  changes: z.array(AcademicMarkChangeSchema),
});

const academicLinksField = z
  .union([AcademicLinkSchema, AcademicLinksSchema])
  .transform((value) => [value].flat());
/** Multipart: files are optional. Something must be handed in. */
export const HandInAcademicWorkSchema = z
  .object({
    studentId: IdSchema.optional(),
    text: AcademicLongTextSchema.optional(),
    links: academicLinksField.optional(),
  })
  .strict();
export const RecordAcademicPaperHandInSchema = z
  .object({ handedInAt: DateTimeSchema })
  .strict();
export const AdjustAcademicWorkSchema = z
  .object({
    /** Left out or null removes the extension. */
    dueAt: DateTimeSchema.nullable().optional(),
    excused: z.boolean(),
  })
  .strict();
export const MarkAcademicWorkSchema = z
  .object({
    mark: AcademicMarkSchema.nullable().optional(),
    comment: LongTextSchema.nullable().optional(),
    /** In group work the mark applies to every member, unless this is set (ACA-21). */
    onlyThisStudent: z.boolean().optional(),
  })
  .strict()
  .refine(
    (value) => value.mark !== undefined || value.comment !== undefined,
    'Give a mark or a comment.',
  );
export const ReturnAcademicWorkSchema = z
  .object({ studentIds: AcademicStudentIdsSchema })
  .strict();
export const AcademicReturnResultSchema = z.object({
  studentIds: z.array(IdSchema),
});
export const AskAcademicRedoSchema = z
  .object({ dueAt: DateTimeSchema, comment: LongTextSchema.optional() })
  .strict();
