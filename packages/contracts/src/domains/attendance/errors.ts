import type { ErrorCatalogue } from '../../shared/api-error.ts';

export const ATTENDANCE_ERRORS = {
  ATTENDANCE_NOT_SCHOOL_DAY: { status: 409, rule: 'ATT-02' },
  ATTENDANCE_NOT_ON_REGISTER: { status: 409, rule: 'ATT-05' },
  ATTENDANCE_EXCUSE_INVALID: { status: 409, rule: 'ATT-11' },
  ATTENDANCE_LEFT_EARLY_INVALID: { status: 409, rule: 'ATT-15' },
  ATTENDANCE_SETTINGS_MISSING: { status: 409, rule: 'ATT-20' },
  ATTENDANCE_SETTINGS_INVALID: { status: 409, rule: 'ATT-20' },
  ATTENDANCE_CLOSED: { status: 409, rule: 'ATT-22' },
  // The documents name ATT-07, ATT-08 and ATT-22; one rule is sent.
  ATTENDANCE_REASON_REQUIRED: { status: 409, rule: 'ATT-07' },
  ATTENDANCE_YEAR_ENDED: { status: 409, rule: 'ATT-08' },
  ATTENDANCE_DRAFT_CONFLICT: { status: 409, rule: 'ATT-25' },
  ATTENDANCE_REQUEST_NOT_ALLOWED: { status: 409, rule: 'ATT-23' },
  ATTENDANCE_EXCUSE_DATES_INVALID: { status: 409, rule: 'ATT-16' },
  ATTENDANCE_RELIEF_INVALID: { status: 409, rule: 'ATT-18' },
} as const satisfies ErrorCatalogue;
