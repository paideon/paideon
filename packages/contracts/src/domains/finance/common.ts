// Shapes used by more than one part of Finance. Money is sent as text, as in every module (FIN-01).

import { z } from 'zod';
import {
  DateSchema,
  IdSchema,
  ReasonSchema,
  text,
} from '../../shared/primitives.ts';

export const financeToday = () =>
  new Intl.DateTimeFormat('en-CA', { timeZone: 'Asia/Colombo' }).format(
    new Date(),
  );

/** The date money moved. It cannot be in the future (FIN-15). */
export const FinancePastDateSchema = DateSchema.refine(
  (value) => value <= financeToday(),
  'The date is in the future.',
);

export const FINANCE_PAYMENT_METHODS = ['CASH', 'BANK_DEPOSIT'] as const;
export const FinancePaymentMethodSchema = z.enum(FINANCE_PAYMENT_METHODS);

export const FINANCE_ENTRY_STATES = ['VALID', 'CANCELLED'] as const;
export const FinanceEntryStateSchema = z.enum(FINANCE_ENTRY_STATES);

export const FinanceActorSchema = z.object({
  accountId: IdSchema,
  name: z.string(),
});

/** Basic details of a student, never the full profile. */
export const FinanceStudentRefSchema = z.object({
  studentId: IdSchema,
  paideonId: z.string(),
  name: z.string(),
  admissionNumber: z.string().nullable(),
  className: z.string().nullable(),
});

export const FinanceReceiptSchema = z.object({
  id: IdSchema,
  number: z.number().int().positive(),
  /** The number as printed, with the school's format (FIN-18). */
  text: z.string(),
  state: FinanceEntryStateSchema,
});

export const FINANCE_BANK_SLIP_MAX = 100;
export const FinanceBankSlipSchema = text(FINANCE_BANK_SLIP_MAX);

/** The body of every request that only gives a reason. */
export const FinanceReasonBodySchema = z
  .object({ reason: ReasonSchema })
  .strict();
