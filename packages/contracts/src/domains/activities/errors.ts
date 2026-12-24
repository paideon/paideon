import type { ErrorCatalogue } from '../../shared/api-error.ts';

// The database constraint behind each refusal is listed in build/handover/notes-3.md.
export const ACTIVITIES_ERRORS = {
  ACTIVITIES_HOUSE_INVALID: { status: 409, rule: 'ACT-01' },
  ACTIVITIES_HOUSE_IN_USE: { status: 409, rule: 'ACT-01' },
  ACTIVITIES_PLACEMENT_INVALID: { status: 409, rule: 'ACT-02' },
  ACTIVITIES_POINTS_INVALID: { status: 409, rule: 'ACT-03' },
  ACTIVITIES_CLUB_INVALID: { status: 409, rule: 'ACT-06' },
  ACTIVITIES_CLUB_CLOSED: { status: 409, rule: 'ACT-06' },
  ACTIVITIES_MEMBERSHIP_NOT_ALLOWED: { status: 409, rule: 'ACT-07' },
  ACTIVITIES_REQUEST_STATE: { status: 409, rule: 'ACT-07' },
  ACTIVITIES_SESSION_INVALID: { status: 409, rule: 'ACT-08' },
  ACTIVITIES_POSITION_INVALID: { status: 409, rule: 'ACT-09' },
  ACTIVITIES_EVENT_INVALID: { status: 409, rule: 'ACT-11' },
  ACTIVITIES_EVENT_STATE: { status: 409, rule: 'ACT-12' },
  ACTIVITIES_REGISTRATION_NOT_ALLOWED: { status: 409, rule: 'ACT-13' },
  ACTIVITIES_CONSENT_MISSING: { status: 409, rule: 'ACT-14' },
  ACTIVITIES_RESULT_INVALID: { status: 409, rule: 'ACT-15' },
  ACTIVITIES_ACHIEVEMENT_INVALID: { status: 409, rule: 'ACT-18' },
  ACTIVITIES_SETTING_INVALID: { status: 409, rule: 'ACT-24' },
} as const satisfies ErrorCatalogue;
