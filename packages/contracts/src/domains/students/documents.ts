// Student documents and document types.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateTimeSchema,
  FileRefSchema,
  IdSchema,
  MEGABYTE,
  text,
} from '../../shared/primitives.ts';
import { StudentActorSchema } from './records.ts';

export const STUDENT_DOCUMENT_MAX_BYTES = 10 * MEGABYTE;
export const STUDENT_DOCUMENT_MIME_TYPES = [
  'application/pdf',
  'image/jpeg',
  'image/png',
] as const;

export const StudentDocumentTypeSchema = z.object({
  id: IdSchema,
  name: z.string(),
  archived: z.boolean(),
});
export const StudentDocumentTypeListSchema = paginated(
  StudentDocumentTypeSchema,
);
export const CreateStudentDocumentTypeSchema = z
  .object({ name: text(80) })
  .strict();
export const UpdateStudentDocumentTypeSchema = z
  .object({ name: text(80).optional(), archived: z.boolean().optional() })
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');

export const StudentDocumentSchema = z.object({
  id: IdSchema,
  type: z.object({ id: IdSchema, name: z.string() }),
  file: FileRefSchema,
  uploadedBy: StudentActorSchema,
  uploadedAt: DateTimeSchema,
  removedBy: StudentActorSchema.nullable(),
  removedAt: DateTimeSchema.nullable(),
});
export const StudentDocumentQuerySchema = ListQuerySchema;
export const StudentDocumentListSchema = paginated(StudentDocumentSchema);
export const UploadStudentDocumentSchema = z
  .object({ typeId: IdSchema })
  .strict();
