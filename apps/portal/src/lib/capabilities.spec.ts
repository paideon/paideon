import { can, canAny } from './capabilities';

const school = {
  capabilities: [{ capability: 'library.lend', scope: 'SCHOOL' }],
};
const grade7 = {
  capabilities: [{ capability: 'students.profile.view', scope: 'GRADE:7' }],
};
const none = { capabilities: [] };

describe('can', () => {
  it('is false for a person with no grants', () => {
    expect(can(none as never, 'students.profile.view')).toBe(false);
  });

  it('without a scope asks "anywhere?"', () => {
    expect(can(school as never, 'library.lend')).toBe(true);
    expect(can(grade7 as never, 'students.profile.view')).toBe(true);
    expect(can(school as never, 'library.catalog.edit')).toBe(false);
  });

  it('a SCHOOL grant covers every grade and class', () => {
    const user = {
      capabilities: [{ capability: 'students.profile.view', scope: 'SCHOOL' }],
    };
    expect(can(user as never, 'students.profile.view', 'GRADE:9')).toBe(true);
    expect(can(user as never, 'students.profile.view', 'CLASS:abc')).toBe(true);
  });

  it('a GRADE grant covers only that grade', () => {
    expect(can(grade7 as never, 'students.profile.view', 'GRADE:7')).toBe(true);
    expect(can(grade7 as never, 'students.profile.view', 'GRADE:8')).toBe(
      false,
    );
    expect(can(grade7 as never, 'students.profile.view', 'CLASS:abc')).toBe(
      false,
    );
  });
});

describe('canAny', () => {
  it('is true when one of them is held', () => {
    expect(
      canAny(school as never, ['library.catalog.edit', 'library.lend']),
    ).toBe(true);
    expect(canAny(school as never, ['library.catalog.edit'])).toBe(false);
    expect(canAny(school as never, [])).toBe(false);
  });
});
