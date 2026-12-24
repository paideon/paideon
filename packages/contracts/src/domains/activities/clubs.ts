// Clubs, their members and sessions, and positions (ACT-06 to ACT-10).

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
  LongTextSchema,
  NamedRefSchema,
  NameSchema,
  text,
  TimeSchema,
} from '../../shared/primitives.ts';
import { CalendarWeekdaySchema } from '../calendar/days.ts';
import {
  ActivityActorSchema,
  ActivityIdListSchema,
  ActivityPeriodSchema,
  ActivityStudentRefSchema,
  ActivityTeacherSchema,
  ACTIVITY_IDS_MAX,
} from './common.ts';
import { ActivityPositionSchema } from './setup.ts';

export const ACTIVITY_CLUB_KINDS = [
  'CLUB',
  'SOCIETY',
  'TEAM',
  'UNIFORMED_GROUP',
  'OTHER',
] as const;
export const ActivityClubKindSchema = z.enum(ACTIVITY_CLUB_KINDS);
export const ACTIVITY_CLUB_STATES = ['OPEN', 'CLOSED'] as const;
export const ActivityClubStateSchema = z.enum(ACTIVITY_CLUB_STATES);
export const ACTIVITY_REQUEST_STATES = [
  'WAITING',
  'APPROVED',
  'DECLINED',
] as const;
export const ActivityRequestStateSchema = z.enum(ACTIVITY_REQUEST_STATES);
export const ACTIVITY_CLUB_PLACES_MAX = 10000;
export const ACTIVITY_MEETING_PLACE_MAX = 200;

export const ActivityClubSchema = z.object({
  id: IdSchema,
  name: z.string(),
  kind: ActivityClubKindSchema,
  description: z.string().nullable(),
  meetingDay: CalendarWeekdaySchema.nullable(),
  meetingTime: TimeSchema.nullable(),
  /** No grades means every grade. */
  grades: z.array(NamedRefSchema),
  places: z.number().int().positive().nullable(),
  state: ActivityClubStateSchema,
  memberCount: z.number().int().nonnegative(),
  /** For the current academic year. */
  teachersInCharge: z.array(ActivityTeacherSchema),
});
export const ActivityClubListSchema = paginated(ActivityClubSchema);
export const ActivityClubQuerySchema = ListQuerySchema.extend({
  kind: ActivityClubKindSchema.optional(),
  state: ActivityClubStateSchema.optional(),
});

export const CreateActivityClubSchema = z
  .object({
    name: NameSchema,
    kind: ActivityClubKindSchema,
    description: LongTextSchema.nullish(),
    meetingDay: CalendarWeekdaySchema.nullish(),
    meetingTime: TimeSchema.nullish(),
    gradeIds: ActivityIdListSchema.optional(),
    places: z.number().int().min(1).max(ACTIVITY_CLUB_PLACES_MAX).nullish(),
  })
  .strict();
export const UpdateActivityClubSchema = CreateActivityClubSchema.partial();

// Join requests
export const ActivityClubRequestSchema = z.object({
  id: IdSchema,
  club: NamedRefSchema,
  student: ActivityStudentRefSchema,
  state: ActivityRequestStateSchema,
  requestedAt: DateTimeSchema,
  decidedBy: ActivityActorSchema.nullable(),
  decidedAt: DateTimeSchema.nullable(),
});
export const ActivityClubRequestListSchema = paginated(
  ActivityClubRequestSchema,
);
export const ActivityClubRequestQuerySchema = ListQuerySchema.extend({
  state: ActivityRequestStateSchema.optional(),
});

// Members
export const ActivityClubMemberSchema = ActivityPeriodSchema.extend({
  id: IdSchema,
  clubId: IdSchema,
  student: ActivityStudentRefSchema,
});
export const ActivityClubMemberListSchema = paginated(ActivityClubMemberSchema);
/** current=false includes ended memberships. */
export const ActivityClubMemberQuerySchema = ListQuerySchema.extend({
  current: queryBoolean.optional(),
});
export const AddActivityClubMemberSchema = z
  .object({ studentId: IdSchema, from: DateSchema.optional() })
  .strict();

// Sessions
const sessionShape = {
  date: DateSchema,
  time: TimeSchema.nullish(),
  place: text(ACTIVITY_MEETING_PLACE_MAX).nullish(),
  note: LongTextSchema.nullish(),
};
export const CreateActivitySessionSchema = z.object(sessionShape).strict();
export const UpdateActivitySessionSchema =
  CreateActivitySessionSchema.partial();
export const ActivitySessionSchema = z.object({
  id: IdSchema,
  clubId: IdSchema,
  date: DateSchema,
  time: TimeSchema.nullable(),
  place: z.string().nullable(),
  note: z.string().nullable(),
  /** The members marked so far. */
  attendance: z.array(
    z.object({ student: ActivityStudentRefSchema, present: z.boolean() }),
  ),
});
export const ActivitySessionListSchema = paginated(ActivitySessionSchema);

// A person marked who is not a member is ACTIVITIES_SESSION_INVALID.
export const MarkActivityAttendanceSchema = z
  .array(z.object({ studentId: IdSchema, present: z.boolean() }).strict())
  .min(1)
  .max(ACTIVITY_IDS_MAX)
  .refine(
    (rows) => new Set(rows.map((row) => row.studentId)).size === rows.length,
    'Mark each student once.',
  );

export const ActivityClubAttendanceListSchema = paginated(
  z.object({
    student: ActivityStudentRefSchema,
    /** Sessions held while a member. */
    held: z.number().int().nonnegative(),
    attended: z.number().int().nonnegative(),
    /** null when none was held. */
    percentage: z.number().min(0).max(100).nullable(),
  }),
);

// Positions
export const ActivityPositionHolderSchema = ActivityPeriodSchema.extend({
  id: IdSchema,
  position: ActivityPositionSchema,
  student: ActivityStudentRefSchema,
  house: NamedRefSchema.nullable(),
  club: NamedRefSchema.nullable(),
});
export const ActivityPositionHolderListSchema = paginated(
  ActivityPositionHolderSchema,
);
export const ActivityPositionHolderQuerySchema = ListQuerySchema.extend({
  houseId: IdSchema.optional(),
  clubId: IdSchema.optional(),
  yearId: IdSchema.optional(),
});
// A house or club that does not fit the position is ACTIVITIES_POSITION_INVALID.
export const AssignActivityPositionSchema = z
  .object({
    positionId: IdSchema,
    studentId: IdSchema,
    houseId: IdSchema.optional(),
    clubId: IdSchema.optional(),
    from: DateSchema,
  })
  .strict();
