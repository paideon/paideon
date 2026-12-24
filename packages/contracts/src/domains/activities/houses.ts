// Houses, placements and house points (ACT-01 to ACT-05).

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  ColourSchema,
  DateSchema,
  DateTimeSchema,
  IdSchema,
  MEGABYTE,
  NamedRefSchema,
  NameSchema,
  ReasonSchema,
} from '../../shared/primitives.ts';
import {
  ActivityActorSchema,
  ActivityPeriodSchema,
  ActivityStudentRefSchema,
  ActivityTeacherSchema,
  ACTIVITY_IDS_MAX,
} from './common.ts';

export const ACTIVITY_HOUSE_STATES = ['ACTIVE', 'RETIRED'] as const;
export const ActivityHouseStateSchema = z.enum(ACTIVITY_HOUSE_STATES);
export const ACTIVITY_ENTRY_POINTS_MAX = 100000;
export const ACTIVITY_IMPORT_MAX_BYTES = 5 * MEGABYTE;
export const ACTIVITY_IMPORT_MIME_TYPES = [
  'text/csv',
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
] as const;

export const ActivityHouseSchema = z.object({
  id: IdSchema,
  name: z.string(),
  colour: ColourSchema,
  logoUrl: z.string().nullable(),
  state: ActivityHouseStateSchema,
  /** For the current academic year. */
  teachersInCharge: z.array(ActivityTeacherSchema),
});
export const ActivityHouseListSchema = paginated(ActivityHouseSchema);
export const CreateActivityHouseSchema = z
  .object({ name: NameSchema, colour: ColourSchema })
  .strict();
export const UpdateActivityHouseSchema = CreateActivityHouseSchema.partial();
/** `retired` is the house when it was kept; null when it was removed altogether. */
export const ActivityHouseRemovedSchema = z.object({
  retired: ActivityHouseSchema.nullable(),
});

export const ActivityHouseMemberListSchema = paginated(
  ActivityStudentRefSchema.extend({ from: DateSchema }),
);
export const ActivityHouseHistoryListSchema = paginated(
  ActivityPeriodSchema.extend({ house: NamedRefSchema }),
);

/** Class by class, not saved until it is sent to PUT /activities/placements. */
export const ActivityPlacementSuggestionSchema = z.object({
  placements: z.array(
    z.object({ student: ActivityStudentRefSchema, house: NamedRefSchema }),
  ),
});

// A student listed twice is ACTIVITIES_PLACEMENT_INVALID, so it is not refused here.
export const SetActivityPlacementsSchema = z
  .array(z.object({ studentId: IdSchema, houseId: IdSchema }).strict())
  .min(1)
  .max(ACTIVITY_IDS_MAX);

export function activityPlacementError(
  rows: readonly { studentId: string }[],
): 'ACTIVITIES_PLACEMENT_INVALID' | null {
  return new Set(rows.map((row) => row.studentId)).size === rows.length
    ? null
    : 'ACTIVITIES_PLACEMENT_INVALID';
}

export const ActivityPlacementsSavedSchema = z.array(
  z.object({ studentId: IdSchema, houseId: IdSchema, from: DateSchema }),
);

/** Read from a file and not saved: staff confirm with PUT /activities/placements. */
export const ActivityPlacementImportSchema = z.object({
  placements: z.array(
    z.object({
      row: z.number().int().positive(),
      student: ActivityStudentRefSchema,
      house: NamedRefSchema,
    }),
  ),
  errors: z.array(
    z.object({ row: z.number().int().positive(), message: z.string() }),
  ),
});

// House points
export const ActivityPointEntrySchema = z.object({
  id: IdSchema,
  house: NamedRefSchema,
  student: ActivityStudentRefSchema.nullable(),
  points: z.number().int(),
  /** null on the points an event result gave, which name the item. */
  reason: NamedRefSchema.nullable(),
  date: DateSchema,
  event: NamedRefSchema.nullable(),
  item: NamedRefSchema.nullable(),
  note: z.string().nullable(),
  reversesId: IdSchema.nullable(),
  reversedById: IdSchema.nullable(),
  givenBy: ActivityActorSchema,
  givenAt: DateTimeSchema,
});
export const ActivityPointEntryListSchema = paginated(ActivityPointEntrySchema);
export const ActivityPointQuerySchema = ListQuerySchema.extend({
  houseId: IdSchema.optional(),
  studentId: IdSchema.optional(),
  eventId: IdSchema.optional(),
  from: DateSchema.optional(),
  to: DateSchema.optional(),
});

// What the points themselves must be is answered with ACTIVITIES_POINTS_INVALID,
// so use activityPointsError() after parsing.
export const GiveActivityPointsSchema = z
  .object({
    houseId: IdSchema.optional(),
    studentId: IdSchema.optional(),
    points: z
      .number()
      .min(-ACTIVITY_ENTRY_POINTS_MAX)
      .max(ACTIVITY_ENTRY_POINTS_MAX),
    reasonId: IdSchema,
    date: DateSchema,
    eventId: IdSchema.optional(),
    note: ReasonSchema.optional(),
  })
  .strict()
  .refine(
    (entry) =>
      (entry.houseId === undefined) !== (entry.studentId === undefined),
    {
      message: 'Choose a house or a student.',
      path: ['houseId'],
    },
  );

export function activityPointsError(entry: {
  points: number;
  note?: string | undefined;
}): 'ACTIVITIES_POINTS_INVALID' | null {
  if (!Number.isInteger(entry.points) || entry.points === 0)
    return 'ACTIVITIES_POINTS_INVALID';
  return entry.points < 0 && !entry.note?.trim()
    ? 'ACTIVITIES_POINTS_INVALID'
    : null;
}

export const ActivityRankingQuerySchema = z.object({
  yearId: IdSchema.optional(),
  termId: IdSchema.optional(),
});
export const ActivityRankingSchema = z.object({
  yearId: IdSchema,
  termId: IdSchema.nullable(),
  houses: z.array(
    z.object({
      house: NamedRefSchema.extend({ colour: ColourSchema }),
      points: z.number().int(),
      /** Equal totals share a rank and the next is skipped (ACT-04). */
      rank: z.number().int().positive(),
      /** Against the term before; null when there is none. A positive rankChange is a rise. */
      pointsChange: z.number().int().nullable(),
      rankChange: z.number().int().nullable(),
    }),
  ),
});
