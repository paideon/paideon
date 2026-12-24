// Syllabuses, coverage, lesson plans and learning materials.

import { z } from 'zod';
import {
  ListQuerySchema,
  paginated,
  queryBoolean,
} from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  FileRefSchema,
  IdSchema,
  LongTextSchema,
  NamedRefSchema,
  TitleSchema,
  text,
} from '../../shared/primitives.ts';
import {
  ACADEMICS_BULK_MAX,
  AcademicActorSchema,
  AcademicLinksSchema,
  AcademicLongTextSchema,
  AcademicMediumSchema,
  AcademicStaffRefSchema,
  AcademicTargetSchema,
  AcademicTargetsSchema,
  academicUnique,
} from './common.ts';

// ───── Syllabus (ACA-11, ACA-12) ─────

// The documents set no sizes; these are the chosen limits.
export const ACADEMICS_UNITS_MAX = 100;
export const ACADEMICS_TOPICS_PER_UNIT_MAX = 200;
export const ACADEMICS_OBJECTIVES_MAX = 50;

export const AcademicSyllabusQuerySchema = ListQuerySchema.extend({
  yearId: IdSchema.optional(),
  subjectId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
});
export const AcademicSyllabusSummarySchema = z.object({
  id: IdSchema,
  year: NamedRefSchema,
  subject: NamedRefSchema,
  grade: NamedRefSchema,
  /** Null means the same for every medium. */
  medium: AcademicMediumSchema.nullable(),
});
export const AcademicSyllabusListSchema = paginated(
  AcademicSyllabusSummarySchema,
);
export const AcademicSyllabusSchema = AcademicSyllabusSummarySchema.extend({
  copiedFromId: IdSchema.nullable(),
  units: z.array(
    z.object({
      id: IdSchema,
      name: z.string(),
      topics: z.array(
        z.object({
          id: IdSchema,
          name: z.string(),
          objectives: z.array(z.string()),
          term: NamedRefSchema.nullable(),
          periods: z.number().int().positive().nullable(),
        }),
      ),
    }),
  ),
});

export const CreateAcademicSyllabusSchema = z
  .object({
    yearId: IdSchema,
    subjectId: IdSchema,
    gradeId: IdSchema,
    medium: AcademicMediumSchema.optional(),
    copyFromSyllabusId: IdSchema.optional(),
  })
  .strict();

/** Order is the order given. An entry without an ID is new; one left out is removed. */
export const ReplaceAcademicSyllabusContentSchema = z
  .object({
    units: z
      .array(
        z
          .object({
            id: IdSchema.optional(),
            name: TitleSchema,
            topics: z
              .array(
                z
                  .object({
                    id: IdSchema.optional(),
                    name: TitleSchema,
                    objectives: z
                      .array(text(500))
                      .max(ACADEMICS_OBJECTIVES_MAX),
                    termId: IdSchema.optional(),
                    periods: z.number().int().min(1).max(1000).optional(),
                  })
                  .strict(),
              )
              .max(ACADEMICS_TOPICS_PER_UNIT_MAX),
          })
          .strict(),
      )
      .max(ACADEMICS_UNITS_MAX),
  })
  .strict()
  .refine(
    (value) =>
      academicUnique(value.units.flatMap((u) => (u.id ? [u.id] : []))) &&
      academicUnique(
        value.units.flatMap((u) =>
          u.topics.flatMap((t) => (t.id ? [t.id] : [])),
        ),
      ),
    'A unit or topic is listed twice.',
  );

export const AcademicTopicRefSchema = z.object({
  id: IdSchema,
  name: z.string(),
  unitName: z.string(),
});

// ───── Coverage (ACA-13) ─────

export const ACADEMICS_COVERAGE_STATUSES = [
  'NOT_STARTED',
  'IN_PROGRESS',
  'DONE',
] as const;
export const AcademicCoverageStatusSchema = z.enum(ACADEMICS_COVERAGE_STATUSES);

export const AcademicCoverageQuerySchema = ListQuerySchema.extend({
  classId: IdSchema.optional(),
  groupId: IdSchema.optional(),
  subjectId: IdSchema.optional(),
  behind: queryBoolean.optional(),
});
export const AcademicCoverageRowSchema = z.object({
  topic: AcademicTopicRefSchema,
  target: AcademicTargetSchema,
  term: NamedRefSchema.nullable(),
  status: AcademicCoverageStatusSchema,
  startedOn: DateSchema.nullable(),
  doneOn: DateSchema.nullable(),
  /** The target term has ended and the topic is not done. */
  behind: z.boolean(),
  updatedBy: AcademicActorSchema.nullable(),
});
export const AcademicCoverageListSchema = paginated(AcademicCoverageRowSchema);

export const RecordAcademicCoverageSchema = z
  .array(
    z
      .object({
        topicId: IdSchema,
        classId: IdSchema.optional(),
        groupId: IdSchema.optional(),
        status: AcademicCoverageStatusSchema,
        /** The day it was started or done. Not kept for "not started". */
        date: DateSchema,
      })
      .strict()
      .refine(
        (value) =>
          (value.classId === undefined) !== (value.groupId === undefined),
        'Give a class or a group.',
      ),
  )
  .min(1)
  .max(ACADEMICS_BULK_MAX)
  .refine(
    (list) =>
      academicUnique(
        list.map((r) => `${r.topicId} ${r.classId ?? r.groupId ?? ''}`),
      ),
    'A topic is listed twice for a class or group.',
  );
export const AcademicCoverageResultSchema = z.object({
  records: z.array(AcademicCoverageRowSchema),
});

// ───── Lesson plans (ACA-14, ACA-15) ─────

export const ACADEMICS_PLAN_KINDS = ['WEEK', 'LESSON'] as const;
export const AcademicPlanKindSchema = z.enum(ACADEMICS_PLAN_KINDS);
export const ACADEMICS_PLAN_STATES = [
  'DRAFT',
  'WAITING',
  'ACCEPTED',
  'RETURNED',
] as const;
export const AcademicPlanStateSchema = z.enum(ACADEMICS_PLAN_STATES);
export const ACADEMICS_PLAN_TOPICS_MAX = 100;

export const AcademicLessonPlanQuerySchema = ListQuerySchema.extend({
  weekStart: DateSchema.optional(),
  subjectId: IdSchema.optional(),
  state: AcademicPlanStateSchema.optional(),
  shared: queryBoolean.optional(),
});
export const AcademicLessonPlanSchema = z.object({
  id: IdSchema,
  teacher: AcademicStaffRefSchema,
  subject: NamedRefSchema,
  targets: z.array(AcademicTargetSchema),
  kind: AcademicPlanKindSchema,
  weekStart: DateSchema.nullable(),
  date: DateSchema.nullable(),
  title: z.string(),
  text: z.string().nullable(),
  topics: z.array(AcademicTopicRefSchema),
  files: z.array(FileRefSchema),
  state: AcademicPlanStateSchema,
  submittedAt: DateTimeSchema.nullable(),
  reviewedBy: AcademicActorSchema.nullable(),
  reviewedAt: DateTimeSchema.nullable(),
  reviewComment: z.string().nullable(),
  shared: z.boolean(),
  copiedFromId: IdSchema.nullable(),
});
export const AcademicLessonPlanListSchema = paginated(AcademicLessonPlanSchema);

export const AcademicMissingPlanQuerySchema = ListQuerySchema.extend({
  weekStart: DateSchema,
});
export const AcademicMissingPlanListSchema = paginated(
  z.object({
    teacher: AcademicStaffRefSchema,
    subject: NamedRefSchema,
    target: AcademicTargetSchema,
  }),
);

const academicPlanTopicIds = z
  .array(IdSchema)
  .max(ACADEMICS_PLAN_TOPICS_MAX)
  .refine(academicUnique, 'A topic is listed twice.');

const academicPlanFields = {
  subjectId: IdSchema,
  targets: AcademicTargetsSchema,
  kind: AcademicPlanKindSchema,
  weekStart: DateSchema,
  date: DateSchema,
  title: TitleSchema,
  text: AcademicLongTextSchema,
  topicIds: academicPlanTopicIds,
};

export const CreateAcademicLessonPlanSchema = z
  .object({
    ...academicPlanFields,
    weekStart: academicPlanFields.weekStart.optional(),
    date: academicPlanFields.date.optional(),
    text: academicPlanFields.text.optional(),
    topicIds: academicPlanFields.topicIds.optional(),
  })
  .strict()
  .refine(
    (v) =>
      v.kind === 'WEEK'
        ? v.weekStart !== undefined && v.date === undefined
        : v.date !== undefined && v.weekStart === undefined,
    'A weekly plan has a week; a lesson plan has a date.',
  );

/** Null clears a field. The server checks that the kind and its date still agree. */
export const UpdateAcademicLessonPlanSchema = z
  .object({
    ...academicPlanFields,
    weekStart: academicPlanFields.weekStart.nullable(),
    date: academicPlanFields.date.nullable(),
    text: academicPlanFields.text.nullable(),
  })
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');

export const ReturnAcademicLessonPlanSchema = z
  .object({ comment: LongTextSchema })
  .strict();
export const ShareAcademicLessonPlanSchema = z
  .object({ shared: z.boolean() })
  .strict();
export const CopyAcademicLessonPlanSchema = z
  .object({
    targets: AcademicTargetsSchema,
    weekStart: DateSchema.optional(),
    date: DateSchema.optional(),
  })
  .strict();

// ───── Learning materials (ACA-16) ─────

export const AcademicMaterialQuerySchema = ListQuerySchema.extend({
  subjectId: IdSchema.optional(),
  topicId: IdSchema.optional(),
  classId: IdSchema.optional(),
});
export const AcademicMaterialSchema = z.object({
  id: IdSchema,
  title: z.string(),
  description: z.string().nullable(),
  subject: NamedRefSchema,
  targets: z.array(AcademicTargetSchema),
  topic: AcademicTopicRefSchema.nullable(),
  links: z.array(z.string()),
  files: z.array(FileRefSchema),
  copiedFromId: IdSchema.nullable(),
  createdBy: AcademicActorSchema.nullable(),
  createdAt: DateTimeSchema,
});
export const AcademicMaterialListSchema = paginated(AcademicMaterialSchema);

export const CreateAcademicMaterialSchema = z
  .object({
    subjectId: IdSchema,
    targets: AcademicTargetsSchema,
    title: TitleSchema,
    description: LongTextSchema.optional(),
    topicId: IdSchema.optional(),
    links: AcademicLinksSchema.optional(),
  })
  .strict();
export const UpdateAcademicMaterialSchema = z
  .object({
    subjectId: IdSchema,
    targets: AcademicTargetsSchema,
    title: TitleSchema,
    description: LongTextSchema.nullable(),
    topicId: IdSchema.nullable(),
    links: AcademicLinksSchema,
  })
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');

export const CopyAcademicMaterialsSchema = z
  .array(
    z.object({ materialId: IdSchema, targets: AcademicTargetsSchema }).strict(),
  )
  .min(1)
  .max(ACADEMICS_BULK_MAX);
export const AcademicMaterialCopyResultSchema = z.object({
  created: z.array(AcademicMaterialSchema),
});
