// Capabilities: what a person is allowed to do, and where.
//
// A capability is held with a scope: the whole school, one grade, or one
// class. People get capabilities through ROLES (stored in the database, edited
// by the super admin; see system-roles.ts) and through single extra grants.
// Only a developer adds a capability: add its name here, then a row in
// capability-registry.ts.

import { z } from 'zod';

export const CAPABILITY_VALUES = [
  'students.basic.view',
  'students.profile.view',
  'students.own.view',
  'students.entry',
  'students.import',
  'students.edit',
  'students.approve',
  'students.discard',
  'students.documents.view',
  'students.documents.manage',
  'students.documents.delete',
  'students.class.move',
  'students.promote.prepare',
  'students.promote.approve',
  'students.leave.record',
  'students.leave.undo',
  'students.return',
  'students.alumni.view',
  'students.alumni.correct',
  'students.id.print',
  'students.export',
  'students.settings.manage',
  'stats.view',
  'stats.sensitive',
  'library.catalog.search',
  'library.own.use',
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
  'library.fine.waive',
  'library.stocktake.run',
  'library.report.view',
  'library.report.export',
  'library.settings.manage',
  'admin.account.own',
  'admin.structure.view',
  'admin.profile.manage',
  'admin.years.manage',
  'admin.structure.manage',
  'admin.subjects.manage',
  'admin.accounts.view',
  'admin.accounts.manage',
  'admin.access.view',
  'admin.access.manage',
  'admin.activity.view',
  'calendar.view',
  'calendar.view.all',
  'calendar.draft',
  'calendar.publish',
  'calendar.days.manage',
  'calendar.settings.manage',
] as const;

export const CapabilityEnum = z.enum(CAPABILITY_VALUES);

export type CapabilityEnumData = z.infer<typeof CapabilityEnum>;

// 'SCHOOL', 'GRADE:7' or 'CLASS:<id>'.
export const CapabilityScopeSchema = z.union([
  z.literal('SCHOOL'),
  z.string().regex(/^GRADE:\d{1,2}$/, 'Invalid grade scope.'),
  z.string().regex(/^CLASS:[A-Za-z0-9_-]{1,64}$/, 'Invalid class scope.'),
]);

export type CapabilityScopeData = z.infer<typeof CapabilityScopeSchema>;

export const CapabilityGrantSchema = z.object({
  capability: CapabilityEnum,
  scope: CapabilityScopeSchema,
});

export type CapabilityGrantData = z.infer<typeof CapabilityGrantSchema>;
