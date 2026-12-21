// The catalogue: titles, copies, barcodes, labels, imports, categories and shelves.

import { z } from 'zod';
import {
  ListQuerySchema,
  paginated,
  queryBoolean,
} from '../../shared/pagination.ts';
import {
  DateTimeSchema,
  IdSchema,
  LongTextSchema,
  MEGABYTE,
  NameSchema,
  NamedRefSchema,
  text,
} from '../../shared/primitives.ts';
import {
  LibraryActorSchema,
  LibraryBarcodeNumberSchema,
  LibraryBorrowerSchema,
  LibraryCopyConditionSchema,
  LibraryCopyStatusSchema,
  LibraryTitleRefSchema,
} from './common.ts';

/** The documents set no size limit for a cover. No documented endpoint uploads one. */
export const LIBRARY_COVER_MAX_BYTES = 5 * MEGABYTE;
export const LIBRARY_COVER_MIME_TYPES = ['image/jpeg', 'image/png'] as const;
/** The documents set no limit or format for the import spreadsheet. */
export const LIBRARY_IMPORT_MAX_BYTES = 5 * MEGABYTE;
export const LIBRARY_IMPORT_MIME_TYPES = [
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  'text/csv',
] as const;
/** The documents set no limit on how many numbers or labels one request makes. */
export const LIBRARY_MAX_BARCODES_PER_REQUEST = 500;

export const LIBRARY_IMPORT_STATUSES = ['CHECKED', 'CONFIRMED'] as const;
export const LibraryImportStatusSchema = z.enum(LIBRARY_IMPORT_STATUSES);

// ───── Categories and shelves ─────

export const LibraryListEntrySchema = z.object({
  id: IdSchema,
  name: z.string(),
  archived: z.boolean(),
});
export const LibraryListQuerySchema = ListQuerySchema.extend({
  archived: queryBoolean.optional(),
});
export const LibraryCategoryListSchema = paginated(LibraryListEntrySchema);
export const LibraryShelfListSchema = paginated(LibraryListEntrySchema);
export const CreateLibraryListEntrySchema = z
  .object({ name: NameSchema })
  .strict();
export const UpdateLibraryListEntrySchema = z
  .object({ name: NameSchema.optional(), archived: z.boolean().optional() })
  .strict()
  .refine(
    (value) => value.name !== undefined || value.archived !== undefined,
    'Change the name or archive it.',
  );

// ───── Titles ─────

export const LibraryTitleQuerySchema = ListQuerySchema.extend({
  categoryId: IdSchema.optional(),
  language: z.string().trim().max(60).optional(),
  available: queryBoolean.optional(),
  reviewed: queryBoolean.optional(),
});

/** Withdrawn copies are not counted. A copy is available only if it is for borrowing. */
export const LibraryCopyCountsSchema = z.object({
  total: z.number().int().nonnegative(),
  forBorrowing: z.number().int().nonnegative(),
  available: z.number().int().nonnegative(),
});

export const LibraryTitleSchema = z.object({
  id: IdSchema,
  title: z.string(),
  authors: z.array(z.string()),
  category: NamedRefSchema,
  isbn: z.string().nullable(),
  publisher: z.string().nullable(),
  publicationYear: z.number().int().nullable(),
  language: z.string().nullable(),
  description: z.string().nullable(),
  coverUrl: z.string().nullable(),
  deweyNumber: z.string().nullable(),
  reviewedAt: DateTimeSchema.nullable(),
  reviewedBy: LibraryActorSchema.nullable(),
});

export const LibraryTitleSummarySchema = LibraryTitleSchema.pick({
  id: true,
  title: true,
  authors: true,
  category: true,
  isbn: true,
  language: true,
  coverUrl: true,
  reviewedAt: true,
}).extend({ copies: LibraryCopyCountsSchema });
export const LibraryTitleListSchema = paginated(LibraryTitleSummarySchema);

/** Never says who has a copy (LIB-63). */
export const LibraryTitleDetailSchema = LibraryTitleSchema.extend({
  shelves: z.array(NamedRefSchema),
  copies: LibraryCopyCountsSchema,
});

const titleFields = {
  title: text(300),
  authors: z.array(text(200)).min(1).max(30),
  categoryId: IdSchema,
  isbn: text(20),
  publisher: text(200),
  publicationYear: z.number().int().min(1).max(2200),
  language: text(60),
  description: LongTextSchema,
  coverFileId: IdSchema,
  deweyNumber: text(40),
};

export const CreateLibraryTitleSchema = z
  .object({
    title: titleFields.title,
    authors: titleFields.authors,
    categoryId: titleFields.categoryId,
    isbn: titleFields.isbn.optional(),
    publisher: titleFields.publisher.optional(),
    publicationYear: titleFields.publicationYear.optional(),
    language: titleFields.language.optional(),
    description: titleFields.description.optional(),
    coverFileId: titleFields.coverFileId.optional(),
    deweyNumber: titleFields.deweyNumber.optional(),
  })
  .strict();

/** null clears an optional detail. */
export const UpdateLibraryTitleSchema = z
  .object({
    title: titleFields.title.optional(),
    authors: titleFields.authors.optional(),
    categoryId: titleFields.categoryId.optional(),
    isbn: titleFields.isbn.nullable().optional(),
    publisher: titleFields.publisher.nullable().optional(),
    publicationYear: titleFields.publicationYear.nullable().optional(),
    language: titleFields.language.nullable().optional(),
    description: titleFields.description.nullable().optional(),
    coverFileId: titleFields.coverFileId.nullable().optional(),
    deweyNumber: titleFields.deweyNumber.nullable().optional(),
  })
  .strict();

/** What an online book database knows. Nothing is saved until a person checks it (LIB-21). */
export const LibraryIsbnLookupSchema = z.object({
  isbn: z.string(),
  found: z.boolean(),
  title: z.string().nullable(),
  authors: z.array(z.string()),
  publisher: z.string().nullable(),
  publicationYear: z.number().int().nullable(),
  language: z.string().nullable(),
  description: z.string().nullable(),
});

// ───── Copies ─────

export const LibraryCopySchema = z.object({
  id: IdSchema,
  titleId: IdSchema,
  barcode: z.string(),
  shelf: NamedRefSchema,
  condition: LibraryCopyConditionSchema,
  status: LibraryCopyStatusSchema,
  forBorrowing: z.boolean(),
});

export const LibraryCopyListSchema = paginated(LibraryCopySchema);

/** The copy and its title. The open loan is sent only with library.lend or library.copy.status. */
export const LibraryCopyLookupSchema = z.object({
  copy: LibraryCopySchema,
  title: LibraryTitleRefSchema,
  openLoan: z
    .object({
      id: IdSchema,
      issuedAt: DateTimeSchema,
      dueDate: z.string(),
      borrower: LibraryBorrowerSchema,
    })
    .nullable()
    .optional(),
});

export const CreateLibraryCopySchema = z
  .object({
    /** Left out to get a new number. */
    barcode: LibraryBarcodeNumberSchema.optional(),
    shelfId: IdSchema,
    condition: LibraryCopyConditionSchema,
    forBorrowing: z.boolean().optional(),
  })
  .strict();

export const UpdateLibraryCopySchema = z
  .object({
    shelfId: IdSchema.optional(),
    condition: LibraryCopyConditionSchema.optional(),
    forBorrowing: z.boolean().optional(),
  })
  .strict()
  .refine(
    (value) => Object.values(value).some((field) => field !== undefined),
    'Nothing to change.',
  );

// ───── Barcodes and labels ─────

export const CreateLibraryBarcodesSchema = z
  .object({
    count: z.number().int().min(1).max(LIBRARY_MAX_BARCODES_PER_REQUEST),
  })
  .strict();

export const LibraryBarcodeListSchema = z.object({
  barcodes: z.array(
    z.object({ id: IdSchema, number: z.string(), issuedAt: DateTimeSchema }),
  ),
});

/** Blank labels are chosen by number, labels for catalogued copies by copy (LIB-24). */
export const LibraryLabelSheetSchema = z
  .object({
    barcodeNumbers: z
      .array(LibraryBarcodeNumberSchema)
      .min(1)
      .max(LIBRARY_MAX_BARCODES_PER_REQUEST)
      .optional(),
    copyIds: z
      .array(IdSchema)
      .min(1)
      .max(LIBRARY_MAX_BARCODES_PER_REQUEST)
      .optional(),
  })
  .strict()
  .refine(
    (value) =>
      (value.barcodeNumbers === undefined) !== (value.copyIds === undefined),
    'Send barcode numbers or copies.',
  );

// ───── Imports ─────

export const LibraryImportRowResultSchema = z.object({
  position: z.number().int().min(1),
  data: z.record(z.string(), z.string()),
  valid: z.boolean(),
  errors: z.array(z.string()),
  /** Set once the row has been saved. */
  titleId: IdSchema.nullable(),
  copyId: IdSchema.nullable(),
});

export const LibraryImportSchema = z.object({
  id: IdSchema,
  status: LibraryImportStatusSchema,
  validRows: z.number().int().nonnegative(),
  errorRows: z.number().int().nonnegative(),
  rowResults: z.array(LibraryImportRowResultSchema),
});
