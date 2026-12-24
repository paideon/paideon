import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const capability = (
  description: string,
  sensitive: boolean,
): CapabilityInfo => ({ description, sensitive });

export const TIMETABLE_CAPABILITIES = {
  'timetable.own.view': capability(
    'Seeing your own timetable as a student',
    false,
  ),
  'timetable.view': capability(
    'Seeing published timetables, free teachers and rooms, and the relief sheet',
    false,
  ),
  'timetable.edit': capability(
    'Building drafts and special day timetables, and preparing classes, subject periods and teacher availability',
    false,
  ),
  'timetable.review': capability(
    "Accepting or returning a section's draft",
    false,
  ),
  'timetable.publish': capability(
    'Publishing timetables and choosing what extra school days follow',
    false,
  ),
  'timetable.changes.manage': capability('Making one-day changes', false),
  'timetable.relief.manage': capability(
    'Arranging cover and seeing relief records',
    false,
  ),
  'timetable.export': capability('Exporting timetable data', true),
  'timetable.settings.manage': capability(
    'Managing period patterns and timetable settings',
    true,
  ),
} as const satisfies Record<string, CapabilityInfo>;

// timetable.export is in no preset; a school grants it to named people.
export const TIMETABLE_PRESETS: readonly PresetGrant[] = [
  {
    preset: 'STUDENT',
    scope: 'OWN_RECORD',
    capabilities: ['timetable.own.view'],
  },
  { preset: 'EVERY_STAFF', scope: 'SCHOOL', capabilities: ['timetable.view'] },
  {
    preset: 'SECTION_HEAD',
    scope: 'SECTION',
    capabilities: [
      'timetable.review',
      'timetable.changes.manage',
      'timetable.relief.manage',
    ],
  },
  // "As granted": listed for the whole school.
  {
    preset: 'OFFICE_STAFF',
    scope: 'SCHOOL',
    capabilities: ['timetable.relief.manage'],
  },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: [
      'timetable.edit',
      'timetable.publish',
      'timetable.changes.manage',
      'timetable.relief.manage',
      'timetable.settings.manage',
    ],
  },
];
