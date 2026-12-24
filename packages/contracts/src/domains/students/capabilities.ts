import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const capability = (
  description: string,
  sensitive: boolean,
): CapabilityInfo => ({ description, sensitive });

export const STUDENTS_CAPABILITIES = {
  'students.own.view': capability(
    'Seeing your own profile and digital ID',
    false,
  ),
  'students.basic.view': capability(
    "Seeing a student's name, photo and class",
    false,
  ),
  'students.profile.view': capability(
    'Seeing full profiles and class history',
    false,
  ),
  'students.entry': capability(
    'Creating and editing Draft records, sending them for approval and proposing changes to approved records',
    true,
  ),
  'students.import': capability('Importing students from a spreadsheet', true),
  'students.edit': capability('Changing approved records at once', true),
  'students.approve': capability(
    'Approving and rejecting records and proposed changes',
    true,
  ),
  'students.discard': capability(
    'Discarding records that were never approved',
    true,
  ),
  'students.documents.view': capability('Seeing student documents', true),
  'students.documents.manage': capability(
    'Uploading and removing student documents',
    true,
  ),
  'students.documents.delete': capability(
    'Permanently deleting documents uploaded wrongly',
    true,
  ),
  'students.class.move': capability('Moving a student to another class', true),
  'students.promote.prepare': capability('Preparing a promotion', true),
  'students.promote.approve': capability(
    'Approving and undoing a promotion',
    true,
  ),
  'students.leave.record': capability(
    'Recording that a student has left',
    true,
  ),
  'students.leave.undo': capability(
    'Undoing a leaving recorded by mistake',
    true,
  ),
  'students.return': capability(
    'Taking back a returning student and cancelling a return',
    true,
  ),
  'students.alumni.view': capability(
    'Searching and seeing alumni records',
    false,
  ),
  'students.alumni.correct': capability('Correcting alumni records', true),
  'students.id.print': capability(
    'Seeing and printing digital ID cards',
    false,
  ),
  'students.export': capability('Exporting student data', true),
  'students.settings.manage': capability(
    'Changing student school settings and document types',
    true,
  ),
} as const satisfies Record<string, CapabilityInfo>;

const OFFICE_STAFF_STUDENT_CAPABILITIES = [
  'students.basic.view',
  'students.profile.view',
  'students.entry',
  'students.import',
  'students.edit',
  'students.approve',
  'students.discard',
  'students.documents.view',
  'students.documents.manage',
  'students.class.move',
  'students.promote.prepare',
  'students.leave.record',
  'students.return',
  'students.alumni.view',
  'students.id.print',
] as const;

// students.export is in no preset. A school grants it to named people.
// "As granted" presets are listed for the whole school; an administrator can
// give the same grants in a narrower scope.
export const STUDENTS_PRESETS: readonly PresetGrant[] = [
  {
    preset: 'STUDENT',
    scope: 'OWN_RECORD',
    capabilities: ['students.own.view'],
  },
  {
    preset: 'SUBJECT_TEACHER',
    scope: 'CLASS',
    capabilities: ['students.basic.view'],
  },
  {
    preset: 'CLASS_TEACHER',
    scope: 'CLASS',
    capabilities: ['students.basic.view', 'students.profile.view'],
  },
  // The grades or streams of the section.
  {
    preset: 'SECTION_HEAD',
    scope: 'SECTION',
    capabilities: [
      'students.basic.view',
      'students.profile.view',
      'students.approve',
    ],
  },
  {
    preset: 'VICE_PRINCIPAL',
    scope: 'SECTION',
    capabilities: ['students.basic.view', 'students.profile.view'],
  },
  {
    preset: 'PRINCIPAL',
    scope: 'SCHOOL',
    capabilities: [
      'students.basic.view',
      'students.profile.view',
      'students.alumni.view',
    ],
  },
  {
    preset: 'DATA_ENTRY',
    scope: 'SCHOOL',
    capabilities: [
      'students.basic.view',
      'students.profile.view',
      'students.entry',
      'students.import',
    ],
  },
  {
    preset: 'OFFICE_STAFF',
    scope: 'SCHOOL',
    capabilities: OFFICE_STAFF_STUDENT_CAPABILITIES,
  },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: [
      ...OFFICE_STAFF_STUDENT_CAPABILITIES,
      'students.documents.delete',
      'students.leave.undo',
      'students.promote.approve',
      'students.alumni.correct',
      'students.settings.manage',
    ],
  },
];
