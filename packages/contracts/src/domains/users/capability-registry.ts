import {
  CAPABILITY_VALUES,
  type CapabilityEnumData,
  type CapabilityGrantData,
} from './capability.ts';

export type CapabilityInfo = {
  label: string;
  description: string;
  group: 'People' | 'School' | 'Data entry' | 'Stats' | 'Library' | 'System';
  sensitive: boolean;
};

const labels: Record<string, string> = {
  'students.basic.view': 'See basic student profiles',
  'students.profile.view': 'See full student profiles',
  'students.own.view': 'See my student profile',
  'students.entry': 'Enter student records',
  'students.import': 'Import students',
  'students.edit': 'Edit approved student records',
  'students.approve': 'Approve student records',
  'students.discard': 'Discard student records',
  'students.documents.view': 'View student documents',
  'students.documents.manage': 'Manage student documents',
  'students.documents.delete': 'Delete student documents',
  'students.class.move': 'Move students between classes',
  'students.promote.prepare': 'Prepare promotions',
  'students.promote.approve': 'Approve promotions',
  'students.leave.record': 'Record leaving',
  'students.leave.undo': 'Undo leaving',
  'students.return': 'Return former students',
  'students.alumni.view': 'View alumni',
  'students.alumni.correct': 'Correct alumni',
  'students.id.print': 'Print student IDs',
  'students.export': 'Export student data',
  'students.settings.manage': 'Manage student settings',
  'library.catalog.search': 'Search the library catalog',
  'library.own.use': 'Use my library record',
  'library.catalog.edit': 'Edit the library catalog',
  'library.catalog.review': 'Review catalog records',
  'library.lists.manage': 'Manage categories and shelves',
  'library.borrower.create': 'Create borrower records',
  'library.card.print': 'Print library cards',
  'library.lend': 'Run the circulation desk',
  'library.lend.self': 'Manage my own loans',
  'library.lend.backdate': 'Backdate lending',
  'library.exception.grant': 'Grant library exceptions',
  'library.reservation.manage': 'Manage reservations',
  'library.copy.status': 'Manage copy status',
  'library.block.manage': 'Manage borrower blocks',
  'library.history.view': 'View borrowing history',
  'library.fine.manage': 'Manage fines',
  'library.fine.waive': 'Waive fines',
  'library.stocktake.run': 'Run stocktakes',
  'library.report.view': 'View library reports',
  'library.report.export': 'Export library reports',
  'library.settings.manage': 'Manage library settings',
  'calendar.view': 'View the calendar',
  'calendar.view.all': 'View all calendar entries',
  'calendar.days.manage': 'Manage school days',
};

function groupFor(value: CapabilityEnumData): CapabilityInfo['group'] {
  if (
    value.startsWith('students.') ||
    value === 'stats.view' ||
    value === 'stats.sensitive'
  )
    return 'People';
  if (value.startsWith('library.') || value.startsWith('calendar.'))
    return value.startsWith('calendar.') ? 'School' : 'Library';
  if (value.startsWith('admin.')) return 'System';
  return 'Stats';
}

export const CAPABILITY_CATALOG: Record<CapabilityEnumData, CapabilityInfo> =
  Object.fromEntries(
    CAPABILITY_VALUES.map((value) => [
      value,
      {
        label: labels[value] ?? value,
        description: labels[value] ?? value,
        group: groupFor(value),
        sensitive:
          value.includes('approve') ||
          value.includes('edit') ||
          value.includes('manage') ||
          value.includes('export') ||
          value.includes('settings') ||
          value.includes('sensitive') ||
          value.includes('documents.') ||
          value.includes('promote.') ||
          value.includes('leave.') ||
          value.includes('alumni.correct'),
      },
    ]),
  ) as Record<CapabilityEnumData, CapabilityInfo>;

export const CAPABILITY_IMPLIES: Partial<
  Record<CapabilityEnumData, readonly CapabilityEnumData[]>
> = {
  'library.lend': ['library.catalog.search', 'library.history.view'],
  'library.catalog.edit': ['library.catalog.search'],
  'library.fine.manage': ['library.history.view'],
};

export const SENSITIVE_CAPABILITIES: readonly CapabilityEnumData[] =
  CAPABILITY_VALUES.filter((value) => CAPABILITY_CATALOG[value].sensitive);

const ORDER = new Map(CAPABILITY_VALUES.map((value, index) => [value, index]));

export function expandGrants(
  grants: readonly CapabilityGrantData[],
): CapabilityGrantData[] {
  const all = new Map<string, CapabilityGrantData>();
  for (const grant of grants) {
    all.set(`${grant.capability}|${grant.scope}`, grant);
    for (const implied of CAPABILITY_IMPLIES[grant.capability] ?? []) {
      all.set(`${implied}|${grant.scope}`, {
        capability: implied,
        scope: grant.scope,
      });
    }
  }
  const schoolWide = new Set(
    [...all.values()]
      .filter((grant) => grant.scope === 'SCHOOL')
      .map((grant) => grant.capability),
  );
  return [...all.values()]
    .filter(
      (grant) => grant.scope === 'SCHOOL' || !schoolWide.has(grant.capability),
    )
    .sort(
      (a, b) =>
        (ORDER.get(a.capability) ?? 0) - (ORDER.get(b.capability) ?? 0) ||
        a.scope.localeCompare(b.scope),
    );
}

export function holdsCapability(
  grants: readonly CapabilityGrantData[],
  capability: CapabilityEnumData,
  scope?: string,
) {
  return grants.some(
    (grant) =>
      grant.capability === capability &&
      (scope === undefined ||
        grant.scope === 'SCHOOL' ||
        grant.scope === scope),
  );
}
