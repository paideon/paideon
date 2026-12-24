import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const capability = (
  description: string,
  sensitive: boolean,
): CapabilityInfo => ({ description, sensitive });

export const STAFF_CAPABILITIES = {
  'staff.own.view': capability(
    'Seeing your own record, digital ID, documents, assignments, workload, attendance and leave',
    false,
  ),
  'staff.leave.apply': capability(
    'Applying for your own leave and cancelling it before it starts',
    false,
  ),
  'staff.directory.view': capability('Seeing the staff directory', false),
  'staff.teachers.view': capability(
    'Seeing the names and photos of your own teachers',
    false,
  ),
  'staff.contact.view': capability('Seeing phone numbers', false),
  'staff.profile.view': capability('Seeing full profiles and history', false),
  'staff.entry': capability(
    'Creating and editing Draft records, sending them for approval and proposing changes',
    true,
  ),
  'staff.import': capability('Importing from a spreadsheet', true),
  'staff.edit': capability('Changing approved records at once', true),
  'staff.approve': capability(
    'Approving and rejecting records and proposed changes',
    true,
  ),
  'staff.discard': capability(
    'Discarding records that were never approved',
    true,
  ),
  'staff.type.change': capability("Changing a person's type", true),
  'staff.documents.view': capability(
    'Seeing documents and qualification files',
    true,
  ),
  'staff.documents.manage': capability(
    'Uploading and removing documents',
    true,
  ),
  'staff.documents.delete': capability(
    'Permanently deleting documents uploaded wrongly',
    true,
  ),
  'staff.id.print': capability(
    'Seeing and printing digital ID cards of others',
    false,
  ),
  'staff.leaving.record': capability('Recording that a person has left', true),
  'staff.leaving.undo': capability(
    'Undoing a leaving recorded by mistake',
    true,
  ),
  'staff.return': capability(
    'Taking back a returning person and cancelling a return',
    true,
  ),
  'staff.assignments.manage': capability(
    'Assigning and ending class teachers and subject teachers',
    true,
  ),
  'staff.sections.assign': capability(
    'Assigning and ending section heads',
    true,
  ),
  'staff.workload.view': capability('Seeing the workload of others', false),
  'staff.attendance.mark': capability('Marking staff attendance', true),
  'staff.attendance.view': capability('Seeing the attendance of others', false),
  'staff.leave.enter': capability(
    'Entering and cancelling leave for others, and seeing their requests and balances',
    true,
  ),
  'staff.leave.approve': capability(
    'Deciding and changing the leave of others',
    true,
  ),
  'staff.away.view': capability('Seeing who is away', false),
  'staff.performance.view': capability(
    'Seeing performance notes of others',
    true,
  ),
  'staff.performance.write': capability(
    'Writing and correcting performance notes of others',
    true,
  ),
  'staff.export': capability('Exporting teacher and staff data', true),
  'staff.settings.manage': capability(
    'Changing staff settings and lists',
    true,
  ),
} as const satisfies Record<string, CapabilityInfo>;

const OFFICE_STAFF_STAFF_CAPABILITIES = [
  'staff.profile.view',
  'staff.entry',
  'staff.import',
  'staff.edit',
  'staff.approve',
  'staff.discard',
  'staff.documents.view',
  'staff.documents.manage',
  'staff.leaving.record',
  'staff.return',
  'staff.assignments.manage',
  'staff.workload.view',
  'staff.attendance.mark',
  'staff.attendance.view',
  'staff.leave.enter',
  'staff.away.view',
  'staff.id.print',
] as const;

const SECTION_LEAD_STAFF_CAPABILITIES = [
  'staff.contact.view',
  'staff.away.view',
  'staff.workload.view',
] as const;

// staff.export is in no preset. A school grants it to named people.
// "As granted" presets are listed for the whole school; an administrator can
// give the same grants in a narrower scope.
export const STAFF_PRESETS: readonly PresetGrant[] = [
  // Automatic for every Active teacher and staff member with an account.
  {
    preset: 'EVERY_STAFF',
    scope: 'OWN_RECORD',
    capabilities: [
      'staff.own.view',
      'staff.leave.apply',
      'staff.directory.view',
    ],
  },
  // Automatic for every Active student with an account. "Own teachers" is worked
  // out from the student's own record (STA-32).
  {
    preset: 'STUDENT',
    scope: 'OWN_RECORD',
    capabilities: ['staff.teachers.view'],
  },
  {
    preset: 'SECTION_HEAD',
    scope: 'SECTION',
    capabilities: SECTION_LEAD_STAFF_CAPABILITIES,
  },
  {
    preset: 'VICE_PRINCIPAL',
    scope: 'SECTION',
    capabilities: SECTION_LEAD_STAFF_CAPABILITIES,
  },
  {
    preset: 'PRINCIPAL',
    scope: 'SCHOOL',
    capabilities: [
      'staff.profile.view',
      'staff.away.view',
      'staff.workload.view',
      'staff.attendance.view',
      'staff.leave.approve',
      'staff.performance.view',
      'staff.performance.write',
    ],
  },
  {
    preset: 'DATA_ENTRY',
    scope: 'SCHOOL',
    capabilities: ['staff.entry', 'staff.import'],
  },
  {
    preset: 'OFFICE_STAFF',
    scope: 'SCHOOL',
    capabilities: OFFICE_STAFF_STAFF_CAPABILITIES,
  },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: [
      ...OFFICE_STAFF_STAFF_CAPABILITIES,
      'staff.type.change',
      'staff.documents.delete',
      'staff.leaving.undo',
      'staff.sections.assign',
      'staff.settings.manage',
    ],
  },
];
