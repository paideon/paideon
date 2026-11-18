import { breadcrumbsFor } from './breadcrumbs';

describe('breadcrumbsFor', () => {
  it('is just Home on /home, without a link', () => {
    expect(breadcrumbsFor('/home')).toEqual([{ label: 'Home' }]);
  });

  it('builds Home > section > page and leaves the last unlinked', () => {
    expect(breadcrumbsFor('/library/checkout')).toEqual([
      { label: 'Home', href: '/home' },
      { label: 'Library', href: '/library' },
      { label: 'Checkout' },
    ]);
  });

  it('names the catalog and the book management pages', () => {
    expect(breadcrumbsFor('/library/catalog').at(-1)?.label).toBe(
      'Search books',
    );
    expect(breadcrumbsFor('/library/books').at(-1)?.label).toBe('Books');
  });

  it('skips segments it has no name for (ids, tokens)', () => {
    expect(breadcrumbsFor('/library/books/9f3a2c').map((c) => c.label)).toEqual(
      ['Home', 'Library', 'Books'],
    );
  });

  it('names the account pages', () => {
    expect(breadcrumbsFor('/account/badge').map((c) => c.label)).toEqual([
      'Home',
      'My account',
      'ID badge',
    ]);
    expect(breadcrumbsFor('/account/security').at(-1)).toEqual({
      label: 'Security',
    });
  });

  it('skips an id in the path and labels the student pages', () => {
    expect(breadcrumbsFor('/people/students/abc123/edit')).toEqual([
      { label: 'Home', href: '/home' },
      { label: 'People', href: '/people' },
      { label: 'Students', href: '/people/students' },
      { label: 'Edit' },
    ]);
    expect(breadcrumbsFor('/people/students/new').at(-1)?.label).toBe(
      'Add student',
    );
  });
});
