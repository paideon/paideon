import type { ErrorCatalogue } from '../../shared/api-error.ts';

export const LIBRARY_ERRORS = {
  // Where the documents name two rules, the first is sent.
  LIBRARY_LOAN_LIMIT: { status: 409, rule: 'LIB-12' },
  LIBRARY_BORROWER_BLOCKED: { status: 409, rule: 'LIB-46' },
  LIBRARY_BORROWER_LEFT: { status: 409, rule: 'LIB-81' },
  LIBRARY_OVERDUE_BORROWING: { status: 409, rule: 'LIB-53' },
  LIBRARY_COPY_NOT_AVAILABLE: { status: 409, rule: 'LIB-27' },
  LIBRARY_COPY_NOT_FOR_BORROWING: { status: 409, rule: 'LIB-31' },
  LIBRARY_NO_OPEN_LOAN: { status: 409, rule: 'LIB-43' },
  LIBRARY_UNDO_NOT_ALLOWED: { status: 409, rule: 'LIB-40' },
  LIBRARY_RENEWAL_LIMIT: { status: 409, rule: 'LIB-14' },
  LIBRARY_TITLE_RESERVED: { status: 409, rule: 'LIB-16' },
  LIBRARY_LOAN_OVERDUE: { status: 409, rule: 'LIB-45' },
  LIBRARY_DUPLICATE_PERSON: { status: 409, rule: 'LIB-33' },
  LIBRARY_BARCODE_UNKNOWN: { status: 409, rule: 'LIB-23' },
  LIBRARY_BARCODE_IN_USE: { status: 409, rule: 'LIB-02' },
  LIBRARY_COPY_ON_LOAN: { status: 409, rule: 'LIB-28' },
  LIBRARY_STATUS_CHANGE_NOT_ALLOWED: { status: 409, rule: 'LIB-26' },
  LIBRARY_PAYMENT_TOO_LARGE: { status: 409, rule: 'LIB-60' },
  LIBRARY_STOCKTAKE_FINISHED: { status: 409, rule: 'LIB-62' },
  LIBRARY_NAME_IN_USE: { status: 409, rule: 'LIB-30' },
  LIBRARY_TEMPORARY_LIMIT_EXISTS: { status: 409, rule: 'LIB-51' },
  LIBRARY_OWN_LOAN: { status: 409, rule: 'LIB-71' },
  LIBRARY_COPY_HAS_OPEN_LOAN: { status: 409, rule: 'LIB-77' },
  LIBRARY_TITLE_AVAILABLE: { status: 409, rule: 'LIB-72' },
  LIBRARY_TITLE_NOT_RESERVABLE: { status: 409, rule: 'LIB-72' },
  LIBRARY_ALREADY_ON_LOAN: { status: 409, rule: 'LIB-73' },
  LIBRARY_ALREADY_RESERVED: { status: 409, rule: 'LIB-73' },
  LIBRARY_RESERVATION_LIMIT: { status: 409, rule: 'LIB-74' },
} as const satisfies ErrorCatalogue;

/**
 * A paper record may be saved in spite of these, with a reason and
 * library.lend.backdate (LIB-77). The rule ID is what the loan or renewal keeps
 * in overriddenRules. A second open loan is never saved.
 */
export const LIBRARY_OVERRIDABLE_ERRORS = [
  'LIBRARY_LOAN_LIMIT',
  'LIBRARY_BORROWER_BLOCKED',
  'LIBRARY_OVERDUE_BORROWING',
  'LIBRARY_COPY_NOT_AVAILABLE',
  'LIBRARY_COPY_NOT_FOR_BORROWING',
  'LIBRARY_RENEWAL_LIMIT',
  'LIBRARY_TITLE_RESERVED',
  'LIBRARY_LOAN_OVERDUE',
] as const satisfies readonly (keyof typeof LIBRARY_ERRORS)[];
