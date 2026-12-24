import type { ErrorCatalogue } from '../../shared/api-error.ts';

export const STAFF_ERRORS = {
  STAFF_EMPLOYEE_ID_USED: { status: 409, rule: 'STA-08' },
  STAFF_DETAILS_MISSING: { status: 409, rule: 'STA-03' },
  STAFF_REQUIRED_DETAIL_REMOVED: { status: 409, rule: 'STA-03' },
  STAFF_EMAIL_REQUIRED: { status: 409, rule: 'STA-05' },
  STAFF_OWN_RECORD: { status: 409, rule: 'STA-26' },
  STAFF_OWN_APPROVAL: { status: 409, rule: 'STA-15' },
  STAFF_WRONG_STATE: { status: 409, rule: 'STA-12' },
  STAFF_CANNOT_DISCARD: { status: 409, rule: 'STA-22' },
  STAFF_CHANGE_OUT_OF_DATE: { status: 409, rule: 'STA-18' },
  STAFF_FILE_NOT_ALLOWED: { status: 409, rule: 'STA-23' },
  STAFF_NOT_A_TEACHER: { status: 409, rule: 'STA-42' },
  STAFF_NOT_ACTIVE: { status: 409, rule: 'STA-12' },
  STAFF_ASSIGNMENT_CONFLICT: { status: 409, rule: 'STA-40' },
  STAFF_LEAVE_OVERLAP: { status: 409, rule: 'STA-57' },
  STAFF_LEAVE_NO_SCHOOL_DAY: { status: 409, rule: 'STA-55' },
  STAFF_LEAVE_REASON_REQUIRED: { status: 409, rule: 'STA-53' },
  STAFF_LEAVE_STARTED: { status: 409, rule: 'STA-56' },
  STAFF_NAME_IN_USE: { status: 409, rule: 'STA-10' },
} as const satisfies ErrorCatalogue;
