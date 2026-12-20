import type { ErrorCatalogue } from '../../shared/api-error.ts';

// A link that is off or replaced is answered with the general NOT_FOUND.
export const CALENDAR_ERRORS = {
  CALENDAR_DAY_CONFLICT: { status: 409, rule: 'CAL-05' },
  CALENDAR_REGISTERS_NOT_CONFIRMED: { status: 409, rule: 'CAL-07' },
  CALENDAR_AUDIENCE_NOT_ALLOWED: { status: 409, rule: 'CAL-13' },
  CALENDAR_ENTRY_STATE: { status: 409, rule: 'CAL-15' },
  CALENDAR_ENTRY_INVALID: { status: 409, rule: 'CAL-17' },
  CALENDAR_CATEGORY_NOT_ALLOWED: { status: 409, rule: 'CAL-02' },
} as const satisfies ErrorCatalogue;
