// System roles and the rule that turns roles and grants into capabilities.
//
// A ROLE is a named bundle of capabilities stored in the database. The
// super admin can edit which capabilities a role holds, create new roles, give
// a person roles, or give a person single extra capabilities ("grants").
// The roles below are only the starting set: the server creates them for a
// school the first time it starts, and never overwrites later edits.
//
// Code never checks a role. It checks capabilities.

import type {
  CapabilityEnumData,
  CapabilityGrantData,
  CapabilityScopeData,
} from './capability.ts';
import { CAPABILITY_VALUES } from './capability.ts';
import { expandGrants } from './capability-registry.ts';
import type { PersonKindEnumData } from './person-kind.ts';

export type SystemRoleDefinition = {
  /** Stable key used by code and the seed. Lowercase, hyphens. */
  key: string;
  name: string;
  description: string;
  capabilities: readonly CapabilityEnumData[];
  /**
   * Kinds of person who hold this role without being given it. Reader is
   * held by everyone, so every signed-in person can search the catalog and
   * see their own borrowing.
   */
  defaultForKinds: readonly PersonKindEnumData[];
  /**
   * The role covers ONE grade or ONE class instead of the whole school: a
   * section head is given GRADE:n, a class teacher CLASS:id.
   */
  scoped?: 'GRADE' | 'CLASS';
  /** Locked roles cannot be edited or deleted, and always hold everything. */
  locked: boolean;
};

export const SYSTEM_ROLES: readonly SystemRoleDefinition[] = [
  {
    key: 'reader',
    name: 'Reader',
    description:
      'Searches the catalog and sees their own loans, due dates, fines and history.',
    capabilities: ['library.catalog.search', 'library.own.use'],
    defaultForKinds: ['STUDENT', 'TEACHER', 'STAFF'],
    locked: false,
  },
  {
    key: 'librarian',
    name: 'Librarian',
    description: 'Controls the books and runs the circulation desk.',
    capabilities: [
      'library.catalog.edit',
      'library.catalog.review',
      'library.lists.manage',
      'library.borrower.create',
      'library.card.print',
      'library.lend',
      'library.lend.self',
      'library.lend.backdate',
      'library.exception.grant',
      'library.reservation.manage',
      'library.copy.status',
      'library.block.manage',
      'library.history.view',
      'library.fine.manage',
      'library.stocktake.run',
      'library.report.view',
    ],
    defaultForKinds: [],
    locked: false,
  },
  {
    key: 'principal',
    name: 'Principal',
    description: 'Sees every record and the statistics, and the audit log.',
    capabilities: [
      'students.basic.view',
      'students.profile.view',
      'students.alumni.view',
      'stats.view',
      'stats.sensitive',
      'library.report.view',
      'admin.activity.view',
      'calendar.view',
      'calendar.view.all',
    ],
    defaultForKinds: [],
    locked: false,
  },
  {
    key: 'section-head',
    name: 'Section head',
    description: 'Sees the students and statistics of one grade.',
    capabilities: [
      'students.basic.view',
      'students.profile.view',
      'students.approve',
      'stats.view',
    ],
    defaultForKinds: [],
    scoped: 'GRADE',
    locked: false,
  },
  {
    key: 'class-teacher',
    name: 'Class teacher',
    description: 'Sees the students of one class.',
    capabilities: ['students.basic.view', 'students.profile.view'],
    defaultForKinds: [],
    scoped: 'CLASS',
    locked: false,
  },
  {
    key: 'clerk',
    name: 'Office clerk',
    description: 'Keeps the people records and accounts, and does data entry.',
    capabilities: [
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
      'admin.accounts.manage',
      'admin.structure.manage',
    ],
    defaultForKinds: [],
    locked: false,
  },
  {
    key: 'super-admin',
    name: 'Super admin',
    description:
      'Holds every capability, always. Decides what the other roles can do.',
    capabilities: CAPABILITY_VALUES,
    defaultForKinds: [],
    locked: true,
  },
];

export const SYSTEM_ROLE_KEYS = SYSTEM_ROLES.map((role) => role.key);

export type RoleHeld = {
  capabilities: readonly CapabilityEnumData[];
  scope: CapabilityScopeData;
};

export type GrantHeld = {
  capability: CapabilityEnumData;
  scope: CapabilityScopeData;
  /** A grant past this moment no longer counts. */
  expiresAt?: Date | null;
};

/**
 * What a person may do: everything their roles hold, plus their direct
 * grants that have not expired, plus what those imply.
 */
export function resolveCapabilities(input: {
  roles: readonly RoleHeld[];
  grants: readonly GrantHeld[];
  now?: Date;
}): CapabilityGrantData[] {
  const now = input.now ?? new Date();
  const collected: CapabilityGrantData[] = [];

  for (const role of input.roles) {
    for (const capability of role.capabilities) {
      collected.push({ capability, scope: role.scope });
    }
  }
  for (const grant of input.grants) {
    if (grant.expiresAt && grant.expiresAt.getTime() <= now.getTime()) continue;
    collected.push({ capability: grant.capability, scope: grant.scope });
  }

  return expandGrants(collected);
}

/**
 * What one system role gives, at the scope it is held. A scoped role (section
 * head, class teacher) needs its GRADE:n or CLASS:id scope; every other role
 * is school-wide. For tests and previews: the database holds the real roles.
 */
export function grantsForSystemRole(
  key: string,
  scope: CapabilityScopeData = 'SCHOOL',
): CapabilityGrantData[] {
  const role = SYSTEM_ROLES.find((candidate) => candidate.key === key);
  if (!role) throw new Error(`There is no system role "${key}".`);
  if (role.scoped) {
    if (!scope.startsWith(`${role.scoped}:`)) {
      throw new Error(`The ${key} role needs a ${role.scoped}:... scope.`);
    }
  } else if (scope !== 'SCHOOL') {
    throw new Error(`The ${key} role is school-wide.`);
  }
  return resolveCapabilities({
    roles: [{ capabilities: role.capabilities, scope }],
    grants: [],
  });
}
