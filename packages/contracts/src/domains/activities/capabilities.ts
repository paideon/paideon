import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const capability = (
  description: string,
  sensitive: boolean,
): CapabilityInfo => ({ description, sensitive });

export const ACTIVITIES_CAPABILITIES = {
  'activities.own.use': capability(
    'Seeing your own activities and the house ranking, asking to join clubs, leaving them, and registering for events',
    false,
  ),
  'activities.view': capability(
    'Seeing the activities of people inside your scope',
    false,
  ),
  'activities.houses.place': capability('Placing students in houses', false),
  'activities.points.give': capability(
    'Giving and reversing house points',
    false,
  ),
  'activities.clubs.manage': capability(
    'Managing a club: details, requests, members, sessions and attendance',
    false,
  ),
  'activities.positions.assign': capability(
    'Assigning positions in a house or club, or in the school',
    false,
  ),
  'activities.events.propose': capability(
    'Proposing events, and changing and sending your own drafts',
    false,
  ),
  'activities.events.plan': capability(
    'Managing an event: changes, registration, consent, items, results, report and cancelling',
    false,
  ),
  'activities.events.approve': capability(
    'Approving or returning events, and cancelling them',
    false,
  ),
  'activities.achievements.record': capability(
    'Recording and correcting achievements and awards',
    false,
  ),
  'activities.certificates.print': capability('Printing certificates', false),
  'activities.settings.manage': capability(
    'Setting up houses, clubs, positions, lists, points tables, the certificate template and the settings',
    true,
  ),
} as const satisfies Record<string, CapabilityInfo>;

export const ACTIVITIES_PRESETS: readonly PresetGrant[] = [
  {
    preset: 'EVERY_ACCOUNT',
    scope: 'OWN_RECORD',
    capabilities: ['activities.own.use'],
  },
  {
    preset: 'EVERY_TEACHER',
    scope: 'SCHOOL',
    capabilities: ['activities.events.propose'],
  },
  {
    preset: 'HOUSE_TEACHER_IN_CHARGE',
    scope: 'HOUSE',
    capabilities: [
      'activities.view',
      'activities.houses.place',
      'activities.points.give',
      'activities.positions.assign',
    ],
  },
  {
    preset: 'CLUB_TEACHER_IN_CHARGE',
    scope: 'CLUB',
    capabilities: [
      'activities.view',
      'activities.clubs.manage',
      'activities.positions.assign',
      'activities.achievements.record',
    ],
  },
  {
    preset: 'EVENT_TEACHER_IN_CHARGE',
    scope: 'EVENT',
    capabilities: [
      'activities.view',
      'activities.events.plan',
      'activities.achievements.record',
      'activities.certificates.print',
    ],
  },
  {
    preset: 'CLASS_TEACHER',
    scope: 'CLASS',
    capabilities: ['activities.view'],
  },
  {
    preset: 'SECTION_HEAD',
    scope: 'SECTION',
    capabilities: ['activities.view'],
  },
  {
    preset: 'VICE_PRINCIPAL',
    scope: 'SCHOOL',
    capabilities: ['activities.view', 'activities.events.approve'],
  },
  {
    preset: 'PRINCIPAL',
    scope: 'SCHOOL',
    capabilities: ['activities.view', 'activities.events.approve'],
  },
  // "As granted": listed for the whole school.
  {
    preset: 'OFFICE_STAFF',
    scope: 'SCHOOL',
    capabilities: ['activities.view'],
  },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: [
      'activities.view',
      'activities.houses.place',
      'activities.points.give',
      'activities.clubs.manage',
      'activities.positions.assign',
      'activities.events.propose',
      'activities.events.plan',
      'activities.events.approve',
      'activities.achievements.record',
      'activities.certificates.print',
      'activities.settings.manage',
    ],
  },
];
