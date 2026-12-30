// Charges and concessions.

import { z } from 'zod';
import {
  ListQuerySchema,
  paginated,
  queryBoolean,
} from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  MoneySchema,
  NamedRefSchema,
  PositiveMoneySchema,
  ReasonSchema,
  text,
} from '../../shared/primitives.ts';
import { FinanceActorSchema, FinanceStudentRefSchema } from './common.ts';
import {
  FinanceChargePeriodSchema,
  FinanceConcessionKindSchema,
} from './setup.ts';

export const FINANCE_CHARGE_SOURCES = [
  'ISSUED',
  'INDIVIDUAL',
  'LIBRARY_FINE',
] as const;
export const FinanceChargeSourceSchema = z.enum(FINANCE_CHARGE_SOURCES);
export const FINANCE_CHARGE_STATES = ['OPEN', 'CANCELLED'] as const;
export const FinanceChargeStateSchema = z.enum(FINANCE_CHARGE_STATES);

export const FINANCE_CHARGE_NOTE_MAX = 500;

// ───── Charges (FIN-05 to FIN-10) ─────

export const FinanceChargeSchema = z.object({
  id: IdSchema,
  student: FinanceStudentRefSchema,
  chargeType: NamedRefSchema,
  fund: NamedRefSchema,
  /** Null only for a library fine at a school with no academic year. */
  year: NamedRefSchema.nullable(),
  term: NamedRefSchema.nullable(),
  period: FinanceChargePeriodSchema,
  amount: MoneySchema,
  dueDate: DateSchema,
  source: FinanceChargeSourceSchema,
  note: z.string().nullable(),
  libraryFineId: IdSchema.nullable(),
  state: FinanceChargeStateSchema,
  /** Null for a library fine. */
  issuedBy: FinanceActorSchema.nullable(),
  createdAt: DateTimeSchema,
  cancelReason: z.string().nullable(),
  cancelledBy: FinanceActorSchema.nullable(),
  cancelledAt: DateTimeSchema.nullable(),
  /** The part of a library fine that the Library cancelled after some of it was paid. */
  waivedAmount: MoneySchema.nullable(),
  concessions: z.array(
    z.object({
      concessionId: IdSchema,
      type: NamedRefSchema,
      amount: MoneySchema,
    }),
  ),
  /** The amount, less concessions and any waived part (FIN-13). */
  toPay: MoneySchema,
  paidAmount: MoneySchema,
  unpaidAmount: MoneySchema,
  overdue: z.boolean(),
});
export const FinanceChargeListSchema = paginated(FinanceChargeSchema);

export const FinanceChargeQuerySchema = ListQuerySchema.extend({
  studentId: IdSchema.optional(),
  classId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
  chargeTypeId: IdSchema.optional(),
  fundId: IdSchema.optional(),
  yearId: IdSchema.optional(),
  termId: IdSchema.optional(),
  state: FinanceChargeStateSchema.optional(),
  overdue: queryBoolean.optional(),
});

export const FINANCE_ISSUE_MAX_IDS = 5000;
const idList = z.array(IdSchema).min(1).max(FINANCE_ISSUE_MAX_IDS);
const STUDENT_CHOICES = [
  'all',
  'gradeIds',
  'streamIds',
  'classIds',
  'studentIds',
] as const;

/** The same body previews and issues. Exactly one way of choosing the students is given (FIN-06). */
export const IssueFinanceChargesSchema = z
  .object({
    chargeTypeId: IdSchema,
    yearId: IdSchema,
    termId: IdSchema.optional(),
    dueDate: DateSchema,
    all: z.literal(true).optional(),
    gradeIds: idList.optional(),
    streamIds: idList.optional(),
    classIds: idList.optional(),
    studentIds: idList.optional(),
  })
  .strict()
  .refine(
    (value) =>
      STUDENT_CHOICES.filter((key) => value[key] !== undefined).length === 1,
    {
      message: 'Choose the students in exactly one way.',
      path: ['all'],
    },
  );

export const FINANCE_LEFT_OUT_REASONS = ['NO_AMOUNT', 'NOT_ACTIVE'] as const;
const leftOut = z.array(
  z.object({
    student: FinanceStudentRefSchema,
    reason: z.enum(FINANCE_LEFT_OUT_REASONS),
  }),
);
/** Charges that would repeat one the student already has (FIN-07). */
const repeats = z.array(
  z.object({ student: FinanceStudentRefSchema, chargeId: IdSchema }),
);

export const FinanceChargePreviewSchema = z.object({
  students: z.array(
    z.object({ student: FinanceStudentRefSchema, amount: MoneySchema }),
  ),
  leftOut,
  repeats,
  totalAmount: MoneySchema,
});

export const FinanceChargeIssueResultSchema = z.object({
  issuedCount: z.number().int().nonnegative(),
  totalAmount: MoneySchema,
  leftOut,
  repeats,
});

/** A typed amount for one student (FIN-08). The server records it in the current year and term. */
export const CreateFinanceIndividualChargeSchema = z
  .object({
    studentId: IdSchema,
    chargeTypeId: IdSchema,
    amount: PositiveMoneySchema,
    dueDate: DateSchema,
    note: text(FINANCE_CHARGE_NOTE_MAX),
  })
  .strict();

// ───── Concessions (FIN-11 to FIN-14) ─────

export const FINANCE_CONCESSION_STATES = [
  'PROPOSED',
  'APPROVED',
  'DECLINED',
  'ENDED',
] as const;
export const FinanceConcessionStateSchema = z.enum(FINANCE_CONCESSION_STATES);

export const FinanceConcessionSchema = z.object({
  id: IdSchema,
  student: FinanceStudentRefSchema,
  type: NamedRefSchema,
  kind: FinanceConcessionKindSchema,
  value: MoneySchema,
  /** Empty means all charge types. */
  chargeTypes: z.array(NamedRefSchema),
  startsInTerm: NamedRefSchema.nullable(),
  startsInYear: NamedRefSchema.nullable(),
  endsOn: DateSchema.nullable(),
  reason: z.string(),
  appliesToOpen: z.boolean(),
  state: FinanceConcessionStateSchema,
  proposedBy: FinanceActorSchema,
  createdAt: DateTimeSchema,
  decidedBy: FinanceActorSchema.nullable(),
  decidedAt: DateTimeSchema.nullable(),
  declineReason: z.string().nullable(),
  endedBy: FinanceActorSchema.nullable(),
  endedAt: DateTimeSchema.nullable(),
  endReason: z.string().nullable(),
});
export const FinanceConcessionListSchema = paginated(FinanceConcessionSchema);

export const FinanceConcessionQuerySchema = ListQuerySchema.extend({
  studentId: IdSchema.optional(),
  state: FinanceConcessionStateSchema.optional(),
});

export const CreateFinanceConcessionSchema = z
  .object({
    studentId: IdSchema,
    typeId: IdSchema,
    chargeTypeIds: z.array(IdSchema).max(100).optional(),
    startsInTermId: IdSchema.optional(),
    startsInYearId: IdSchema.optional(),
    endsOn: DateSchema.optional(),
    reason: ReasonSchema,
    appliesToOpen: z.boolean(),
  })
  .strict()
  .refine(
    (value) =>
      (value.startsInTermId === undefined) !==
      (value.startsInYearId === undefined),
    {
      message: 'Give the term or the year it starts, not both.',
      path: ['startsInTermId'],
    },
  )
  .refine(
    (value) =>
      new Set(value.chargeTypeIds ?? []).size ===
      (value.chargeTypeIds ?? []).length,
    {
      message: 'A charge type is chosen twice.',
      path: ['chargeTypeIds'],
    },
  );

export const EndFinanceConcessionSchema = z
  .object({ endsOn: DateSchema, reason: ReasonSchema })
  .strict();
