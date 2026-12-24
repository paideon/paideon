import type { ErrorCatalogue } from '../../shared/api-error.ts';

export const ADMINISTRATION_ERRORS = {
  ADMIN_CODE_NOT_ALLOWED: { status: 409, rule: 'ADM-03' },
  ADMIN_FIRST_ADMINISTRATORS: { status: 409, rule: 'ADM-04' },
  ADMIN_DATES_NOT_ALLOWED: { status: 409, rule: 'ADM-12' },
  ADMIN_SECTION_OVERLAP: { status: 409, rule: 'ADM-13' },
  ADMIN_NAME_IN_USE: { status: 409, rule: 'ADM-13' },
  ADMIN_ITEM_IN_USE: { status: 409, rule: 'ADM-16' },
  ADMIN_LINK_NOT_VALID: { status: 409, rule: 'ADM-19' },
  ADMIN_PASSWORD_NOT_ALLOWED: { status: 409, rule: 'ADM-20' },
  ADMIN_TWO_FACTOR_REQUIRED: { status: 409, rule: 'ADM-21' },
  ADMIN_SUSPENSION_FROM_LEAVING: { status: 409, rule: 'ADM-24' },
  ADMIN_OWN_ACCESS: { status: 409, rule: 'ADM-25' },
  ADMIN_LAST_ADMINISTRATOR: { status: 409, rule: 'ADM-25' },
  ADMIN_PRESET_PROVIDED: { status: 409, rule: 'ADM-26' },
  ADMIN_LAST_PLATFORM_ADMIN: { status: 409, rule: 'ADM-32' },
  ADMIN_DELETION_NOT_ALLOWED: { status: 409, rule: 'ADM-33' },
} as const satisfies ErrorCatalogue;
