import type { CapabilityEnumData, CurrentUserData } from '@paideon/contracts';
import type { IconName, SidebarGroup } from '@paideon/ui';

import { can, canAny } from './capabilities';
import { ROUTES } from './routes';

// The sidebar and the Home tiles come from this one table, so a person with
// several capabilities sees all their areas. Add a row when a page is built.
// Rows without `needs` or `needsAny` are for everyone who is signed in.
//
// Only groups that have a built page appear below; a group is shown only when
// it has at least one item the person may use.

type NavEntry = {
  id: string;
  group: string;
  label: string;
  href: string;
  icon: IconName;
  /** Needs this capability. */
  needs?: CapabilityEnumData;
  /** Needs at least one of these. */
  needsAny?: readonly CapabilityEnumData[];
  /** Show as a card on /home too. */
  tile?: string;
  /** Show as a tool card on the Library page (the desk layer). */
  deskTile?: string;
};

export const NAV_GROUPS: { id: string; label: string }[] = [
  { id: 'home', label: 'Home' },
  { id: 'people', label: 'People' },
  { id: 'library', label: 'Library' },
  { id: 'account', label: 'My account' },
  { id: 'help', label: 'Help' },
];

/** Anyone holding one of these has something to see on the Library page. */
export const LIBRARY_CAPABILITIES: readonly CapabilityEnumData[] = [
  'library.catalog.search',
  'library.own.use',
  'library.lend',
  'library.catalog.edit',
  'library.history.view',
  'library.fine.manage',
  'library.report.view',
  'library.settings.manage',
  'calendar.view',
  'calendar.view.all',
  'calendar.days.manage',
];

const NAV_ENTRIES: NavEntry[] = [
  { id: 'home', group: 'home', label: 'Home', href: ROUTES.home, icon: 'home' },
  {
    id: 'people',
    group: 'people',
    label: 'People',
    href: ROUTES.people,
    icon: 'users',
    needs: 'students.profile.view',
    tile: 'Students, teachers and staff: records, photos and ID badges.',
  },
  {
    id: 'students',
    group: 'people',
    label: 'Students',
    href: ROUTES.students,
    icon: 'user',
    needs: 'students.profile.view',
  },
  {
    id: 'student-approvals',
    group: 'people',
    label: 'Student approvals',
    href: ROUTES.studentApprovals,
    icon: 'check-circle',
    needs: 'students.approve',
  },
  {
    id: 'library',
    group: 'library',
    label: 'Library',
    href: ROUTES.library,
    icon: 'book-open',
    needsAny: LIBRARY_CAPABILITIES,
    tile: 'Your borrowed books, due dates and fines, and the catalog.',
  },
  {
    id: 'catalog',
    group: 'library',
    label: 'Search books',
    href: ROUTES.libraryCatalog,
    icon: 'search',
    needs: 'library.catalog.search',
  },
  {
    id: 'checkout',
    group: 'library',
    label: 'Checkout',
    href: ROUTES.libraryCheckout,
    icon: 'arrow-right',
    needs: 'library.lend',
    deskTile: 'Lend books to a member.',
  },
  {
    id: 'return',
    group: 'library',
    label: 'Return',
    href: ROUTES.libraryReturn,
    icon: 'arrow-left',
    needs: 'library.lend',
    deskTile: 'Take books back and see any fine.',
  },
  {
    id: 'manage-books',
    group: 'library',
    label: 'Books',
    href: ROUTES.libraryBooks,
    icon: 'archive',
    needs: 'library.catalog.edit',
    deskTile: 'Add and edit books and copies.',
  },
  {
    id: 'members',
    group: 'library',
    label: 'Members and fines',
    href: ROUTES.libraryMembers,
    icon: 'users',
    needs: 'library.history.view',
    deskTile: "Anyone's loans, history and fines.",
  },
  {
    id: 'overdue',
    group: 'library',
    label: 'Overdue',
    href: ROUTES.libraryOverdue,
    icon: 'clock',
    needs: 'library.report.view',
    deskTile: 'Books that are late.',
  },
  {
    id: 'library-settings',
    group: 'library',
    label: 'Library settings',
    href: ROUTES.librarySettings,
    icon: 'building',
    needs: 'library.settings.manage',
    deskTile: 'Loan limits, renewals and fine rules.',
  },
  {
    id: 'calendar-school-days',
    group: 'library',
    label: 'School days',
    href: ROUTES.calendarSchoolDays,
    icon: 'calendar',
    needs: 'calendar.days.manage',
    deskTile: 'Weekly days, holidays and extra school days.',
  },
  {
    id: 'badge',
    group: 'account',
    label: 'ID badge',
    href: ROUTES.accountBadge,
    icon: 'award',
    tile: 'Show or print your school ID and library card.',
  },
  {
    id: 'profile',
    group: 'account',
    label: 'My profile',
    href: ROUTES.account,
    icon: 'user',
  },
  {
    id: 'security',
    group: 'account',
    label: 'Security',
    href: ROUTES.accountSecurity,
    icon: 'eye-off',
  },
  {
    id: 'privacy',
    group: 'help',
    label: 'Privacy notice',
    href: ROUTES.privacy,
    icon: 'file-text',
  },
];

export type HomeTile = { label: string; description: string; href: string };

export type Navigation = { groups: SidebarGroup[]; tiles: HomeTile[] };

type Person = Pick<CurrentUserData, 'capabilities'>;

function allowedFor(user: Person, entry: NavEntry): boolean {
  if (entry.needs !== undefined) return can(user, entry.needs);
  if (entry.needsAny !== undefined) return canAny(user, entry.needsAny);
  return true;
}

export function navFor(user: Person): Navigation {
  const allowed = NAV_ENTRIES.filter((entry) => allowedFor(user, entry));

  const groups: SidebarGroup[] = NAV_GROUPS.map((group) => ({
    id: group.id,
    label: group.label,
    items: allowed
      .filter((entry) => entry.group === group.id)
      .map(({ id, label, href, icon }) => ({ id, label, href, icon })),
  })).filter((group) => group.items.length > 0);

  const tiles: HomeTile[] = allowed
    .filter((entry) => entry.tile !== undefined)
    .map((entry) => ({
      label: entry.label,
      description: entry.tile as string,
      href: entry.href,
    }));

  return { groups, tiles };
}

/** The librarian's tool cards on the Library page: only what they may use. */
export function staffLibraryTiles(user: Person): HomeTile[] {
  return NAV_ENTRIES.filter(
    (entry) => entry.deskTile !== undefined && allowedFor(user, entry),
  ).map((entry) => ({
    label: entry.label,
    description: entry.deskTile as string,
    href: entry.href,
  }));
}
