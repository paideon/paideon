import type { ErrorCatalogue } from '../../shared/api-error.ts';

export const TIMETABLE_ERRORS = {
  TIMETABLE_PATTERN_INVALID: { status: 409, rule: 'TIM-02' },
  TIMETABLE_TIMES_DO_NOT_MATCH: { status: 409, rule: 'TIM-03' },
  TIMETABLE_ENTRY_INVALID: { status: 409, rule: 'TIM-04' },
  TIMETABLE_TEACHER_NOT_ALLOWED: { status: 409, rule: 'TIM-06' },
  TIMETABLE_CLASH: { status: 409, rule: 'TIM-10' },
  TIMETABLE_EMPTY_PERIODS: { status: 409, rule: 'TIM-12' },
  TIMETABLE_VERSION_EXISTS: { status: 409, rule: 'TIM-13' },
  TIMETABLE_VERSION_STATE: { status: 409, rule: 'TIM-15' },
  TIMETABLE_DRAFT_CHANGED: { status: 409, rule: 'TIM-13' },
  TIMETABLE_PUBLISH_TOGETHER: { status: 409, rule: 'TIM-14' },
  TIMETABLE_NOT_REVIEWED: { status: 409, rule: 'TIM-15' },
  TIMETABLE_START_DATE_INVALID: { status: 409, rule: 'TIM-16' },
  TIMETABLE_REMOVALS_NOT_CONFIRMED: { status: 409, rule: 'TIM-17' },
  TIMETABLE_EXTRA_DAY_INVALID: { status: 409, rule: 'TIM-22' },
  TIMETABLE_DATE_PASSED: { status: 409, rule: 'TIM-25' },
  TIMETABLE_NO_LESSONS_THAT_DATE: { status: 409, rule: 'TIM-21' },
  TIMETABLE_COVER_INVALID: { status: 409, rule: 'TIM-28' },
} as const satisfies ErrorCatalogue;
