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
  NamedRefSchema,
  ReasonSchema,
  TimeSchema,
} from '../../shared/primitives.ts';
import { CalendarWeekdaySchema } from '../calendar/days.ts';
import {
  TIMETABLE_SLOT_KINDS,
  TimetableClashSchema,
  TimetableEntryKindSchema,
  TimetablePartInputSchema,
  timetablePartRules,
  TimetablePartSchema,
  TimetableQueryIdsSchema,
  TimetableStaffRefSchema,
  TimetableWarningSchema,
} from './common.ts';

export const TIMETABLE_VERSION_STATES = [
  'DRAFT',
  'IN_REVIEW',
  'ACCEPTED',
  'PUBLISHED',
] as const;
export const TimetableVersionStateSchema = z.enum(TIMETABLE_VERSION_STATES);
/** The draft's revision as the sender last read it (TIM-13). */
const TimetableRevisionSchema = z.number().int().min(1);

export const TimetableVersionQuerySchema = ListQuerySchema.extend({
  sectionId: IdSchema.optional(),
  yearId: IdSchema.optional(),
  state: TimetableVersionStateSchema.optional(),
});
const TimetableActorSchema = z.object({
  accountId: IdSchema,
  name: z.string(),
});
export const TimetableVersionSchema = z.object({
  id: IdSchema,
  section: NamedRefSchema,
  academicYear: NamedRefSchema,
  state: TimetableVersionStateSchema,
  revision: TimetableRevisionSchema,
  copiedFromId: IdSchema.nullable(),
  reviewComments: z.string().nullable(),
  reviewedBy: TimetableActorSchema.nullable(),
  reviewedAt: DateTimeSchema.nullable(),
  startDate: DateSchema.nullable(),
  publishedBy: TimetableActorSchema.nullable(),
  publishedAt: DateTimeSchema.nullable(),
  replacedById: IdSchema.nullable(),
});
export const TimetableVersionListSchema = paginated(TimetableVersionSchema);

export const TimetableEntrySchema = z.object({
  id: IdSchema,
  weekday: CalendarWeekdaySchema,
  slotId: IdSchema,
  double: z.boolean(),
  kind: TimetableEntryKindSchema,
  sharedId: IdSchema.nullable(),
  start: TimeSchema,
  end: TimeSchema,
  parts: z.array(TimetablePartSchema),
});
export const TimetableVersionDetailSchema = TimetableVersionSchema.extend({
  entries: z.array(TimetableEntrySchema),
  /** The times it was published with; the current pattern times for a draft. */
  periodTimes: z.array(
    z.object({
      patternId: IdSchema,
      slotId: IdSchema,
      weekday: CalendarWeekdaySchema,
      kind: z.enum(TIMETABLE_SLOT_KINDS),
      name: z.string().nullable(),
      start: TimeSchema,
      end: TimeSchema,
    }),
  ),
});

export const CreateTimetableVersionSchema = z
  .object({
    sectionId: IdSchema,
    yearId: IdSchema,
    copyFromVersionId: IdSchema.optional(),
  })
  .strict();
export const TimetableNewVersionSchema = z.object({
  version: TimetableVersionDetailSchema,
  notCopied: z.array(
    z.object({
      reason: z.enum([
        'CLASS_GONE',
        'TEACHER_LEFT',
        'NO_ASSIGNMENT',
        'TIMES_CHANGED',
        'ARCHIVED',
      ]),
      description: z.string(),
    }),
  ),
});

const timetableEntryShape = {
  weekday: CalendarWeekdaySchema,
  slotId: IdSchema,
  double: z.boolean(),
  kind: TimetableEntryKindSchema,
  parts: z.array(TimetablePartInputSchema).min(1).max(20),
};
export const CreateTimetableEntrySchema = z
  .object({ revision: TimetableRevisionSchema, ...timetableEntryShape })
  .strict()
  .superRefine(timetablePartRules);
export const UpdateTimetableEntrySchema = z
  .object(timetableEntryShape)
  .partial()
  .extend({ revision: TimetableRevisionSchema })
  .strict()
  .superRefine((value, ctx) => {
    if ((value.kind === undefined) !== (value.parts === undefined)) {
      ctx.addIssue({
        code: z.ZodIssueCode.custom,
        path: ['parts'],
        message: 'Send the kind and parts together.',
      });
    }
    timetablePartRules(value, ctx);
  });
export const TimetableEntrySaveResultSchema = z.object({
  entry: TimetableEntrySchema,
  revision: TimetableRevisionSchema,
  warnings: z.array(TimetableWarningSchema),
  clashes: z.array(TimetableClashSchema),
});
export const TimetableRevisionBodySchema = z
  .object({ revision: TimetableRevisionSchema })
  .strict();
export const TimetableRevisionResultSchema = z.object({
  revision: TimetableRevisionSchema,
});
export const ReturnTimetableVersionSchema = z
  .object({ revision: TimetableRevisionSchema, comments: ReasonSchema })
  .strict();

export const TimetableFitQuerySchema = z
  .object({
    classIds: TimetableQueryIdsSchema,
    teacherIds: TimetableQueryIdsSchema.optional(),
    roomId: IdSchema.optional(),
    double: queryBoolean.optional(),
  })
  .strict();
export const TimetableFitSchema = z.object({
  slots: z.array(
    z.object({
      weekday: CalendarWeekdaySchema,
      slotId: IdSchema,
      start: TimeSchema,
      end: TimeSchema,
    }),
  ),
});
export const TimetableDraftFreeQuerySchema = z
  .object({
    weekday: CalendarWeekdaySchema,
    start: TimeSchema,
    end: TimeSchema,
  })
  .strict()
  .refine(
    (value) => value.end > value.start,
    'The end is not after the start.',
  );
export const TimetableFreeSchema = z.object({
  teachers: z.array(TimetableStaffRefSchema),
  rooms: z.array(NamedRefSchema),
});

export const TimetableChecksSchema = z.object({
  clashes: z.array(TimetableClashSchema),
  warnings: z.array(TimetableWarningSchema),
  emptyPeriods: z.array(
    z.object({
      class: NamedRefSchema,
      weekday: CalendarWeekdaySchema,
      start: TimeSchema,
      end: TimeSchema,
    }),
  ),
  studentsInNoGroup: z.array(
    z.object({ entryId: IdSchema, studentId: IdSchema, name: z.string() }),
  ),
  subjectPeriods: z.array(
    z.object({
      class: NamedRefSchema,
      subject: NamedRefSchema,
      needed: z.number().int(),
      planned: z.number().int(),
    }),
  ),
});

export const PublishTimetableSchema = z
  .object({
    versions: z
      .array(
        z
          .object({ versionId: IdSchema, revision: TimetableRevisionSchema })
          .strict(),
      )
      .min(1)
      .refine(
        (list) => new Set(list.map((v) => v.versionId)).size === list.length,
        'A version is listed twice.',
      ),
    startDate: DateSchema,
    confirm: z.boolean().optional(),
  })
  .strict();
export const TimetablePublicationSchema = z.object({
  versions: z.array(TimetableVersionSchema),
  warnings: z.array(TimetableWarningSchema),
});
