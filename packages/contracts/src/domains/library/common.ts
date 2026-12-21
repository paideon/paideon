// Shapes used by more than one part of the library.

import { z } from 'zod';
import { DateSchema, IdSchema, text } from '../../shared/primitives.ts';

export const libraryToday = () =>
  new Intl.DateTimeFormat('en-CA', { timeZone: 'Asia/Colombo' }).format(
    new Date(),
  );

/** The real date of a paper record entered later. It cannot be in the future. */
export const LibraryPastDateSchema = DateSchema.refine(
  (value) => value <= libraryToday(),
  'The date is in the future.',
);

/** A scanned or typed book barcode. One that was not issued is refused by the server. */
export const LibraryBarcodeNumberSchema = text(60);

export const LIBRARY_COPY_CONDITIONS = ['GOOD', 'FAIR', 'POOR'] as const;
export const LibraryCopyConditionSchema = z.enum(LIBRARY_COPY_CONDITIONS);

export const LIBRARY_COPY_STATUSES = [
  'AVAILABLE',
  'ON_LOAN',
  'ON_HOLD',
  'LOST',
  'DAMAGED',
  'WITHDRAWN',
] as const;
export const LibraryCopyStatusSchema = z.enum(LIBRARY_COPY_STATUSES);

export const LibraryActorSchema = z.object({
  accountId: IdSchema,
  name: z.string(),
});

export const LibraryTitleRefSchema = z.object({
  id: IdSchema,
  title: z.string(),
  authors: z.array(z.string()),
});

/** What the desk sees about a person: basic details only, never the full profile. */
export const LibraryBorrowerSchema = z.object({
  personId: IdSchema,
  paideonId: z.string(),
  name: z.string(),
  photoUrl: z.string().nullable(),
  admissionNumber: z.string().nullable(),
  employeeId: z.string().nullable(),
  className: z.string().nullable(),
  jobTitle: z.string().nullable(),
  libraryCardNumber: z.string().nullable(),
});

export type LibraryBorrower = z.infer<typeof LibraryBorrowerSchema>;
