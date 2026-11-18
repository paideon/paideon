import {
  resolveCapabilities,
  SYSTEM_ROLES,
  type CapabilityScopeData,
} from '@paideon/contracts';

import { navFor, staffLibraryTiles } from './nav';

const roleHeld = (key: string, scope: CapabilityScopeData = 'SCHOOL') => {
  const role = SYSTEM_ROLES.find((candidate) => candidate.key === key);
  if (!role) throw new Error(`no system role ${key}`);
  return { capabilities: role.capabilities, scope };
};

// Everyone signed in holds the Reader role; `as` adds other roles on top.
const as = (...roles: ReturnType<typeof roleHeld>[]) => ({
  capabilities: resolveCapabilities({
    roles: [roleHeld('reader'), ...roles],
    grants: [],
  }),
});

const hrefs = (user: ReturnType<typeof as>) =>
  navFor(user as never).groups.flatMap((g) => g.items.map((i) => i.href));

describe('navFor', () => {
  const ACCOUNT = ['/account/badge', '/account', '/account/security'];

  it('shows a reader Home, the library, their account and help only', () => {
    const nav = navFor(as() as never);
    expect(nav.groups.map((g) => g.id)).toEqual([
      'home',
      'library',
      'account',
      'help',
    ]);
    expect(hrefs(as())).toEqual([
      '/home',
      '/library',
      '/library/catalog',
      ...ACCOUNT,
      '/privacy',
    ]);
    expect(nav.tiles.map((t) => t.href)).toEqual([
      '/library',
      '/account/badge',
    ]);
  });

  it('shows a librarian the whole library desk', () => {
    const librarian = as(roleHeld('librarian'));
    expect(hrefs(librarian)).toEqual([
      '/home',
      '/library',
      '/library/catalog',
      '/library/checkout',
      '/library/return',
      '/library/books',
      '/library/members',
      '/library/overdue',
      ...ACCOUNT,
      '/privacy',
    ]);
    expect(navFor(librarian as never).tiles.map((t) => t.href)).toEqual([
      '/library',
      '/account/badge',
    ]);
    expect(staffLibraryTiles(librarian as never).map((t) => t.href)).toEqual([
      '/library/checkout',
      '/library/return',
      '/library/books',
      '/library/members',
      '/library/overdue',
    ]);
  });

  it('gives a reader no desk tools on the library page', () => {
    expect(staffLibraryTiles(as() as never)).toEqual([]);
  });

  it('shows an admin the library desk and the People pages', () => {
    const admin = hrefs(as(roleHeld('super-admin')));
    for (const href of hrefs(as(roleHeld('librarian')))) {
      expect(admin).toContain(href);
    }
    expect(admin).toContain('/people');
    expect(admin).toContain('/people/students');
  });

  it('shows People to a class teacher but not the library desk', () => {
    const teacher = as(roleHeld('class-teacher', 'CLASS:abc'));
    expect(hrefs(teacher)).toContain('/people/students');
    expect(hrefs(teacher)).not.toContain('/library/checkout');
  });

  it('follows capabilities, not roles', () => {
    const onlyFines = {
      capabilities: [{ capability: 'library.members.read', scope: 'SCHOOL' }],
    };
    expect(hrefs(onlyFines as never)).toContain('/library');
    expect(hrefs(onlyFines as never)).toContain('/library/members');
    expect(hrefs(onlyFines as never)).not.toContain('/library/checkout');
  });

  it('drops a group that has nothing to show', () => {
    const groups = navFor({ capabilities: [] } as never).groups.map(
      (g) => g.id,
    );
    expect(groups).toEqual(['home', 'account', 'help']);
  });
});
