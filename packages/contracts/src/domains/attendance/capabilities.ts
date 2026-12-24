import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const capability = (
  description: string,
  sensitive: boolean,
): CapabilityInfo => ({ description, sensitive });

export const ATTENDANCE_CAPABILITIES = {
  'attendance.own.view': capability('Seeing your own attendance', false),
  'attendance.take': capability(
    'Taking registers and requesting corrections',
    false,
  ),
  'attendance.view': capability(
    'Seeing registers, history of students, flags and reports',
    false,
  ),
  'attendance.summary.view': capability(
    "Seeing percentages and today's status",
    false,
  ),
  'attendance.correct': capability(
    'Entering and changing registers after the closing time, and seeing change history',
    true,
  ),
  'attendance.requests.decide': capability(
    'Approving and rejecting correction requests',
    true,
  ),
  'attendance.excuse': capability(
    'Recording and cancelling planned excuses',
    true,
  ),
  'attendance.relief.assign': capability(
    'Assigning relief class teachers',
    true,
  ),
  'attendance.export': capability('Exporting attendance data', true),
  'attendance.year.correct': capability(
    'Changing registers of ended academic years',
    true,
  ),
  'attendance.settings.manage': capability(
    'Changing attendance settings',
    true,
  ),
} as const satisfies Record<string, CapabilityInfo>;

const ATTENDANCE_OFFICE = [
  'attendance.take',
  'attendance.view',
  'attendance.correct',
  'attendance.requests.decide',
  'attendance.excuse',
  'attendance.relief.assign',
] as const;

// attendance.export is in no preset.
export const ATTENDANCE_PRESETS: readonly PresetGrant[] = [
  {
    preset: 'STUDENT',
    scope: 'OWN_RECORD',
    capabilities: ['attendance.own.view'],
  },
  {
    preset: 'CLASS_TEACHER',
    scope: 'CLASS',
    capabilities: ['attendance.take', 'attendance.view'],
  },
  // For the assigned dates only (ATT-18).
  {
    preset: 'RELIEF_CLASS_TEACHER',
    scope: 'CLASS',
    capabilities: ['attendance.take', 'attendance.view'],
  },
  {
    preset: 'SUBJECT_TEACHER',
    scope: 'CLASS',
    capabilities: ['attendance.summary.view'],
  },
  { preset: 'SECTION_HEAD', scope: 'SECTION', capabilities: ATTENDANCE_OFFICE },
  {
    preset: 'VICE_PRINCIPAL',
    scope: 'SECTION',
    capabilities: ['attendance.view'],
  },
  { preset: 'PRINCIPAL', scope: 'SCHOOL', capabilities: ['attendance.view'] },
  // "As granted": listed for the whole school.
  { preset: 'OFFICE_STAFF', scope: 'SCHOOL', capabilities: ATTENDANCE_OFFICE },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: [
      ...ATTENDANCE_OFFICE,
      'attendance.year.correct',
      'attendance.settings.manage',
    ],
  },
];
