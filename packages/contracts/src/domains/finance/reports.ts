// Statements, the outstanding list and the reports.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  IdSchema,
  MoneySchema,
  NamedRefSchema,
} from '../../shared/primitives.ts';
import {
  FinanceEntryStateSchema,
  FinancePaymentMethodSchema,
  FinanceStudentRefSchema,
} from './common.ts';
import {
  FinanceChargeStateSchema,
  FinanceConcessionStateSchema,
} from './charges.ts';
import { FinanceRefundStateSchema } from './money.ts';
import { FinanceConcessionKindSchema } from './setup.ts';

// ───── Statements (FIN-23, FIN-24) ─────

export const FinanceStatementQuerySchema = z.object({
  /** Left out: the current academic year. */
  yearId: IdSchema.optional(),
});

const statementCharge = z.object({
  id: IdSchema,
  chargeType: NamedRefSchema,
  term: NamedRefSchema.nullable(),
  dueDate: DateSchema,
  amount: MoneySchema,
  concessionAmount: MoneySchema,
  toPay: MoneySchema,
  paid: MoneySchema,
  unpaid: MoneySchema,
  state: FinanceChargeStateSchema,
  overdue: z.boolean(),
});

const statementPayment = z.object({
  id: IdSchema,
  date: DateSchema,
  amount: MoneySchema,
  method: FinancePaymentMethodSchema,
  receiptNumber: z.string(),
  payerName: z.string(),
  state: FinanceEntryStateSchema,
});

const statementRefund = z.object({
  id: IdSchema,
  amount: MoneySchema,
  state: FinanceRefundStateSchema,
  paidOn: DateSchema.nullable(),
});

const statement = {
  student: FinanceStudentRefSchema,
  year: NamedRefSchema,
  charges: z.array(statementCharge),
  payments: z.array(statementPayment),
  /** Money paid that is not on a charge. */
  credit: MoneySchema,
  /** What is still unpaid on the charges listed. Credit is not taken off (FIN-36). */
  balance: MoneySchema,
};

export const FinanceStatementSchema = z.object({
  ...statement,
  concessions: z.array(
    z.object({
      id: IdSchema,
      type: NamedRefSchema,
      kind: FinanceConcessionKindSchema,
      value: MoneySchema,
      state: FinanceConcessionStateSchema,
      reason: z.string(),
    }),
  ),
  refunds: z.array(statementRefund.extend({ reason: z.string() })),
});

/** A student's own statement: concessions are amounts, with no type and no reason. */
export const FinanceOwnStatementSchema = z.object({
  ...statement,
  concessions: z.array(z.object({ chargeId: IdSchema, amount: MoneySchema })),
  refunds: z.array(statementRefund),
});

// ───── Outstanding (FIN-23, FIN-25) ─────

export const FinanceOutstandingQuerySchema = ListQuerySchema.extend({
  fundId: IdSchema.optional(),
  chargeTypeId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
  classId: IdSchema.optional(),
  overdueDays: z.coerce.number().int().min(0).max(3650).optional(),
});

const outstandingTotals = z.object({
  outstanding: MoneySchema,
  overdue: MoneySchema,
});

export const FinanceOutstandingSchema = z.discriminatedUnion('view', [
  paginated(
    z.object({
      student: FinanceStudentRefSchema,
      outstanding: MoneySchema,
      overdue: MoneySchema,
    }),
  ).extend({ view: z.literal('students'), totals: outstandingTotals }),
  /** For `finance.totals.view` alone: no student (FIN-23). */
  z.object({ view: z.literal('totals'), totals: outstandingTotals }),
]);

// ───── Reports (FIN-36, FIN-38) ─────

export const FINANCE_REPORTS = [
  'collection',
  'outstanding',
  'concessions',
  'income-expense',
  'budget-actual',
  'cash-book',
] as const;
export const FinanceReportNameSchema = z.enum(FINANCE_REPORTS);

export const FINANCE_EXPORT_FORMATS = ['pdf', 'csv', 'xlsx'] as const;

/** The documents name no filters. A date range, a year and a fund are offered. */
export const FinanceReportQuerySchema = ListQuerySchema.extend({
  from: DateSchema.optional(),
  to: DateSchema.optional(),
  yearId: IdSchema.optional(),
  fundId: IdSchema.optional(),
  /** Asks for a file in place of the figures. Needs `finance.export` and `reports.export`. */
  format: z.enum(FINANCE_EXPORT_FORMATS).optional(),
});

const money = MoneySchema;

export const FinanceReportSchema = z.discriminatedUnion('report', [
  paginated(
    z.object({
      fund: NamedRefSchema,
      chargeType: NamedRefSchema,
      collected: money,
    }),
  ).extend({ report: z.literal('collection'), totalCollected: money }),
  paginated(
    z.object({
      student: FinanceStudentRefSchema,
      outstanding: money,
      overdue: money,
    }),
  ).extend({ report: z.literal('outstanding'), totals: outstandingTotals }),
  paginated(
    z.object({
      student: FinanceStudentRefSchema,
      type: NamedRefSchema,
      amount: money,
    }),
  ).extend({ report: z.literal('concessions'), totalAmount: money }),
  paginated(
    z.object({ fund: NamedRefSchema, income: money, expense: money }),
  ).extend({
    report: z.literal('income-expense'),
    totalIncome: money,
    totalExpense: money,
  }),
  paginated(
    z.object({
      fund: NamedRefSchema,
      category: NamedRefSchema,
      budget: money.nullable(),
      actual: money,
    }),
  ).extend({ report: z.literal('budget-actual') }),
  paginated(
    z.object({
      date: DateSchema,
      /** The receipt or expense number. A refund has none. */
      number: z.string().nullable(),
      description: z.string(),
      fund: NamedRefSchema.nullable(),
      moneyIn: money.nullable(),
      moneyOut: money.nullable(),
    }),
  ).extend({ report: z.literal('cash-book'), totalIn: money, totalOut: money }),
]);
