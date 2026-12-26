// Condition records, borrowing blocks, fines and stocktakes.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateTimeSchema,
  IdSchema,
  MoneySchema,
  NamedRefSchema,
  PositiveMoneySchema,
  ReasonSchema,
  text,
} from '../../shared/primitives.ts';
import { LibraryCopySchema } from './catalogue.ts';
import {
  LibraryActorSchema,
  LibraryBarcodeNumberSchema,
  LibraryBorrowerSchema,
  LibraryCopyStatusSchema,
  LibraryTitleRefSchema,
} from './common.ts';

export const LIBRARY_COPY_EVENT_TYPES = [
  'LOST',
  'DAMAGED',
  'REPAIRED',
  'FOUND',
  'WITHDRAWN',
  'RESTORED',
] as const;
export const LibraryCopyEventTypeSchema = z.enum(LIBRARY_COPY_EVENT_TYPES);

// ───── Condition records ─────

export const LibraryCopyEventSchema = z.object({
  id: IdSchema,
  copyId: IdSchema,
  barcode: z.string(),
  title: LibraryTitleRefSchema,
  type: LibraryCopyEventTypeSchema,
  note: z.string().nullable(),
  /** The loan it happened during, and who had the copy. */
  loanId: IdSchema.nullable(),
  borrower: LibraryBorrowerSchema.nullable(),
  recordedAt: DateTimeSchema,
  recordedBy: LibraryActorSchema,
  replacementNote: z.string().nullable(),
  replacementCopyId: IdSchema.nullable(),
  replacementRecordedAt: DateTimeSchema.nullable(),
  replacementRecordedBy: LibraryActorSchema.nullable(),
});
export const LibraryCopyEventListSchema = paginated(LibraryCopyEventSchema);

export const LibraryCopyEventQuerySchema = ListQuerySchema.extend({
  copyId: IdSchema.optional(),
  borrowerId: IdSchema.optional(),
  type: LibraryCopyEventTypeSchema.optional(),
});

export const CreateLibraryCopyEventSchema = z
  .object({ type: LibraryCopyEventTypeSchema, note: text(1000).optional() })
  .strict()
  .refine((value) => value.type !== 'RESTORED' || Boolean(value.note), {
    message: 'Give the reason for restoring the copy.',
    path: ['note'],
  });

export const CreateLibraryReplacementSchema = z
  .object({ note: text(1000), replacementCopyId: IdSchema.optional() })
  .strict();

// ───── Blocks ─────

export const LibraryBlockSchema = z.object({
  id: IdSchema,
  borrowerId: IdSchema,
  copyEventId: IdSchema,
  note: z.string().nullable(),
  placedAt: DateTimeSchema,
  placedBy: LibraryActorSchema,
  removedAt: DateTimeSchema.nullable(),
  removedBy: LibraryActorSchema.nullable(),
  removalReason: z.string().nullable(),
});

export const CreateLibraryBlockSchema = z
  .object({
    borrowerId: IdSchema,
    copyEventId: IdSchema,
    note: text(1000).optional(),
  })
  .strict();

export const RemoveLibraryBlockSchema = z
  .object({ reason: ReasonSchema })
  .strict();

// ───── Fines ─────

export const LibraryFinePaymentSchema = z.object({
  id: IdSchema,
  amount: MoneySchema,
  paidAt: DateTimeSchema,
  recordedBy: LibraryActorSchema,
  /** Taken at the accounts office (FIN-22). */
  fromFinance: z.boolean(),
  /** Set when Finance cancelled or refunded the payment; it then no longer counts. */
  cancelledAt: DateTimeSchema.nullable(),
});

export const LibraryFineSchema = z.object({
  id: IdSchema,
  loanId: IdSchema,
  borrower: LibraryBorrowerSchema,
  title: LibraryTitleRefSchema,
  lateSchoolDays: z.number().int().positive(),
  dailyAmount: MoneySchema,
  amount: MoneySchema,
  paidAmount: MoneySchema,
  cancelledAmount: MoneySchema.nullable(),
  cancelReason: z.string().nullable(),
  /** The fine, less payments that still count and any cancelled amount. */
  amountOwed: MoneySchema,
  createdAt: DateTimeSchema,
  payments: z.array(LibraryFinePaymentSchema),
});
export const LibraryFineListSchema = paginated(LibraryFineSchema);

export const LibraryOwnFineSchema = LibraryFineSchema.omit({
  borrower: true,
  payments: true,
}).extend({
  payments: z.array(LibraryFinePaymentSchema.omit({ recordedBy: true })),
});
export const LibraryOwnFineListSchema = paginated(LibraryOwnFineSchema);

export const RecordLibraryFinePaymentSchema = z
  .object({ amount: PositiveMoneySchema, paidAt: DateTimeSchema })
  .strict();

export const CancelLibraryFineSchema = z
  .object({ reason: ReasonSchema })
  .strict();

export const LibraryCopyEventResultSchema = z.object({
  event: LibraryCopyEventSchema,
  copyStatus: LibraryCopyStatusSchema,
  /** For a loan closed as lost, when a fine is due. */
  fine: LibraryFineSchema.nullable(),
});

// ───── Stocktake ─────

export const LibraryStocktakeSchema = z.object({
  id: IdSchema,
  /** Empty means the whole library. */
  shelves: z.array(NamedRefSchema),
  startedAt: DateTimeSchema,
  startedBy: LibraryActorSchema,
  finishedAt: DateTimeSchema.nullable(),
  scanCount: z.number().int().nonnegative(),
});
export const LibraryStocktakeListSchema = paginated(LibraryStocktakeSchema);

export const CreateLibraryStocktakeSchema = z
  .object({ shelfIds: z.array(IdSchema).max(500).optional() })
  .strict();

export const AddLibraryStocktakeScanSchema = z
  .object({ barcode: LibraryBarcodeNumberSchema, shelfId: IdSchema })
  .strict();

export const LibraryStocktakeScanSchema = z.object({
  id: IdSchema,
  barcode: z.string(),
  shelfId: IdSchema,
  scannedAt: DateTimeSchema,
  /** Null for a label that is not linked to a copy. */
  copy: LibraryCopySchema.nullable(),
  title: LibraryTitleRefSchema.nullable(),
});

const stocktakeCopy = z.object({
  copy: LibraryCopySchema,
  title: LibraryTitleRefSchema,
});

export const LibraryStocktakeResultsSchema = z.object({
  stocktake: LibraryStocktakeSchema,
  missing: z.array(stocktakeCopy),
  misplaced: z.array(stocktakeCopy.extend({ foundShelf: NamedRefSchema })),
  unexpected: z.array(stocktakeCopy.extend({ foundShelf: NamedRefSchema })),
});
