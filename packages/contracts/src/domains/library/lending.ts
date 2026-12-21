// Borrowers, loans, renewals, temporary limits and reservations.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  ReasonSchema,
  text,
} from '../../shared/primitives.ts';
import {
  LibraryActorSchema,
  LibraryBarcodeNumberSchema,
  LibraryBorrowerSchema,
  LibraryPastDateSchema,
  LibraryTitleRefSchema,
  libraryToday,
} from './common.ts';
import { LibraryBlockSchema, LibraryFineSchema } from './condition.ts';

export const LIBRARY_PERSON_TYPES = ['STUDENT', 'TEACHER', 'STAFF'] as const;
export const LibraryPersonTypeSchema = z.enum(LIBRARY_PERSON_TYPES);

export const LIBRARY_LOAN_STATUSES = [
  'OPEN',
  'RETURNED',
  'LOST',
  'UNDONE',
] as const;
export const LibraryLoanStatusSchema = z.enum(LIBRARY_LOAN_STATUSES);

export const LIBRARY_RESERVATION_STATUSES = [
  'WAITING',
  'READY',
  'COLLECTED',
  'CANCELLED',
  'EXPIRED',
] as const;
export const LibraryReservationStatusSchema = z.enum(
  LIBRARY_RESERVATION_STATUSES,
);

// ───── Borrowers ─────

export const LibraryBorrowerListSchema = paginated(LibraryBorrowerSchema);

/** The same fields the full record uses (LIB-09, LIB-10). */
export const CreateLibraryBorrowerSchema = z
  .object({
    fullName: text(200),
    personType: LibraryPersonTypeSchema,
    admissionNumber: text(40).optional(),
    employeeId: text(40).optional(),
    classId: IdSchema.optional(),
    jobTitle: text(120).optional(),
    libraryCardNumber: text(40).optional(),
  })
  .strict()
  .superRefine((value, context) => {
    const student = value.personType === 'STUDENT';
    const needed = student
      ? (['admissionNumber', 'classId'] as const)
      : (['employeeId', 'jobTitle'] as const);
    const refused = student
      ? (['employeeId', 'jobTitle'] as const)
      : (['admissionNumber', 'classId'] as const);
    for (const field of needed) {
      if (value[field] === undefined)
        context.addIssue({
          code: z.ZodIssueCode.custom,
          path: [field],
          message: 'This is required.',
        });
    }
    for (const field of refused) {
      if (value[field] !== undefined)
        context.addIssue({
          code: z.ZodIssueCode.custom,
          path: [field],
          message: 'Leave this out for this kind of person.',
        });
    }
  });

export const CreateLibraryCardsSchema = z
  .object({
    personIds: z.array(IdSchema).min(1).max(500).optional(),
    classId: IdSchema.optional(),
  })
  .strict()
  .refine(
    (value) =>
      (value.personIds === undefined) !== (value.classId === undefined),
    'Choose people or a class.',
  );

// ───── Loans ─────

export const LibraryLoanSchema = z.object({
  id: IdSchema,
  borrowerId: IdSchema,
  copyId: IdSchema,
  barcode: z.string(),
  title: LibraryTitleRefSchema,
  issuedAt: DateTimeSchema,
  issuedBy: LibraryActorSchema,
  dueDate: DateSchema,
  status: LibraryLoanStatusSchema,
  /** Open and past the due date. Not stored. */
  overdue: z.boolean(),
  returnedAt: DateTimeSchema.nullable(),
  renewalCount: z.number().int().nonnegative(),
  enteredLater: z.boolean(),
  overrideReason: z.string().nullable(),
  overriddenRules: z.array(z.string()),
});
export const LibraryLoanListSchema = paginated(LibraryLoanSchema);

/** A person's own loans do not name the staff who served them. */
export const LibraryOwnLoanSchema = LibraryLoanSchema.omit({
  issuedBy: true,
  overrideReason: true,
  overriddenRules: true,
});
export const LibraryOwnLoanListSchema = paginated(LibraryOwnLoanSchema);

export const LibraryTemporaryLimitSchema = z.object({
  id: IdSchema,
  borrowerId: IdSchema,
  limit: z.number().int().positive(),
  reason: z.string(),
  approvedBy: LibraryActorSchema,
  /** The last day it applies. */
  endDate: DateSchema,
  endedEarlyAt: DateTimeSchema.nullable(),
});

/** What the desk sees before issuing (LIB-38). Current loans only, not history. */
export const LibraryBorrowerDetailSchema = z.object({
  borrower: LibraryBorrowerSchema,
  currentLoans: z.array(LibraryLoanSchema),
  loanLimit: z.number().int().nonnegative(),
  temporaryLimit: LibraryTemporaryLimitSchema.nullable(),
  overdueLoanIds: z.array(IdSchema),
  blocks: z.array(LibraryBlockSchema),
  readyReservations: z.array(
    z.object({
      id: IdSchema,
      title: LibraryTitleRefSchema,
      barcode: z.string(),
      holdUntil: DateSchema,
    }),
  ),
});

export const IssueLibraryLoanSchema = z
  .object({
    borrowerId: IdSchema,
    barcode: LibraryBarcodeNumberSchema,
    /** Needs library.exception.grant. */
    dueDate: DateSchema.optional(),
    /** Needs library.exception.grant. Used only when the loan would exceed the limit. */
    extraLoanReason: ReasonSchema.optional(),
    /** Needs library.lend.backdate. */
    issuedOn: LibraryPastDateSchema.optional(),
    /** Needs library.lend.backdate, and only with issuedOn. */
    overrideReason: ReasonSchema.optional(),
  })
  .strict()
  .refine((value) => !value.overrideReason || Boolean(value.issuedOn), {
    message: 'A reason to override is only for a paper record.',
    path: ['overrideReason'],
  })
  .refine(
    (value) =>
      !value.dueDate || value.dueDate >= (value.issuedOn ?? libraryToday()),
    {
      message: 'The due date is before the day of issue.',
      path: ['dueDate'],
    },
  );

export const LibraryIssueResultSchema = z.object({
  loan: LibraryLoanSchema,
  loanCount: z.number().int().nonnegative(),
  loanLimit: z.number().int().nonnegative(),
});

export const ReturnLibraryLoanSchema = z
  .object({
    barcode: LibraryBarcodeNumberSchema,
    /** Needs library.copy.status. */
    damage: z
      .object({ note: text(1000).optional() })
      .strict()
      .optional(),
    /** Needs library.lend.backdate. */
    returnedOn: LibraryPastDateSchema.optional(),
  })
  .strict();

export const RenewLibraryLoanSchema = z
  .object({
    /** Needs library.lend.backdate. */
    renewedOn: LibraryPastDateSchema.optional(),
    /** Needs library.lend.backdate, and only with renewedOn. */
    overrideReason: ReasonSchema.optional(),
  })
  .strict()
  .refine((value) => !value.overrideReason || Boolean(value.renewedOn), {
    message: 'A reason to override is only for a paper record.',
    path: ['overrideReason'],
  });

export const LibraryRenewResultSchema = z.object({
  loan: LibraryLoanSchema,
  renewalsLeft: z.number().int().nonnegative(),
});

export const CreateLibraryTemporaryLimitSchema = z
  .object({
    limit: z.number().int().min(1).max(1000),
    reason: ReasonSchema,
    endDate: DateSchema.refine(
      (value) => value >= libraryToday(),
      'The end date has passed.',
    ),
  })
  .strict();

// ───── Reservations ─────

export const LibraryReservationSchema = z.object({
  id: IdSchema,
  title: LibraryTitleRefSchema,
  borrowerId: IdSchema,
  borrowerName: z.string(),
  placedAt: DateTimeSchema,
  status: LibraryReservationStatusSchema,
  /** Set while Ready. */
  heldBarcode: z.string().nullable(),
  holdUntil: DateSchema.nullable(),
  /** Place among those still waiting for the title; null unless Waiting. */
  queuePosition: z.number().int().min(1).nullable(),
});
export const LibraryReservationListSchema = paginated(LibraryReservationSchema);

export const LibraryReservationQuerySchema = ListQuerySchema.extend({
  status: LibraryReservationStatusSchema.optional(),
  borrowerId: IdSchema.optional(),
});

export const CreateLibraryReservationSchema = z
  .object({
    titleId: IdSchema,
    /** Left out to reserve for yourself. */
    borrowerId: IdSchema.optional(),
  })
  .strict();

export const LibraryReturnResultSchema = z.object({
  loan: LibraryLoanSchema,
  borrower: LibraryBorrowerSchema,
  /** School days after the due date, the unit fines use. 0 when on time. */
  daysLate: z.number().int().nonnegative(),
  fine: LibraryFineSchema.nullable(),
  readyReservation: LibraryReservationSchema.nullable(),
});
