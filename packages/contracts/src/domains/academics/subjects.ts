// Settings, subject lists, subject choices, choice periods and group placements.

import { z } from 'zod';
import {
  ListQuerySchema,
  paginated,
  queryBoolean,
} from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  NameSchema,
  NamedRefSchema,
  ReasonSchema,
} from '../../shared/primitives.ts';
import {
  ACADEMICS_LIST_SUBJECTS_MAX,
  AcademicActorSchema,
  AcademicMediumSchema,
  AcademicStudentIdsSchema,
  AcademicStudentRefSchema,
  academicUnique,
} from './common.ts';

// ───── Settings ─────

export const AcademicSettingsSchema = z.object({
  subjectsOutsideStream: z.boolean(),
  weeklyPlansRequired: z.boolean(),
});
export const UpdateAcademicSettingsSchema = z
  .object({
    subjectsOutsideStream: z.boolean().optional(),
    weeklyPlansRequired: z.boolean().optional(),
  })
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');

// ───── Subject lists (ACA-01, ACA-02, ACA-06) ─────

export const AcademicSubjectListQuerySchema = ListQuerySchema.extend({
  yearId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
  streamId: IdSchema.optional(),
});
export const AcademicSubjectListSummarySchema = z.object({
  id: IdSchema,
  year: NamedRefSchema,
  grade: NamedRefSchema,
  stream: NamedRefSchema.nullable(),
  subjectCount: z.number().int().nonnegative(),
});
export const AcademicSubjectListsSchema = paginated(
  AcademicSubjectListSummarySchema,
);

export const AcademicSubjectListSchema =
  AcademicSubjectListSummarySchema.extend({
    entries: z.array(
      z.object({
        subject: NamedRefSchema,
        compulsory: z.boolean(),
        choiceGroup: z.string().nullable(),
        places: z.number().int().positive().nullable(),
        /** Null when there is no limit. Below zero when staff went over it. */
        placesLeft: z.number().int().nullable(),
      }),
    ),
    choiceGroups: z.array(
      z.object({
        name: z.string(),
        least: z.number().int(),
        most: z.number().int(),
      }),
    ),
    blockedPairs: z.array(
      z.object({ subjectAId: IdSchema, subjectBId: IdSchema }),
    ),
  });

export const CreateAcademicSubjectListSchema = z
  .object({
    yearId: IdSchema,
    gradeId: IdSchema,
    streamId: IdSchema.optional(),
    copyFromListId: IdSchema.optional(),
  })
  .strict();

const academicGroupKey = (name: string) => name.trim().toLowerCase();

/** A least above its most, or a subject the grade lacks, answers ACADEMICS_LIST_INVALID. */
export const ReplaceAcademicSubjectListSchema = z
  .object({
    entries: z
      .array(
        z
          .object({
            subjectId: IdSchema,
            compulsory: z.boolean(),
            choiceGroup: NameSchema.optional(),
            places: z.number().int().min(1).max(100000).optional(),
          })
          .strict()
          .refine(
            (e) => e.compulsory === (e.choiceGroup === undefined),
            'A subject is compulsory or in a choice group.',
          ),
      )
      .max(ACADEMICS_LIST_SUBJECTS_MAX),
    choiceGroups: z
      .array(
        z
          .object({
            name: NameSchema,
            least: z.number().int().min(0).max(100),
            most: z.number().int().min(1).max(100),
          })
          .strict(),
      )
      .max(ACADEMICS_LIST_SUBJECTS_MAX),
    blockedPairs: z
      .array(
        z
          .object({ subjectAId: IdSchema, subjectBId: IdSchema })
          .strict()
          .refine(
            (p) => p.subjectAId !== p.subjectBId,
            'Choose two different subjects.',
          ),
      )
      .max(500),
  })
  .strict()
  .superRefine((value, ctx) => {
    const issue = (path: string, message: string) =>
      ctx.addIssue({ code: z.ZodIssueCode.custom, path: [path], message });
    const subjects = value.entries.map((e) => e.subjectId);
    const groups = value.choiceGroups.map((g) => academicGroupKey(g.name));
    if (!academicUnique(subjects))
      issue('entries', 'A subject is listed twice.');
    if (!academicUnique(groups))
      issue('choiceGroups', 'Two choice groups have the same name.');
    if (
      value.entries.some(
        (e) =>
          e.choiceGroup !== undefined &&
          !groups.includes(academicGroupKey(e.choiceGroup)),
      )
    ) {
      issue('entries', 'A subject names a choice group that is not given.');
    }
    if (
      value.blockedPairs.some(
        (p) =>
          !subjects.includes(p.subjectAId) || !subjects.includes(p.subjectBId),
      )
    ) {
      issue(
        'blockedPairs',
        'A blocked pair names a subject that is not on the list.',
      );
    }
    if (
      !academicUnique(
        value.blockedPairs.map((p) =>
          [p.subjectAId, p.subjectBId].sort().join(' '),
        ),
      )
    ) {
      issue('blockedPairs', 'A pair is listed twice.');
    }
  });

export const CopyAcademicSubjectListsSchema = z
  .object({
    fromYearId: IdSchema,
    toYearId: IdSchema,
    gradeIds: z.array(IdSchema).min(1).max(100).optional(),
  })
  .strict()
  .refine(
    (value) => value.fromYearId !== value.toYearId,
    'Choose two different years.',
  );
export const AcademicSubjectListCopyResultSchema = z.object({
  created: z.array(AcademicSubjectListSummarySchema),
  /** Lists the target year already has, and subjects the grade no longer offers. */
  skipped: z.array(
    z.object({
      grade: NamedRefSchema,
      stream: NamedRefSchema.nullable(),
      subject: NamedRefSchema.nullable(),
      reason: z.string(),
    }),
  ),
});

// ───── Subject choices (ACA-02 to ACA-05, ACA-09) ─────

export const AcademicChosenSubjectInputSchema = z
  .object({ subjectId: IdSchema, medium: AcademicMediumSchema.optional() })
  .strict();
export const AcademicChosenSubjectsInputSchema = z
  .array(AcademicChosenSubjectInputSchema)
  .max(ACADEMICS_LIST_SUBJECTS_MAX)
  .refine(
    (list) => academicUnique(list.map((s) => s.subjectId)),
    'A subject is listed twice.',
  );

export const AcademicChosenSubjectSchema = z.object({
  subjectId: IdSchema,
  name: z.string(),
  /** Null means the student's own medium (ACA-04). */
  medium: AcademicMediumSchema.nullable(),
});

const academicChoiceState = {
  subjects: z.array(AcademicChosenSubjectSchema),
  complete: z.boolean(),
  /** Choice groups whose least is not met. */
  missingGroups: z.array(z.string()),
};

export const AcademicChoicesQuerySchema = ListQuerySchema.extend({
  classId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
  incomplete: queryBoolean.optional(),
});
export const AcademicStudentChoicesRowSchema = z.object({
  student: AcademicStudentRefSchema,
  class: NamedRefSchema,
  ...academicChoiceState,
});
export const AcademicChoicesListSchema = paginated(
  AcademicStudentChoicesRowSchema,
);

export const AcademicStudentChoicesSchema = z.object({
  student: AcademicStudentRefSchema,
  class: NamedRefSchema.nullable(),
  ...academicChoiceState,
  history: z.array(
    z.object({
      id: IdSchema,
      year: NamedRefSchema,
      subject: NamedRefSchema,
      medium: AcademicMediumSchema.nullable(),
      startDate: DateSchema,
      endDate: DateSchema.nullable(),
      reason: z.string().nullable(),
      recordedBy: AcademicActorSchema,
      /** Set when a promotion was undone, or the record was entered in error. */
      removedAt: DateTimeSchema.nullable(),
    }),
  ),
});

/** The reason is required for a change after the first (ACA-05): the server checks it. */
export const RecordAcademicChoicesSchema = z
  .object({
    startDate: DateSchema,
    reason: ReasonSchema.optional(),
    subjects: AcademicChosenSubjectsInputSchema,
    /** Needed to go over places (ACA-06). */
    confirm: z.boolean().optional(),
  })
  .strict();

export const AcademicPassedPlacesSchema = z.object({
  subject: NamedRefSchema,
  places: z.number().int(),
  taken: z.number().int(),
});
export const AcademicChoicesResultSchema = z.object({
  ...academicChoiceState,
  placesPassed: z.array(AcademicPassedPlacesSchema),
});

// ───── Choice periods and submissions (ACA-06, ACA-07) ─────

export const ACADEMICS_SUBMISSION_STATES = [
  'WAITING',
  'ACCEPTED',
  'RETURNED',
  'WITHDRAWN',
] as const;
export const AcademicSubmissionStateSchema = z.enum(
  ACADEMICS_SUBMISSION_STATES,
);

export const AcademicChoiceSubmissionSchema = z.object({
  id: IdSchema,
  periodId: IdSchema,
  student: AcademicStudentRefSchema,
  state: AcademicSubmissionStateSchema,
  subjects: z.array(AcademicChosenSubjectSchema),
  submittedAt: DateTimeSchema,
  decidedBy: AcademicActorSchema.nullable(),
  decidedAt: DateTimeSchema.nullable(),
  returnReason: z.string().nullable(),
});

export const AcademicChoicePeriodSchema = z.object({
  id: IdSchema,
  year: NamedRefSchema,
  grade: NamedRefSchema,
  stream: NamedRefSchema.nullable(),
  openedAt: DateTimeSchema,
  closingDate: DateSchema,
  closedAt: DateTimeSchema.nullable(),
  open: z.boolean(),
  /** For a student: their latest submission in this period. */
  mySubmission: AcademicChoiceSubmissionSchema.nullable(),
});
export const AcademicChoicePeriodsSchema = paginated(
  AcademicChoicePeriodSchema,
);

export const OpenAcademicChoicePeriodSchema = z
  .object({
    yearId: IdSchema,
    gradeId: IdSchema,
    streamId: IdSchema.optional(),
    closingDate: DateSchema,
  })
  .strict();

export const AcademicSubmissionQuerySchema = ListQuerySchema.extend({
  state: AcademicSubmissionStateSchema.optional(),
});
export const AcademicSubmissionsSchema = paginated(
  AcademicChoiceSubmissionSchema,
);

export const SubmitAcademicChoicesSchema = z
  .object({ subjects: AcademicChosenSubjectsInputSchema })
  .strict();
/** When a subject is full nothing is saved: the submission is null. */
export const AcademicSubmitResultSchema = z.object({
  submission: AcademicChoiceSubmissionSchema.nullable(),
  fullSubjects: z.array(NamedRefSchema),
});

export const ReturnAcademicSubmissionSchema = z
  .object({ reason: ReasonSchema })
  .strict();

// ───── Groups (ACA-10) ─────

export const AcademicGroupSchema = z.object({
  groupId: IdSchema,
  name: z.string(),
  subject: NamedRefSchema.nullable(),
  medium: AcademicMediumSchema.nullable(),
  classes: z.array(NamedRefSchema),
  studentCount: z.number().int().nonnegative(),
});
export const AcademicGroupsSchema = paginated(AcademicGroupSchema);

export const AcademicGroupMemberSchema = z.object({
  student: AcademicStudentRefSchema,
  class: NamedRefSchema,
  /** True when nobody placed the student: the group is the only one that fits. */
  automatic: z.boolean(),
  startDate: DateSchema.nullable(),
  endDate: DateSchema.nullable(),
});
export const AcademicGroupMembersSchema = paginated(AcademicGroupMemberSchema);

export const AcademicUnplacedQuerySchema = ListQuerySchema.extend({
  sectionId: IdSchema.optional(),
  subjectId: IdSchema.optional(),
});
export const AcademicUnplacedSchema = paginated(
  z.object({
    student: AcademicStudentRefSchema,
    class: NamedRefSchema,
    /** The groups of one split that take the student's class. */
    groups: z.array(
      z.object({
        groupId: IdSchema,
        name: z.string(),
        subject: NamedRefSchema.nullable(),
      }),
    ),
  }),
);

export const PlaceAcademicStudentsSchema = z
  .object({ studentIds: AcademicStudentIdsSchema, startDate: DateSchema })
  .strict();
export const EndAcademicPlacementsSchema = z
  .object({ studentIds: AcademicStudentIdsSchema, endDate: DateSchema })
  .strict();
export const AcademicPlacementResultSchema = z.object({
  studentIds: z.array(IdSchema),
});
