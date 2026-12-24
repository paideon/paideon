// Qualifications, documents, and the employment and document type lists.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateTimeSchema,
  FileRefSchema,
  IdSchema,
  MEGABYTE,
  text,
} from '../../shared/primitives.ts';
import { StaffActorSchema } from './records.ts';

/** STA-23, STU-24: qualification files, documents and performance note files. */
export const STAFF_FILE_MAX_BYTES = 10 * MEGABYTE;
export const STAFF_FILE_MIME_TYPES = [
  'application/pdf',
  'image/jpeg',
  'image/png',
] as const;

// ───── Qualifications (STA-11) ─────

const staffQualificationShape = {
  name: text(200),
  institution: text(200),
  year: z.number().int().min(1900).max(2200),
};

export const StaffQualificationSchema = z.object({
  id: IdSchema,
  name: z.string(),
  institution: z.string(),
  year: z.number().int(),
  file: FileRefSchema.nullable(),
});
export const StaffQualificationListSchema = paginated(StaffQualificationSchema);
export const CreateStaffQualificationSchema = z
  .object(staffQualificationShape)
  .strict();
export const UpdateStaffQualificationSchema = z
  .object(staffQualificationShape)
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');

// ───── Documents (STA-24, STA-25) ─────

export const StaffDocumentSchema = z.object({
  id: IdSchema,
  type: z.object({ id: IdSchema, name: z.string() }),
  file: FileRefSchema,
  uploadedBy: StaffActorSchema,
  uploadedAt: DateTimeSchema,
  removedBy: StaffActorSchema.nullable(),
  removedAt: DateTimeSchema.nullable(),
});
export const StaffDocumentListSchema = paginated(StaffDocumentSchema);
export const UploadStaffDocumentSchema = z
  .object({ typeId: IdSchema })
  .strict();

// ───── Lists a school keeps (STA-10, STA-23) ─────

/** An employment type or a staff document type. An archived one cannot be newly chosen. */
export const StaffListItemSchema = z.object({
  id: IdSchema,
  name: z.string(),
  archived: z.boolean(),
});
export const StaffListItemListSchema = paginated(StaffListItemSchema);
export const StaffListItemQuerySchema = ListQuerySchema;
export const CreateStaffListItemSchema = z.object({ name: text(80) }).strict();
export const UpdateStaffListItemSchema = z
  .object({ name: text(80).optional(), archived: z.boolean().optional() })
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');
