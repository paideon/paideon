// Reports and school settings.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  IdSchema,
  PositiveMoneySchema,
  MoneySchema,
} from '../../shared/primitives.ts';
import {
  LibraryBorrowerSchema,
  LibraryCopyStatusSchema,
  LibraryTitleRefSchema,
} from './common.ts';
import { LibraryCopyEventSchema } from './condition.ts';
import { LibraryLoanSchema } from './lending.ts';

export const LIBRARY_REPORTS = [
  'current-loans',
  'overdue',
  'most-borrowed',
  'lost-damaged',
] as const;
export const LibraryReportNameSchema = z.enum(LIBRARY_REPORTS);

/** The documents say a report can be filtered but name no filters. A date range is offered. */
export const LibraryReportExportQuerySchema = ListQuerySchema.omit({
  page: true,
  pageSize: true,
}).extend({
  from: DateSchema.optional(),
  to: DateSchema.optional(),
});
export const LibraryReportQuerySchema = ListQuerySchema.extend({
  from: DateSchema.optional(),
  to: DateSchema.optional(),
});

const loanRow = z.object({
  loan: LibraryLoanSchema,
  borrower: LibraryBorrowerSchema,
});

export const LibraryReportSchema = z.discriminatedUnion('report', [
  paginated(loanRow).extend({ report: z.literal('current-loans') }),
  paginated(
    loanRow.extend({ daysOverdue: z.number().int().positive() }),
  ).extend({ report: z.literal('overdue') }),
  paginated(
    z.object({
      title: LibraryTitleRefSchema,
      loanCount: z.number().int().positive(),
    }),
  ).extend({ report: z.literal('most-borrowed') }),
  paginated(
    z.object({
      copyId: IdSchema,
      barcode: z.string(),
      title: LibraryTitleRefSchema,
      status: LibraryCopyStatusSchema,
      event: LibraryCopyEventSchema,
    }),
  ).extend({ report: z.literal('lost-damaged') }),
]);

// ───── Settings ─────

/** LIB-12, 13, 14, 18, 49, 53 and 74. */
export const LIBRARY_DEFAULT_SETTINGS = {
  studentLoanLimit: 2,
  staffLoanLimit: 10,
  loanLengthDays: 14,
  renewalLimit: 1,
  holdSchoolDays: 3,
  reservationLimit: 2,
  overdueStopsBorrowing: false,
  finesEnabled: false,
  fineDailyAmount: null,
  fineGraceDays: null,
  fineMaximumPerLoan: null,
} as const;

const count = z.number().int().min(0).max(1000);
const days = z.number().int().min(1).max(365);
const graceDays = z.number().int().min(0).max(365);

export const LibrarySettingsSchema = z.object({
  studentLoanLimit: count,
  staffLoanLimit: count,
  loanLengthDays: days,
  renewalLimit: count,
  holdSchoolDays: days,
  reservationLimit: count,
  overdueStopsBorrowing: z.boolean(),
  finesEnabled: z.boolean(),
  fineDailyAmount: MoneySchema.nullable(),
  fineGraceDays: graceDays.nullable(),
  fineMaximumPerLoan: MoneySchema.nullable(),
});

/**
 * Turning fines on needs the three fine amounts (LIB-59). The server checks
 * them against what is already stored as well as what is sent.
 */
export const UpdateLibrarySettingsSchema = LibrarySettingsSchema.extend({
  fineDailyAmount: PositiveMoneySchema.nullable(),
  fineMaximumPerLoan: PositiveMoneySchema.nullable(),
})
  .partial()
  .strict()
  .refine(
    (value) => Object.values(value).some((field) => field !== undefined),
    'Nothing to change.',
  )
  .refine(
    (value) =>
      !value.finesEnabled ||
      (value.fineDailyAmount !== null &&
        value.fineGraceDays !== null &&
        value.fineMaximumPerLoan !== null),
    'Fines need a daily amount, grace days and a maximum.',
  );
