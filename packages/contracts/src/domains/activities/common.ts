// Values the activities records share.

import { z } from 'zod';
import {
  DateSchema,
  IdSchema,
  MEGABYTE,
  NamedRefSchema,
  PersonRefSchema,
} from '../../shared/primitives.ts';

// The documents set no sizes; these are the chosen limits.
export const ACTIVITY_IDS_MAX = 5000;
export const ACTIVITY_TEACHERS_MAX = 20;
export const ACTIVITY_LOGO_MAX_BYTES = 2 * MEGABYTE;
export const ACTIVITY_LOGO_MIME_TYPES = ['image/jpeg', 'image/png'] as const;

/** One optional picture sent beside the fields of the request. */
export const ACTIVITY_LOGO_UPLOAD = {
  field: 'logo',
  maxBytes: ACTIVITY_LOGO_MAX_BYTES,
  mimeTypes: ACTIVITY_LOGO_MIME_TYPES,
} as const;

export const ActivityIdListSchema = z.array(IdSchema).max(ACTIVITY_IDS_MAX);

export const ActivityActorSchema = z.object({
  accountId: IdSchema,
  name: z.string(),
});

export const ActivityStudentRefSchema = PersonRefSchema.extend({
  studentId: IdSchema,
  class: NamedRefSchema.nullable(),
});

export const ActivityTeacherSchema = PersonRefSchema.extend({
  staffMemberId: IdSchema,
});

/** The body of PUT …/in-charge for a house or a club: at least one teacher (ACT-05, ACT-06). */
export const SetActivityInChargeSchema = z
  .object({
    yearId: IdSchema,
    teacherIds: z.array(IdSchema).min(1).max(ACTIVITY_TEACHERS_MAX),
  })
  .strict();

export const ActivityInChargeSchema = z.object({
  yearId: IdSchema,
  teachers: z.array(ActivityTeacherSchema),
});

export const ActivityPeriodSchema = z.object({
  from: DateSchema,
  to: DateSchema.nullable(),
});
