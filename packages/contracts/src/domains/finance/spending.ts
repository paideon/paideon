// Money out and control: expenses, budgets and closing the month.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  FileRefSchema,
  IdSchema,
  MEGABYTE,
  MoneySchema,
  NamedRefSchema,
  NameSchema,
  PositiveMoneySchema,
  text,
} from '../../shared/primitives.ts';
import { FinanceActorSchema, FinancePastDateSchema } from './common.ts';

// ───── Expenses (FIN-28 to FIN-30) ─────

export const FINANCE_EXPENSE_STATES = [
  'WAITING',
  'RECORDED',
  'DECLINED',
  'CANCELLED',
] as const;
export const FinanceExpenseStateSchema = z.enum(FINANCE_EXPENSE_STATES);

/** The documents name no size. The limit of other uploaded documents is used. */
export const FINANCE_BILL_MAX_BYTES = 10 * MEGABYTE;
export const FINANCE_BILL_MIME_TYPES = [
  'application/pdf',
  'image/jpeg',
  'image/png',
] as const;

export const FinanceExpenseSchema = z.object({
  id: IdSchema,
  /** Made by the server; a purchase in Assets can quote it (FIN-28). */
  number: z.string(),
  fund: NamedRefSchema,
  category: NamedRefSchema,
  payee: z.string(),
  date: DateSchema,
  amount: MoneySchema,
  description: z.string().nullable(),
  reference: z.string().nullable(),
  bill: FileRefSchema.nullable(),
  state: FinanceExpenseStateSchema,
  recordedBy: FinanceActorSchema,
  createdAt: DateTimeSchema,
  decidedBy: FinanceActorSchema.nullable(),
  decidedAt: DateTimeSchema.nullable(),
  cancelReason: z.string().nullable(),
  cancelledBy: FinanceActorSchema.nullable(),
  cancelledAt: DateTimeSchema.nullable(),
});
export const FinanceExpenseListSchema = paginated(FinanceExpenseSchema);

export const FinanceExpenseQuerySchema = ListQuerySchema.extend({
  fundId: IdSchema.optional(),
  categoryId: IdSchema.optional(),
  from: DateSchema.optional(),
  to: DateSchema.optional(),
  state: FinanceExpenseStateSchema.optional(),
});

/** Sent as fields beside the bill. */
export const RecordFinanceExpenseSchema = z
  .object({
    fundId: IdSchema,
    categoryId: IdSchema,
    payee: NameSchema,
    date: FinancePastDateSchema,
    amount: PositiveMoneySchema,
    description: text(1000).optional(),
    reference: text(100).optional(),
  })
  .strict();

export const FinanceExpenseResultSchema = z.object({
  expense: FinanceExpenseSchema,
  /** Set when the expense takes its category beyond the budget. It is still recorded (FIN-31). */
  budgetWarning: z
    .object({ budget: MoneySchema, spent: MoneySchema })
    .nullable(),
});

// ───── Budgets (FIN-31) ─────

export const FinanceBudgetSchema = z.object({
  fund: NamedRefSchema,
  year: NamedRefSchema,
  category: NamedRefSchema,
  amount: MoneySchema,
  spent: MoneySchema,
});
export const FinanceBudgetListSchema = paginated(FinanceBudgetSchema);

export const FinanceBudgetQuerySchema = ListQuerySchema.extend({
  fundId: IdSchema.optional(),
  yearId: IdSchema.optional(),
});

export const SaveFinanceBudgetsSchema = z
  .object({
    fundId: IdSchema,
    yearId: IdSchema,
    budgets: z
      .array(z.object({ categoryId: IdSchema, amount: MoneySchema }).strict())
      .max(500),
  })
  .strict()
  .refine(
    (value) =>
      new Set(value.budgets.map((b) => b.categoryId)).size ===
      value.budgets.length,
    {
      message: 'A category is given twice.',
      path: ['budgets'],
    },
  );

export const FinanceSavedBudgetsSchema = z.object({
  fundId: IdSchema,
  yearId: IdSchema,
  budgets: z.array(FinanceBudgetSchema),
});

// ───── Closing a month (FIN-32 to FIN-34) ─────

export const FinanceMonthSchema = z
  .string()
  .regex(/^\d{4}-(0[1-9]|1[0-2])$/, 'Use a month like 2026-01.');

export const FINANCE_MONTH_STATES = ['CLOSED', 'REOPENED'] as const;
export const FinanceMonthStateSchema = z.enum(FINANCE_MONTH_STATES);

export const FinanceMonthClosingSchema = z.object({
  month: FinanceMonthSchema,
  /** Null for a month that has never been closed. */
  state: FinanceMonthStateSchema.nullable(),
  closedBy: FinanceActorSchema.nullable(),
  closedAt: DateTimeSchema.nullable(),
  reopenedBy: FinanceActorSchema.nullable(),
  reopenedAt: DateTimeSchema.nullable(),
  reopenReason: z.string().nullable(),
});
export const FinanceMonthListSchema = paginated(FinanceMonthClosingSchema);
export const FinanceMonthQuerySchema = ListQuerySchema;
