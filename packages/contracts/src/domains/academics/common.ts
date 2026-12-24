// Values shared by the academics requests and responses.

import { z } from 'zod';
import {
  IdSchema,
  MEGABYTE,
  PersonRefSchema,
  text,
} from '../../shared/primitives.ts';

export const ACADEMICS_MEDIUMS = ['SINHALA', 'TAMIL', 'ENGLISH'] as const;
export const AcademicMediumSchema = z.enum(ACADEMICS_MEDIUMS);

// The documents set none of the sizes below; these are the chosen limits.
/** Lesson plan text and the typed text of a hand-in. */
export const ACADEMICS_LONG_TEXT_MAX = 20000;
export const ACADEMICS_TARGETS_MAX = 100;
export const ACADEMICS_LINKS_MAX = 20;
/** Students in one request, such as placing or returning many together. */
export const ACADEMICS_BULK_MAX = 500;
export const ACADEMICS_LIST_SUBJECTS_MAX = 100;
export const ACADEMICS_MARK_MAX = 9999.99;

/** Documents, images, PDFs, audio or video, the same in every school (ACA-20). */
export const ACADEMICS_FILE_MAX_BYTES = 50 * MEGABYTE;
export const ACADEMICS_FILES_PER_UPLOAD_MAX = 20;
export const ACADEMICS_FILE_MIME_TYPES = [
  'application/pdf',
  'application/msword',
  'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
  'application/vnd.ms-excel',
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  'application/vnd.ms-powerpoint',
  'application/vnd.openxmlformats-officedocument.presentationml.presentation',
  'text/plain',
  'image/jpeg',
  'image/png',
  'image/webp',
  'image/heic',
  'audio/mpeg',
  'audio/mp4',
  'audio/ogg',
  'audio/wav',
  'video/mp4',
  'video/webm',
  'video/quicktime',
] as const;

/** Only web addresses, so that a shared link can never run in the portal. */
export const AcademicLinkSchema = z
  .string()
  .trim()
  .url()
  .max(2000)
  .refine(
    (value) => /^https?:\/\//i.test(value),
    'Enter a web address starting with http or https.',
  );
export const AcademicLinksSchema = z
  .array(AcademicLinkSchema)
  .max(ACADEMICS_LINKS_MAX);

export const AcademicLongTextSchema = text(ACADEMICS_LONG_TEXT_MAX);

/** A mark: zero or more, with up to two decimals. The maximum is the assignment's. */
export const AcademicMarkSchema = z
  .number()
  .min(0)
  .max(ACADEMICS_MARK_MAX)
  .refine(
    (value) => Math.abs(value * 100 - Math.round(value * 100)) < 1e-6,
    'Use at most two decimals.',
  );

export function academicUnique(values: readonly string[]): boolean {
  return new Set(values).size === values.length;
}

/** A list of students for one action. */
export const AcademicStudentIdsSchema = z
  .array(IdSchema)
  .min(1)
  .max(ACADEMICS_BULK_MAX)
  .refine(academicUnique, 'A student is listed twice.');

/** A class, or a group of a split lesson. */
export const AcademicTargetInputSchema = z
  .object({ classId: IdSchema.optional(), groupId: IdSchema.optional() })
  .strict()
  .refine(
    (value) => (value.classId === undefined) !== (value.groupId === undefined),
    'Give a class or a group.',
  );
export const AcademicTargetsSchema = z
  .array(AcademicTargetInputSchema)
  .min(1)
  .max(ACADEMICS_TARGETS_MAX)
  .refine(
    (list) => academicUnique(list.map((t) => t.classId ?? t.groupId ?? '')),
    'A class or group is listed twice.',
  );

export const AcademicTargetSchema = z.object({
  classId: IdSchema.nullable(),
  groupId: IdSchema.nullable(),
  name: z.string(),
});

export const AcademicStudentRefSchema = PersonRefSchema.extend({
  studentId: IdSchema,
});
export const AcademicStaffRefSchema = z.object({
  staffId: IdSchema,
  name: z.string(),
});
export const AcademicActorSchema = z.object({
  accountId: IdSchema,
  name: z.string(),
});
