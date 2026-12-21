// Library access. Every capability is granted with the scope of one school.

import type { CapabilityInfo, PresetGrant } from '../../access/types.ts';

const capability = (
  description: string,
  sensitive: boolean,
): CapabilityInfo => ({ description, sensitive });

export const LIBRARY_CAPABILITIES = {
  'library.catalog.search': capability(
    'Searching books and seeing availability',
    false,
  ),
  'library.own.use': capability(
    'Seeing your own loans, reservations and fines, and reserving for yourself',
    false,
  ),
  'library.catalog.edit': capability(
    'Adding and editing titles and copies, ISBN lookup, imports and book labels',
    false,
  ),
  'library.catalog.review': capability(
    'Reviewing categories, Dewey numbers and shelf places',
    false,
  ),
  'library.lists.manage': capability('Managing categories and shelves', false),
  'library.borrower.create': capability(
    'Creating short borrower records',
    false,
  ),
  'library.card.print': capability('Printing library cards', false),
  'library.lend': capability(
    'Finding a borrower, issuing, returning, renewing and undoing an issue',
    false,
  ),
  'library.lend.self': capability(
    'Issuing, returning, renewing and undoing your own loans',
    false,
  ),
  'library.lend.backdate': capability(
    'Entering paper records with their real dates, and saving one that breaks a lending rule',
    false,
  ),
  'library.exception.grant': capability(
    'Allowing extra loans, setting temporary limits and choosing a due date',
    false,
  ),
  'library.reservation.manage': capability(
    "Seeing a title's queue, and reserving or cancelling for another person",
    false,
  ),
  'library.copy.status': capability(
    'Marking copies lost, damaged, repaired, found, withdrawn or restored, and recording replacements',
    false,
  ),
  'library.block.manage': capability(
    'Blocking borrowers and removing blocks',
    false,
  ),
  'library.history.view': capability(
    'Seeing the borrowing history of any borrower',
    false,
  ),
  'library.fine.manage': capability(
    'Seeing fines and recording payments',
    false,
  ),
  'library.fine.waive': capability('Cancelling fines', false),
  'library.stocktake.run': capability('Running stocktakes', false),
  'library.report.view': capability('Viewing library reports', false),
  'library.report.export': capability('Exporting library reports', true),
  'library.settings.manage': capability(
    'Changing library school settings',
    true,
  ),
} as const satisfies Record<string, CapabilityInfo>;

// library.fine.waive and library.report.export are in no preset. A school grants
// them to named people.
export const LIBRARY_PRESETS: readonly PresetGrant[] = [
  {
    preset: 'EVERY_ACCOUNT',
    scope: 'SCHOOL',
    capabilities: ['library.catalog.search', 'library.own.use'],
  },
  { preset: 'LIBRARY_HELPER', scope: 'SCHOOL', capabilities: ['library.lend'] },
  // "Library cataloguer, including data-entry users": data-entry users are given this preset.
  {
    preset: 'LIBRARY_CATALOGUER',
    scope: 'SCHOOL',
    capabilities: ['library.catalog.edit', 'library.borrower.create'],
  },
  {
    preset: 'LIBRARIAN',
    scope: 'SCHOOL',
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
  },
  {
    preset: 'SCHOOL_ADMINISTRATOR',
    scope: 'SCHOOL',
    capabilities: ['library.settings.manage'],
  },
  {
    preset: 'PRINCIPAL',
    scope: 'SCHOOL',
    capabilities: ['library.report.view'],
  },
];
