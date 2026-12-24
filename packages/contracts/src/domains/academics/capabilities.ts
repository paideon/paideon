import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const capability = (
  description: string,
  sensitive: boolean,
): CapabilityInfo => ({ description, sensitive });

export const ACADEMICS_CAPABILITIES = {
  'academics.own.use': capability(
    'Seeing your own assignments, materials, progress and subject lists, handing in work and submitting choices',
    false,
  ),
  'academics.lists.manage': capability(
    'Managing subject lists, choice groups, blocked pairs and places',
    true,
  ),
  'academics.choices.view': capability(
    'Seeing the subject choices of students',
    false,
  ),
  'academics.choices.record': capability(
    'Recording and deciding subject choices, and opening choice periods',
    false,
  ),
  'academics.groups.manage': capability('Placing students in groups', false),
  'academics.syllabus.view': capability('Seeing syllabuses', false),
  'academics.syllabus.manage': capability('Maintaining syllabuses', false),
  'academics.coverage.update': capability('Recording syllabus coverage', false),
  'academics.coverage.view': capability('Seeing syllabus coverage', false),
  'academics.plans.write': capability(
    'Writing, sharing and sending lesson plans',
    false,
  ),
  'academics.plans.review': capability(
    'Reviewing lesson plans and seeing missing ones',
    false,
  ),
  'academics.assignments.manage': capability(
    'Setting, marking and returning assignments, and the work of students',
    false,
  ),
  'academics.assignments.view': capability(
    'Seeing assignments and the status of students without changing them',
    false,
  ),
  'academics.materials.manage': capability('Sharing learning materials', false),
  'academics.materials.view': capability('Seeing learning materials', false),
  'academics.progress.view': capability(
    'Seeing the progress of students and printing progress reports',
    false,
  ),
  'academics.comments.write': capability('Writing academic comments', false),
  'academics.comments.view': capability('Seeing academic comments', false),
  'academics.settings.manage': capability('Changing academic settings', true),
} as const satisfies Record<string, CapabilityInfo>;

const ACADEMICS_LEADERS = [
  'academics.choices.view',
  'academics.assignments.view',
  'academics.materials.view',
  'academics.progress.view',
  'academics.comments.view',
  'academics.coverage.view',
  'academics.syllabus.view',
] as const;

const ACADEMICS_OFFICE = [
  'academics.choices.view',
  'academics.choices.record',
  'academics.groups.manage',
] as const;

export const ACADEMICS_PRESETS: readonly PresetGrant[] = [
  {
    preset: 'STUDENT',
    scope: 'OWN_RECORD',
    capabilities: ['academics.own.use'],
  },
  {
    preset: 'CLASS_TEACHER',
    scope: 'CLASS',
    capabilities: [
      ...ACADEMICS_LEADERS,
      'academics.choices.record',
      'academics.comments.write',
    ],
  },
  // "Their class, limited to the subject". A teacher of a group has them for the group's classes.
  {
    preset: 'SUBJECT_TEACHER',
    scope: 'CLASS',
    capabilities: [
      'academics.syllabus.view',
      'academics.coverage.update',
      'academics.coverage.view',
      'academics.plans.write',
      'academics.assignments.manage',
      'academics.materials.manage',
      'academics.progress.view',
      'academics.comments.write',
    ],
  },
  // "Their subject, in the grades chosen".
  {
    preset: 'SUBJECT_COORDINATOR',
    scope: 'SUBJECT',
    capabilities: [
      'academics.syllabus.view',
      'academics.syllabus.manage',
      'academics.coverage.view',
      'academics.plans.review',
      'academics.assignments.view',
      'academics.materials.view',
    ],
  },
  {
    preset: 'SECTION_HEAD',
    scope: 'SECTION',
    capabilities: [
      ...ACADEMICS_LEADERS,
      'academics.choices.record',
      'academics.groups.manage',
      'academics.plans.review',
    ],
  },
  {
    preset: 'VICE_PRINCIPAL',
    scope: 'SECTION',
    capabilities: ACADEMICS_LEADERS,
  },
  { preset: 'PRINCIPAL', scope: 'SCHOOL', capabilities: ACADEMICS_LEADERS },
  // "As granted": listed for the whole school.
  { preset: 'OFFICE_STAFF', scope: 'SCHOOL', capabilities: ACADEMICS_OFFICE },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: [
      ...ACADEMICS_OFFICE,
      'academics.lists.manage',
      'academics.settings.manage',
      'academics.syllabus.view',
      'academics.syllabus.manage',
    ],
  },
];
