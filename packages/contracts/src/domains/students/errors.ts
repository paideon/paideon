import type { ErrorCatalogue } from '../../shared/api-error.ts';

export const STUDENTS_ERRORS = {
  STUDENT_ADMISSION_NUMBER_USED: { status: 409, rule: 'STU-07' },
  STUDENT_DETAILS_MISSING: { status: 409, rule: 'STU-01' },
  STUDENT_REQUIRED_DETAIL_REMOVED: { status: 409, rule: 'STU-01' },
  STUDENT_GUARDIANS_INVALID: { status: 409, rule: 'STU-06' },
  STUDENT_OWN_APPROVAL: { status: 409, rule: 'STU-13' },
  STUDENT_WRONG_STATE: { status: 409, rule: 'STU-11' },
  STUDENT_CANNOT_DISCARD: { status: 409, rule: 'STU-21' },
  STUDENT_CHANGE_OUT_OF_DATE: { status: 409, rule: 'STU-16' },
  STUDENT_FILE_NOT_ALLOWED: { status: 409, rule: 'STU-23' },
  STUDENT_PROMOTION_INCOMPLETE: { status: 409, rule: 'STU-28' },
  STUDENT_PROMOTION_RECORD_WAITING: { status: 409, rule: 'STU-48' },
  STUDENT_PROMOTION_UNDO_CLOSED: { status: 409, rule: 'STU-29' },
  STUDENT_NOT_ACTIVE: { status: 409, rule: 'STU-42' },
  STUDENT_DOCUMENT_TYPE_EXISTS: { status: 409, rule: 'STU-24' },
} as const satisfies ErrorCatalogue;
