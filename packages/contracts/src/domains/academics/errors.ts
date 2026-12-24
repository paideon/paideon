import type { ErrorCatalogue } from '../../shared/api-error.ts';

export const ACADEMICS_ERRORS = {
  // The documents name ACA-01 and ACA-02; one rule is sent.
  ACADEMICS_LIST_INVALID: { status: 409, rule: 'ACA-01' },
  ACADEMICS_CHOICE_INVALID: { status: 409, rule: 'ACA-02' },
  ACADEMICS_PLACES_FULL: { status: 409, rule: 'ACA-06' },
  ACADEMICS_CHOICE_PERIOD_STATE: { status: 409, rule: 'ACA-07' },
  ACADEMICS_PLACEMENT_INVALID: { status: 409, rule: 'ACA-10' },
  ACADEMICS_SYLLABUS_INVALID: { status: 409, rule: 'ACA-11' },
  ACADEMICS_TOPIC_IN_USE: { status: 409, rule: 'ACA-13' },
  ACADEMICS_PLAN_STATE: { status: 409, rule: 'ACA-14' },
  ACADEMICS_ASSIGNMENT_INVALID: { status: 409, rule: 'ACA-17' },
  ACADEMICS_ASSIGNMENT_HAS_RECORDS: { status: 409, rule: 'ACA-24' },
  ACADEMICS_HANDIN_NOT_ALLOWED: { status: 409, rule: 'ACA-20' },
  ACADEMICS_FILE_NOT_ALLOWED: { status: 409, rule: 'ACA-20' },
  ACADEMICS_WORK_GROUP_INVALID: { status: 409, rule: 'ACA-21' },
  ACADEMICS_MARK_INVALID: { status: 409, rule: 'ACA-22' },
  ACADEMICS_WORK_STATE: { status: 409, rule: 'ACA-22' },
  ACADEMICS_COMMENT_NOT_ALLOWED: { status: 409, rule: 'ACA-28' },
} as const satisfies ErrorCatalogue;
