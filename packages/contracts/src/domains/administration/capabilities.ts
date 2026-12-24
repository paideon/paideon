import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const platform = (description: string): CapabilityInfo => ({
  description,
  sensitive: true,
});
const admin = (description: string, sensitive: boolean): CapabilityInfo => ({
  description,
  sensitive,
});

export const ADMINISTRATION_CAPABILITIES = {
  'platform.school.create': platform(
    'Creating schools and their first administrators',
  ),
  'platform.school.view': platform(
    'Listing schools and seeing their details and status',
  ),
  'platform.school.suspend': platform(
    'Suspending a school and lifting the suspension',
  ),
  'platform.school.export': platform("Exporting all of a school's data"),
  'platform.school.access': platform(
    'Viewing and changing anything the product allows in every school',
  ),
  'platform.school.delete': platform(
    "Scheduling, cancelling and carrying out the deletion of a school's data",
  ),
  'platform.admins.manage': platform('Managing platform admin accounts'),
  'platform.activity.view': platform('Seeing the platform activity log'),
  'platform.holidays.manage': platform(
    'Keeping and publishing national holiday lists',
  ),
  'platform.notices.manage': platform(
    'Posting and withdrawing platform notices',
  ),
  'platform.dashboard.view': platform('Seeing the platform dashboard'),
  'platform.storage.manage': platform('Setting the storage limit of a school'),
  'admin.account.own': admin("Using and protecting one's own account", false),
  'admin.structure.view': admin(
    "Seeing the school's profile, years and structure",
    false,
  ),
  'admin.profile.manage': admin('Changing the school profile', true),
  'admin.years.manage': admin('Managing academic years and terms', true),
  'admin.structure.manage': admin(
    'Managing grades, streams, sections and classes',
    true,
  ),
  'admin.subjects.manage': admin('Managing subjects and rooms', true),
  'admin.accounts.view': admin('Seeing accounts and their state', true),
  'admin.accounts.manage': admin(
    'Resetting, suspending and restoring accounts',
    true,
  ),
  'admin.access.view': admin('Reviewing access', true),
  'admin.access.manage': admin(
    'Giving and removing grants and managing presets',
    true,
  ),
  'admin.activity.view': admin('Seeing the activity log', true),
} as const satisfies Record<string, CapabilityInfo>;

export const ADMINISTRATION_PRESETS: readonly PresetGrant[] = [
  {
    preset: 'EVERY_ACCOUNT',
    scope: 'OWN_RECORD',
    capabilities: ['admin.account.own'],
  },
  {
    preset: 'EVERY_ACCOUNT',
    scope: 'SCHOOL',
    capabilities: ['admin.structure.view'],
  },
  {
    preset: 'PRINCIPAL',
    scope: 'SCHOOL',
    capabilities: ['admin.activity.view'],
  },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: Object.keys(ADMINISTRATION_CAPABILITIES).filter((name) =>
      name.startsWith('admin.'),
    ),
  },
  {
    preset: 'PLATFORM_ADMIN',
    scope: 'PLATFORM',
    capabilities: Object.keys(ADMINISTRATION_CAPABILITIES).filter((name) =>
      name.startsWith('platform.'),
    ),
  },
];

/** Presets that require two-factor sign-in even without a sensitive capability (ADM-21). */
export const PRESETS_REQUIRING_TWO_FACTOR = [
  'SCHOOL_ADMINISTRATOR',
  'PRINCIPAL',
  'VICE_PRINCIPAL',
  'SECTION_HEAD',
  'LIBRARIAN',
  'PLATFORM_ADMIN',
] as const;
