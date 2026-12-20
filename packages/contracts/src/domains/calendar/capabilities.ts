import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const capability = (
  description: string,
  sensitive: boolean,
): CapabilityInfo => ({ description, sensitive });

export const CALENDAR_CAPABILITIES = {
  'calendar.view': capability(
    'Seeing the entries and school days meant for you, and using your own calendar link',
    false,
  ),
  'calendar.view.all': capability(
    'Seeing all published entries in scope',
    false,
  ),
  'calendar.draft': capability(
    'Creating drafts and sending them for approval',
    false,
  ),
  'calendar.publish': capability(
    'Publishing, approving, changing and cancelling entries',
    false,
  ),
  'calendar.days.manage': capability(
    'Managing school days and accepting national holidays',
    true,
  ),
  'calendar.settings.manage': capability('Managing categories', true),
} as const satisfies Record<string, CapabilityInfo>;

export const CALENDAR_PRESETS: readonly PresetGrant[] = [
  {
    preset: 'EVERY_ACCOUNT',
    scope: 'OWN_RECORD',
    capabilities: ['calendar.view'],
  },
  {
    preset: 'CLASS_TEACHER',
    scope: 'CLASS',
    capabilities: ['calendar.publish'],
  },
  {
    preset: 'SECTION_HEAD',
    scope: 'SECTION',
    capabilities: ['calendar.view.all', 'calendar.publish'],
  },
  {
    preset: 'VICE_PRINCIPAL',
    scope: 'SECTION',
    capabilities: ['calendar.view.all'],
  },
  { preset: 'PRINCIPAL', scope: 'SCHOOL', capabilities: ['calendar.view.all'] },
  // "As granted": listed for the whole school.
  { preset: 'OFFICE_STAFF', scope: 'SCHOOL', capabilities: ['calendar.draft'] },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: [
      'calendar.view.all',
      'calendar.draft',
      'calendar.publish',
      'calendar.days.manage',
      'calendar.settings.manage',
    ],
  },
];
