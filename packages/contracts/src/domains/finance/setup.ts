// School settings, the lists and the fee schedule.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  IdSchema,
  MoneySchema,
  NamedRefSchema,
  NameSchema,
  PositiveMoneySchema,
  text,
} from '../../shared/primitives.ts';

// ───── Settings (FIN-39) ─────

export const FINANCE_RECEIPT_PREFIX_MAX = 20;
export const FINANCE_RECEIPT_DIGITS_MAX = 10;
export const FINANCE_DEFAULT_SETTINGS = {
  receiptPrefix: null,
  receiptMinDigits: 5,
  /** Empty: every expense waits for the principal (FIN-29). */
  expenseApprovalLimit: null,
} as const;

export const FinanceSettingsSchema = z.object({
  receiptPrefix: z.string().nullable(),
  receiptMinDigits: z.number().int().min(1).max(FINANCE_RECEIPT_DIGITS_MAX),
  expenseApprovalLimit: MoneySchema.nullable(),
  libraryFineFund: NamedRefSchema,
});

export const UpdateFinanceSettingsSchema = z
  .object({
    receiptPrefix: text(FINANCE_RECEIPT_PREFIX_MAX).nullable().optional(),
    receiptMinDigits: z
      .number()
      .int()
      .min(1)
      .max(FINANCE_RECEIPT_DIGITS_MAX)
      .optional(),
    expenseApprovalLimit: MoneySchema.nullable().optional(),
    libraryFineFundId: IdSchema.optional(),
  })
  .strict()
  .refine(
    (value) => Object.values(value).some((entry) => entry !== undefined),
    'Nothing to change.',
  );

// ───── Lists (FIN-02, FIN-03, FIN-11) ─────

export const FINANCE_LIST_KEYS = [
  'funds',
  'charge-types',
  'concession-types',
  'income-categories',
  'expense-categories',
] as const;
export const FinanceListKeySchema = z.enum(FINANCE_LIST_KEYS);
export type FinanceListKey = z.infer<typeof FinanceListKeySchema>;

export const FINANCE_LIST_STATES = ['ACTIVE', 'RETIRED'] as const;
export const FinanceListStateSchema = z.enum(FINANCE_LIST_STATES);

export const FINANCE_CHARGE_PERIODS = [
  'ONCE',
  'EACH_TERM',
  'EACH_YEAR',
] as const;
export const FinanceChargePeriodSchema = z.enum(FINANCE_CHARGE_PERIODS);

export const FINANCE_CONCESSION_KINDS = ['PERCENTAGE', 'FIXED_AMOUNT'] as const;
export const FinanceConcessionKindSchema = z.enum(FINANCE_CONCESSION_KINDS);

export const FINANCE_LIST_MAX_ENTRIES = 500;

const listEntry = {
  id: IdSchema,
  name: z.string(),
  state: FinanceListStateSchema,
};

export const FinanceFundSchema = z.object(listEntry);
export const FinanceChargeTypeSchema = z.object({
  ...listEntry,
  fundId: IdSchema,
  period: FinanceChargePeriodSchema,
  /** The Library fine type, which cannot be changed or retired. */
  system: z.boolean(),
});
export const FinanceConcessionTypeSchema = z.object({
  ...listEntry,
  kind: FinanceConcessionKindSchema,
  value: MoneySchema,
});
export const FinanceCategorySchema = z.object(listEntry);

export const FinanceListsSchema = z.object({
  funds: z.array(FinanceFundSchema),
  chargeTypes: z.array(FinanceChargeTypeSchema),
  concessionTypes: z.array(FinanceConcessionTypeSchema),
  incomeCategories: z.array(FinanceCategorySchema),
  expenseCategories: z.array(FinanceCategorySchema),
});

// A saved list is the whole list: an entry left out is removed, unless it has been used.
// `state` is how a used entry is retired.
const savedEntry = {
  id: IdSchema.optional(),
  name: NameSchema,
  state: FinanceListStateSchema.optional(),
};
const namedEntry = z.object(savedEntry).strict();
const chargeTypeEntry = z
  .object({
    ...savedEntry,
    fundId: IdSchema,
    period: FinanceChargePeriodSchema,
  })
  .strict();
const concessionTypeEntry = z
  .object({
    ...savedEntry,
    kind: FinanceConcessionKindSchema,
    value: PositiveMoneySchema,
  })
  .strict()
  .refine(
    (entry) => entry.kind !== 'PERCENTAGE' || Number(entry.value) <= 100,
    {
      message: 'A percentage is 100 or less.',
      path: ['value'],
    },
  );

const savedList = <T extends z.ZodTypeAny>(
  entry: T,
  key: (value: z.infer<T>) => string,
) =>
  z
    .object({ entries: z.array(entry).max(FINANCE_LIST_MAX_ENTRIES) })
    .strict()
    .refine(
      (value) => new Set(value.entries.map(key)).size === value.entries.length,
      {
        message: 'A name is used twice.',
        path: ['entries'],
      },
    );

const byName = (entry: { name: string }) => entry.name.toLowerCase();

/** The body the server applies for each `listKey`. */
export const FINANCE_LIST_SAVE_SCHEMAS = {
  funds: savedList(namedEntry, byName),
  'charge-types': savedList(
    chargeTypeEntry,
    (entry) => `${entry.fundId} ${entry.name.toLowerCase()}`,
  ),
  'concession-types': savedList(concessionTypeEntry, byName),
  'income-categories': savedList(namedEntry, byName),
  'expense-categories': savedList(namedEntry, byName),
} as const;

/** Any of the five bodies; `listKey` in the path decides which one is required. */
export const SaveFinanceListSchema = z.union([
  FINANCE_LIST_SAVE_SCHEMAS['charge-types'],
  FINANCE_LIST_SAVE_SCHEMAS['concession-types'],
  FINANCE_LIST_SAVE_SCHEMAS.funds,
]);

// ───── Fee schedule (FIN-04) ─────

export const FinanceFeeAmountSchema = z.object({
  id: IdSchema,
  chargeType: NamedRefSchema,
  year: NamedRefSchema,
  term: NamedRefSchema.nullable(),
  /** Null means every grade. */
  grade: NamedRefSchema.nullable(),
  /** Null means every stream. */
  stream: NamedRefSchema.nullable(),
  amount: MoneySchema,
});
export const FinanceFeeListSchema = paginated(FinanceFeeAmountSchema);

export const FinanceFeeQuerySchema = ListQuerySchema.extend({
  yearId: IdSchema.optional(),
  chargeTypeId: IdSchema.optional(),
});

export const FINANCE_FEE_MAX_AMOUNTS = 1000;

export const SaveFinanceFeesSchema = z
  .object({
    chargeTypeId: IdSchema,
    yearId: IdSchema,
    amounts: z
      .array(
        z
          .object({
            termId: IdSchema.optional(),
            gradeId: IdSchema.optional(),
            streamId: IdSchema.optional(),
            amount: PositiveMoneySchema,
          })
          .strict(),
      )
      .max(FINANCE_FEE_MAX_AMOUNTS),
  })
  .strict()
  .refine(
    (value) =>
      new Set(
        value.amounts.map(
          (a) => `${a.termId ?? ''} ${a.gradeId ?? ''} ${a.streamId ?? ''}`,
        ),
      ).size === value.amounts.length,
    {
      message: 'Two amounts are for the same term, grade and stream.',
      path: ['amounts'],
    },
  );

export const FinanceSavedFeesSchema = z.object({
  chargeTypeId: IdSchema,
  yearId: IdSchema,
  amounts: z.array(FinanceFeeAmountSchema),
});
