// Achievements, certificates and the activity record (ACT-18 to ACT-20).

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  LongTextSchema,
  NamedRefSchema,
  text,
  TitleSchema,
} from '../../shared/primitives.ts';
import {
  ActivityActorSchema,
  ActivityPeriodSchema,
  ActivityStudentRefSchema,
} from './common.ts';

export const ACTIVITY_LEVELS = [
  'SCHOOL',
  'ZONAL',
  'PROVINCIAL',
  'NATIONAL',
  'INTERNATIONAL',
] as const;
export const ActivityLevelSchema = z.enum(ACTIVITY_LEVELS);
export const ACTIVITY_PLACE_TEXT_MAX = 100;

const achievementShape = {
  studentId: IdSchema,
  awardTypeId: IdSchema.nullish(),
  competition: TitleSchema.nullish(),
  level: ActivityLevelSchema,
  place: text(ACTIVITY_PLACE_TEXT_MAX).nullish(),
  date: DateSchema,
  note: LongTextSchema.nullish(),
  eventId: IdSchema.nullish(),
};
export const RecordActivityAchievementSchema = z
  .object(achievementShape)
  .strict()
  .refine(
    (achievement) =>
      Boolean(achievement.awardTypeId || achievement.competition),
    {
      message: 'Choose an award type or name the competition.',
      path: ['competition'],
    },
  );
/** The rule above applies to the record as it will be saved. */
export const CorrectActivityAchievementSchema = z
  .object(achievementShape)
  .partial()
  .strict();

const recordedShape = {
  awardType: NamedRefSchema.nullable(),
  competition: z.string().nullable(),
  level: ActivityLevelSchema,
  place: z.string().nullable(),
  date: DateSchema,
  note: z.string().nullable(),
  event: NamedRefSchema.nullable(),
  version: z.number().int().positive(),
};
export const ActivityAchievementSchema = z.object({
  id: IdSchema,
  student: ActivityStudentRefSchema,
  ...recordedShape,
});
export const ActivityAchievementListSchema = paginated(
  ActivityAchievementSchema,
);
export const ActivityAchievementQuerySchema = ListQuerySchema.extend({
  studentId: IdSchema.optional(),
  level: ActivityLevelSchema.optional(),
  from: DateSchema.optional(),
  to: DateSchema.optional(),
});
/** Earlier versions, with who replaced each and when. */
export const ActivityAchievementHistorySchema = paginated(
  z.object({
    ...recordedShape,
    student: ActivityStudentRefSchema,
    changedBy: ActivityActorSchema.nullable(),
    changedAt: DateTimeSchema,
  }),
);

/** For a student (alone or within one event), an item, an event or an achievement. */
export const ActivityCertificateQuerySchema = z
  .object({
    studentId: IdSchema.optional(),
    itemId: IdSchema.optional(),
    eventId: IdSchema.optional(),
    achievementId: IdSchema.optional(),
  })
  .refine(
    (query) => Object.values(query).some((value) => value !== undefined),
    'Say what to print.',
  );

export const ActivityRecordQuerySchema = z.object({
  yearId: IdSchema.optional(),
});
export const ActivityRecordSchema = z.object({
  student: ActivityStudentRefSchema,
  years: z.array(
    z.object({
      year: NamedRefSchema,
      houses: z.array(ActivityPeriodSchema.extend({ house: NamedRefSchema })),
      clubs: z.array(ActivityPeriodSchema.extend({ club: NamedRefSchema })),
      positions: z.array(
        ActivityPeriodSchema.extend({
          position: z.string(),
          house: NamedRefSchema.nullable(),
          club: NamedRefSchema.nullable(),
        }),
      ),
      events: z.array(NamedRefSchema),
      places: z.array(
        z.object({
          event: NamedRefSchema,
          item: NamedRefSchema,
          place: z.number().int().positive(),
        }),
      ),
      awards: z.array(ActivityAchievementSchema),
    }),
  ),
});
