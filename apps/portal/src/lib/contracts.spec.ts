import {
  ActivationInfoSchema,
  CapabilityGrantSchema,
  ChangePasswordSchema,
  ConfirmActivationSchema,
  CurrentUserSchema,
  MyFinesSchema,
  MyLoansSchema,
  SessionsSchema,
  UpdateMyContactSchema,
  fineBalance,
  isLoanOverdue,
  type LoanSummaryData,
  PASSWORD_RULES,
  ResetPasswordSchema,
  grantsForSystemRole,
  resolveCapabilities,
  SYSTEM_ROLES,
  CAPABILITY_VALUES,
} from '@paideon/contracts';

describe('PASSWORD_RULES', () => {
  const candidates = [
    '',
    'short1A!',
    'Sh0rt!',
    'alllowercase1!',
    'ALLUPPERCASE1!',
    'NoDigits!!',
    'NoSpecial123',
    'Valid-pass1',
    'Valid_Pass9',
    'Ab1!' + 'x'.repeat(68), // 72 bytes: still fine
    'Ab1!' + 'x'.repeat(69), // 73 bytes: too long
    'Ab1!' + 'ක'.repeat(23), // Sinhala: 3 bytes each
  ];

  it.each(candidates)('agrees with the password schema for %j', (password) => {
    const rulesPass = PASSWORD_RULES.every((rule) => rule.test(password));
    const schemaPass = ResetPasswordSchema.safeParse({
      token: 't',
      newPassword: password,
      confirmPassword: password,
    }).success;
    expect(rulesPass).toBe(schemaPass);
  });
});

describe('capabilities', () => {
  it('gives the super admin every capability, school-wide', () => {
    const grants = grantsForSystemRole('super-admin');
    expect(grants.map((g) => g.capability)).toEqual([...CAPABILITY_VALUES]);
    expect(grants.every((g) => g.scope === 'SCHOOL')).toBe(true);
  });

  it('gives the librarian role only library capabilities', () => {
    const names = grantsForSystemRole('librarian').map((g) => g.capability);
    expect(names.length).toBeGreaterThan(0);
    expect(names.every((n) => n.startsWith('library.'))).toBe(true);
  });

  it('scopes the section head to one grade and the class teacher to one class', () => {
    expect(grantsForSystemRole('section-head', 'GRADE:7')).toEqual([
      { capability: 'students.basic.view', scope: 'GRADE:7' },
      { capability: 'students.profile.view', scope: 'GRADE:7' },
      { capability: 'students.approve', scope: 'GRADE:7' },
      { capability: 'stats.view', scope: 'GRADE:7' },
    ]);
    expect(grantsForSystemRole('class-teacher', 'CLASS:abc')).toEqual([
      { capability: 'students.basic.view', scope: 'CLASS:abc' },
      { capability: 'students.profile.view', scope: 'CLASS:abc' },
    ]);
  });

  it('refuses a scoped role without its scope, and a school role with one', () => {
    expect(() => grantsForSystemRole('section-head')).toThrow();
    expect(() => grantsForSystemRole('class-teacher', 'GRADE:7')).toThrow();
    expect(() => grantsForSystemRole('librarian', 'GRADE:7')).toThrow();
    expect(() => grantsForSystemRole('no-such-role')).toThrow();
  });

  it('makes the Reader role the one every kind of person holds', () => {
    const reader = SYSTEM_ROLES.find((role) => role.key === 'reader');
    expect(reader?.defaultForKinds).toEqual(['STUDENT', 'TEACHER', 'STAFF']);
    expect(
      SYSTEM_ROLES.filter((role) => role.key !== 'reader').every(
        (role) => role.defaultForKinds.length === 0,
      ),
    ).toBe(true);
  });

  it('adds roles and direct grants, adds what they imply, and drops expired grants', () => {
    const now = new Date('2030-01-01T00:00:00Z');
    const held = resolveCapabilities({
      roles: [{ capabilities: ['library.lend'], scope: 'SCHOOL' }],
      grants: [
        {
          capability: 'students.profile.view',
          scope: 'GRADE:7',
          expiresAt: null,
        },
        {
          capability: 'admin.activity.view',
          scope: 'SCHOOL',
          expiresAt: new Date('2029-12-31T00:00:00Z'),
        },
      ],
      now,
    }).map((g) => `${g.capability}@${g.scope}`);
    expect(held).toEqual(
      expect.arrayContaining([
        'library.lend@SCHOOL',
        'library.catalog.search@SCHOOL',
        'library.history.view@SCHOOL',
        'students.profile.view@GRADE:7',
      ]),
    );
    expect(held).not.toContain('admin.activity.view@SCHOOL');
  });

  it('accepts school, grade and class scopes only', () => {
    for (const scope of ['SCHOOL', 'GRADE:7', 'CLASS:abc_1']) {
      expect(
        CapabilityGrantSchema.safeParse({
          capability: 'students.profile.view',
          scope,
        }).success,
      ).toBe(true);
    }
    for (const scope of ['school', 'GRADE:', 'GRADE:100', 'CLASS:', 'ALL']) {
      expect(
        CapabilityGrantSchema.safeParse({
          capability: 'students.profile.view',
          scope,
        }).success,
      ).toBe(false);
    }
    expect(
      CapabilityGrantSchema.safeParse({ capability: 'nope', scope: 'SCHOOL' })
        .success,
    ).toBe(false);
  });
});

describe('CurrentUserSchema', () => {
  const user = {
    id: 'u1',
    schoolId: 's1',
    paideonId: 'PAI-STU-0001',
    email: 'a@school.lk',
    kind: 'STUDENT',
    status: 'ACTIVE',
    firstName: 'A',
    lastName: 'B',
    displayName: null,
    cardNumber: 'C1',
    photoUrl: null,
    capabilities: [],
  };

  it('accepts what GET /auth/me returns', () => {
    expect(CurrentUserSchema.safeParse(user).success).toBe(true);
  });

  it('rejects a body without capabilities', () => {
    const { capabilities: _omit, ...rest } = user;
    expect(CurrentUserSchema.safeParse(rest).success).toBe(false);
  });
});

describe('ActivationInfoSchema', () => {
  it('needs name and email', () => {
    expect(
      ActivationInfoSchema.safeParse({
        firstName: 'A',
        lastName: 'B',
        email: 'a@b.c',
      }).success,
    ).toBe(true);
    expect(ActivationInfoSchema.safeParse({ firstName: 'A' }).success).toBe(
      false,
    );
  });
});

describe('ConfirmActivationSchema', () => {
  it('still rejects mismatched passwords', () => {
    const result = ConfirmActivationSchema.safeParse({
      token: 't',
      password: 'Valid-pass1',
      confirmPassword: 'Valid-pass2',
    });
    expect(result.success).toBe(false);
  });
});

describe('isLoanOverdue', () => {
  const now = new Date('2026-11-01T12:00:00Z');
  const loan = (over: Partial<LoanSummaryData>) =>
    ({
      status: 'ACTIVE',
      dueDate: '2026-10-30T00:00:00Z',
      returnDate: null,
      ...over,
    }) as LoanSummaryData;

  it('is overdue when still out and past due, even if status still says ACTIVE', () => {
    expect(isLoanOverdue(loan({}), now)).toBe(true);
  });
  it('is not overdue before the due date', () => {
    expect(isLoanOverdue(loan({ dueDate: '2026-11-05T00:00:00Z' }), now)).toBe(
      false,
    );
  });
  it('is never overdue once returned or lost', () => {
    expect(
      isLoanOverdue(
        loan({ status: 'RETURNED', returnDate: '2026-10-31T00:00:00Z' }),
        now,
      ),
    ).toBe(false);
    expect(isLoanOverdue(loan({ status: 'LOST' }), now)).toBe(false);
  });
});

describe('fineBalance', () => {
  it('is what is left to pay', () => {
    expect(
      fineBalance({ status: 'PENDING', amountLKR: 40, amountPaidLKR: 0 }),
    ).toBe(40);
    expect(
      fineBalance({ status: 'PARTIAL', amountLKR: 40, amountPaidLKR: 15.5 }),
    ).toBe(24.5);
  });
  it('is zero when paid or waived', () => {
    expect(
      fineBalance({ status: 'PAID', amountLKR: 40, amountPaidLKR: 40 }),
    ).toBe(0);
    expect(
      fineBalance({ status: 'WAIVED', amountLKR: 40, amountPaidLKR: 0 }),
    ).toBe(0);
  });
  it('never goes below zero', () => {
    expect(
      fineBalance({ status: 'PARTIAL', amountLKR: 10, amountPaidLKR: 12 }),
    ).toBe(0);
  });
});

describe('UpdateMyContactSchema', () => {
  const ok = (v: unknown) => UpdateMyContactSchema.safeParse(v);

  it('accepts usual Sri Lankan phone formats', () => {
    for (const phone of [
      '0771234567',
      '077 123 4567',
      '+94 77 123 4567',
      '(011) 234-5678',
    ]) {
      expect(ok({ phone, address: '12 Temple Road' }).success).toBe(true);
    }
  });
  it('turns empty text into null (clearing a field)', () => {
    const r = ok({ phone: '  ', address: '' });
    expect(r.success).toBe(true);
    expect(r.success && r.data).toEqual({ phone: null, address: null });
  });
  it('rejects letters and too-short numbers', () => {
    expect(ok({ phone: 'call me', address: '' }).success).toBe(false);
    expect(ok({ phone: '12345', address: '' }).success).toBe(false);
  });
  it('rejects overlong address and unknown fields', () => {
    expect(ok({ phone: '', address: 'x'.repeat(301) }).success).toBe(false);
    expect(ok({ phone: '', address: '', kind: 'ADMIN' }).success).toBe(false);
  });
});

describe('ChangePasswordSchema', () => {
  const base = {
    currentPassword: 'Old-pass1',
    newPassword: 'New-pass1',
    confirmPassword: 'New-pass1',
  };
  it('accepts a valid change', () => {
    expect(ChangePasswordSchema.safeParse(base).success).toBe(true);
  });
  it('needs the current password', () => {
    expect(
      ChangePasswordSchema.safeParse({ ...base, currentPassword: '' }).success,
    ).toBe(false);
  });
  it('applies the same rules as activation to the new password', () => {
    expect(
      ChangePasswordSchema.safeParse({
        ...base,
        newPassword: 'weak',
        confirmPassword: 'weak',
      }).success,
    ).toBe(false);
  });
  it('rejects a mismatch and an unchanged password', () => {
    expect(
      ChangePasswordSchema.safeParse({
        ...base,
        confirmPassword: 'Other-pass1',
      }).success,
    ).toBe(false);
    expect(
      ChangePasswordSchema.safeParse({ ...base, currentPassword: 'New-pass1' })
        .success,
    ).toBe(false);
  });
});

describe('MyProfileSchema, LoanSummarySchema, FineSchema, SessionSchema', () => {
  it('accept what the API sends', () => {
    expect(
      MyLoansSchema.safeParse([
        {
          id: 'l1',
          checkoutDate: '2026-10-20T00:00:00.000Z',
          dueDate: '2026-11-03T00:00:00.000Z',
          returnDate: null,
          status: 'ACTIVE',
          renewalCount: 0,
          copy: { code: 'B-1', book: { id: 'b1', title: 'T', authors: ['A'] } },
        },
      ]).success,
    ).toBe(true);
    expect(
      MyFinesSchema.safeParse([
        {
          id: 'f1',
          type: 'OVERDUE',
          status: 'PENDING',
          amountLKR: 40,
          amountPaidLKR: 0,
          daysOverdue: 20,
          createdAt: '2026-10-30T00:00:00.000Z',
          paidAt: null,
          bookTitle: 'T',
        },
      ]).success,
    ).toBe(true);
    expect(
      SessionsSchema.safeParse([
        {
          id: 's1',
          lastActiveAt: '2026-11-01T00:00:00.000Z',
          expiresAt: '2026-12-01T00:00:00.000Z',
          ipAddress: null,
          userAgent: null,
          current: true,
        },
      ]).success,
    ).toBe(true);
  });
  it('reject a loan with an unknown status', () => {
    expect(
      MyLoansSchema.safeParse([
        {
          id: 'l1',
          checkoutDate: '',
          dueDate: '',
          returnDate: null,
          status: 'LOANED',
          renewalCount: 0,
          copy: { code: '', book: { id: '', title: '', authors: [] } },
        },
      ]).success,
    ).toBe(false);
  });
});
