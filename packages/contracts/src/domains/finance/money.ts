// Money in: payments, other income and refunds.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  LongTextSchema,
  MoneySchema,
  NamedRefSchema,
  NameSchema,
  PositiveMoneySchema,
  ReasonSchema,
  text,
} from '../../shared/primitives.ts';
import {
  FinanceActorSchema,
  FinanceBankSlipSchema,
  FinanceEntryStateSchema,
  FinancePastDateSchema,
  FinancePaymentMethodSchema,
  FinanceReceiptSchema,
  FinanceStudentRefSchema,
} from './common.ts';

const cancellation = {
  cancelReason: z.string().nullable(),
  cancelledBy: FinanceActorSchema.nullable(),
  cancelledAt: DateTimeSchema.nullable(),
};

// ───── Payments (FIN-15 to FIN-19) ─────

export const FinancePaymentSchema = z.object({
  id: IdSchema,
  student: FinanceStudentRefSchema,
  amount: MoneySchema,
  date: DateSchema,
  method: FinancePaymentMethodSchema,
  bankSlip: z.string().nullable(),
  payerName: z.string(),
  receipt: FinanceReceiptSchema,
  state: FinanceEntryStateSchema,
  recordedBy: FinanceActorSchema,
  createdAt: DateTimeSchema,
  ...cancellation,
});
export const FinancePaymentListSchema = paginated(FinancePaymentSchema);

export const FinancePaidChargeSchema = z.object({
  chargeId: IdSchema,
  chargeType: NamedRefSchema,
  dueDate: DateSchema,
  amount: MoneySchema,
});

export const FinancePaymentDetailSchema = FinancePaymentSchema.extend({
  /** The charges this payment pays now. */
  charges: z.array(FinancePaidChargeSchema),
});

export const FinancePaymentResultSchema = z.object({
  payment: FinancePaymentSchema,
  receiptNumber: z.string(),
  charges: z.array(FinancePaidChargeSchema),
  /** The student's credit after this payment (FIN-17). */
  creditLeft: MoneySchema,
});

export const FinancePaymentQuerySchema = ListQuerySchema.extend({
  studentId: IdSchema.optional(),
  from: DateSchema.optional(),
  to: DateSchema.optional(),
  method: FinancePaymentMethodSchema.optional(),
  state: FinanceEntryStateSchema.optional(),
});

export const FINANCE_PAYMENT_MAX_CHARGES = 200;

export const RecordFinancePaymentSchema = z
  .object({
    studentId: IdSchema,
    amount: PositiveMoneySchema,
    date: FinancePastDateSchema,
    method: FinancePaymentMethodSchema,
    bankSlip: FinanceBankSlipSchema.optional(),
    payerName: NameSchema,
    /** Left out: the oldest due date first (FIN-16). */
    chargeIds: z
      .array(IdSchema)
      .min(1)
      .max(FINANCE_PAYMENT_MAX_CHARGES)
      .optional(),
  })
  .strict()
  .refine(
    (value) =>
      (value.method === 'BANK_DEPOSIT') === (value.bankSlip !== undefined),
    {
      message: 'A bank slip number is given for a bank deposit, and only then.',
      path: ['bankSlip'],
    },
  )
  .refine(
    (value) =>
      new Set(value.chargeIds ?? []).size === (value.chargeIds ?? []).length,
    {
      message: 'A charge is chosen twice.',
      path: ['chargeIds'],
    },
  );

// ───── Other income (FIN-20) ─────

export const FinanceIncomeSchema = z.object({
  id: IdSchema,
  fund: NamedRefSchema,
  category: NamedRefSchema,
  date: DateSchema,
  amount: MoneySchema,
  payerName: z.string(),
  method: FinancePaymentMethodSchema,
  description: z.string().nullable(),
  receipt: FinanceReceiptSchema,
  state: FinanceEntryStateSchema,
  recordedBy: FinanceActorSchema,
  createdAt: DateTimeSchema,
  ...cancellation,
});
export const FinanceIncomeListSchema = paginated(FinanceIncomeSchema);

export const FinanceIncomeQuerySchema = ListQuerySchema.extend({
  fundId: IdSchema.optional(),
  categoryId: IdSchema.optional(),
  from: DateSchema.optional(),
  to: DateSchema.optional(),
  state: FinanceEntryStateSchema.optional(),
});

export const RecordFinanceIncomeSchema = z
  .object({
    fundId: IdSchema,
    categoryId: IdSchema,
    date: FinancePastDateSchema,
    amount: PositiveMoneySchema,
    payerName: NameSchema,
    method: FinancePaymentMethodSchema,
    description: LongTextSchema.optional(),
  })
  .strict();

// ───── Refunds (FIN-21) ─────

export const FINANCE_REFUND_STATES = [
  'PROPOSED',
  'APPROVED',
  'PAID',
  'DECLINED',
  'CANCELLED',
] as const;
export const FinanceRefundStateSchema = z.enum(FINANCE_REFUND_STATES);
export const FINANCE_REFUND_METHODS = ['CASH', 'BANK_TRANSFER'] as const;
export const FinanceRefundMethodSchema = z.enum(FINANCE_REFUND_METHODS);

export const FinanceRefundSchema = z.object({
  id: IdSchema,
  student: FinanceStudentRefSchema,
  /** Null for a refund of credit. */
  paymentId: IdSchema.nullable(),
  amount: MoneySchema,
  reason: z.string(),
  state: FinanceRefundStateSchema,
  proposedBy: FinanceActorSchema,
  createdAt: DateTimeSchema,
  decidedBy: FinanceActorSchema.nullable(),
  decidedAt: DateTimeSchema.nullable(),
  declineReason: z.string().nullable(),
  paidOn: DateSchema.nullable(),
  paidBy: FinanceRefundMethodSchema.nullable(),
  reference: z.string().nullable(),
});
export const FinanceRefundListSchema = paginated(FinanceRefundSchema);

export const FinanceRefundQuerySchema = ListQuerySchema.extend({
  state: FinanceRefundStateSchema.optional(),
});

export const CreateFinanceRefundSchema = z
  .object({
    studentId: IdSchema,
    paymentId: IdSchema.optional(),
    amount: PositiveMoneySchema,
    reason: ReasonSchema,
  })
  .strict();

export const PayFinanceRefundSchema = z
  .object({
    paidOn: FinancePastDateSchema,
    paidBy: FinanceRefundMethodSchema,
    reference: text(100).optional(),
  })
  .strict();
