// Settings, the school's lists and the certificate template (ACT-24).

import { z } from 'zod';
import { paginated } from '../../shared/pagination.ts';
import { IdSchema, NameSchema, text } from '../../shared/primitives.ts';

export const ACTIVITY_CLUB_LIMIT_MAX = 100;
export const ACTIVITY_LIST_MAX = 100;
export const ACTIVITY_PLACE_MAX = 100;
export const ACTIVITY_TABLE_POINTS_MAX = 10000;
export const ACTIVITY_WORDING_MAX = 1000;
export const ACTIVITY_SIGNATURE_LINES_MAX = 6;

export const ACTIVITY_EVENT_KINDS = [
  'SPORTS_MEET',
  'COMPETITION',
  'TOURNAMENT',
  'CULTURAL',
  'TRIP',
  'OTHER',
] as const;
export const ActivityEventKindSchema = z.enum(ACTIVITY_EVENT_KINDS);
export const ACTIVITY_POSITION_TARGETS = ['SCHOOL', 'HOUSE', 'CLUB'] as const;
export const ActivityPositionTargetSchema = z.enum(ACTIVITY_POSITION_TARGETS);

const uniqueNames = (items: readonly { name: string }[]) =>
  new Set(items.map((item) => item.name.toLowerCase())).size === items.length;
const UNIQUE_NAMES = 'Each name can be used once.';

export const ActivitySettingsSchema = z.object({
  clubLimit: z.number().int().positive().nullable(),
});

/** null removes the limit. A figure out of range is ACTIVITIES_SETTING_INVALID. */
export const UpdateActivitySettingsSchema = z
  .object({ clubLimit: z.number().nullable().optional() })
  .strict();

export function activityClubLimitError(
  clubLimit: number | null | undefined,
): 'ACTIVITIES_SETTING_INVALID' | null {
  if (clubLimit === null || clubLimit === undefined) return null;
  return Number.isInteger(clubLimit) &&
    clubLimit >= 1 &&
    clubLimit <= ACTIVITY_CLUB_LIMIT_MAX
    ? null
    : 'ACTIVITIES_SETTING_INVALID';
}

// Point reasons and award types
export const ActivityOptionSchema = z.object({
  id: IdSchema,
  name: z.string(),
});
export const ActivityOptionListSchema = paginated(ActivityOptionSchema);
export const ActivityOptionsSavedSchema = z.array(ActivityOptionSchema);
export const SetActivityOptionsSchema = z
  .array(z.object({ id: IdSchema.optional(), name: NameSchema }).strict())
  .max(ACTIVITY_LIST_MAX)
  .refine(uniqueNames, UNIQUE_NAMES);

// Points tables
export const ActivityPointsRowSchema = z.object({
  eventKind: ActivityEventKindSchema,
  place: z.number().int().positive(),
  points: z.number().int().positive(),
});
export const ActivityPointsTableSchema = z.array(ActivityPointsRowSchema);
export const SetActivityPointsTablesSchema = z
  .array(
    z
      .object({
        eventKind: ActivityEventKindSchema,
        place: z.number().int().min(1).max(ACTIVITY_PLACE_MAX),
        points: z.number().int().min(1).max(ACTIVITY_TABLE_POINTS_MAX),
      })
      .strict(),
  )
  .max(ACTIVITY_EVENT_KINDS.length * ACTIVITY_PLACE_MAX)
  .refine(
    (rows) =>
      new Set(rows.map((row) => `${row.eventKind} ${row.place}`)).size ===
      rows.length,
    'Each place is listed once.',
  );

// Positions
export const ActivityPositionSchema = z.object({
  id: IdSchema,
  name: z.string(),
  for: ActivityPositionTargetSchema,
});
export const ActivityPositionListSchema = paginated(ActivityPositionSchema);
export const ActivityPositionSavedSchema = z.array(ActivityPositionSchema);
export const SetActivityPositionsSchema = z
  .array(
    z
      .object({
        id: IdSchema.optional(),
        name: NameSchema,
        for: ActivityPositionTargetSchema,
      })
      .strict(),
  )
  .max(ACTIVITY_LIST_MAX)
  .refine(uniqueNames, UNIQUE_NAMES);

// Certificate template. Wording is empty until a school sets it.
export const ActivityCertificateTemplateSchema = z.object({
  logoUrl: z.string().nullable(),
  participationWording: z.string().nullable(),
  placeWording: z.string().nullable(),
  awardWording: z.string().nullable(),
  signatureLines: z.array(z.string()),
});
export const SetActivityCertificateTemplateSchema = z
  .object({
    participationWording: text(ACTIVITY_WORDING_MAX),
    placeWording: text(ACTIVITY_WORDING_MAX),
    awardWording: text(ACTIVITY_WORDING_MAX),
    // A single line arrives as plain text in a multipart request.
    signatureLines: z
      .preprocess(
        (value) => (typeof value === 'string' ? [value] : value),
        z.array(NameSchema).max(ACTIVITY_SIGNATURE_LINES_MAX),
      )
      .optional(),
  })
  .strict();
