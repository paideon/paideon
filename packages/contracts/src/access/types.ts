// Access is by capability and scope, never by position or kind of person
// (ADM-26, ADM-27). Each module defines its own capabilities and what each
// provided preset gets.

export const SCOPE_KINDS = [
  'OWN_RECORD',
  'CLASS',
  'GRADE',
  'STREAM',
  'SECTION',
  'SUBJECT',
  'HOUSE',
  'CLUB',
  'EVENT',
  'DEPARTMENT',
  'SCHOOL',
] as const;
export type ScopeKind = (typeof SCOPE_KINDS)[number];

/** PLATFORM is only for platform admins; it is never stored as a school grant. */
export type PresetScopeKind = ScopeKind | 'PLATFORM';

export const PRESET_KEYS = [
  // Automatic: applied to everyone of that kind, never stored as grants.
  'EVERY_ACCOUNT',
  'EVERY_STAFF', // every Active teacher and staff member
  'EVERY_TEACHER', // every Active teacher
  'STUDENT', // every Active student
  // Given by hand or by an assignment.
  'SCHOOL_ADMINISTRATOR',
  'PRINCIPAL',
  'VICE_PRINCIPAL',
  'SECTION_HEAD',
  'CLASS_TEACHER',
  'RELIEF_CLASS_TEACHER',
  'SUBJECT_TEACHER',
  'SUBJECT_COORDINATOR',
  'DEPARTMENT_HEAD',
  'HOUSE_TEACHER_IN_CHARGE',
  'CLUB_TEACHER_IN_CHARGE',
  'EVENT_TEACHER_IN_CHARGE',
  'OFFICE_STAFF',
  'LIBRARIAN',
  'LIBRARY_HELPER',
  'LIBRARY_CATALOGUER',
  'ACCOUNTANT',
  'DATA_ENTRY',
  'PLATFORM_ADMIN',
] as const;
export type PresetKey = (typeof PRESET_KEYS)[number];

export interface CapabilityInfo {
  readonly description: string;
  /** Holding a sensitive capability requires two-factor sign-in (ADM-21). */
  readonly sensitive: boolean;
}

export interface PresetGrant {
  readonly preset: PresetKey;
  readonly scope: PresetScopeKind;
  readonly capabilities: readonly string[];
}
