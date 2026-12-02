import { AuthService } from './auth.service';

describe('AuthService token handling', () => {
  const prisma = {
    user: { findFirst: jest.fn() },
    emailVerificationToken: { create: jest.fn() },
    passwordResetToken: { create: jest.fn() },
  };

  let service: AuthService;

  beforeEach(() => {
    jest.clearAllMocks();
    service = new AuthService(
      prisma as never,
      {} as never,
      {} as never,
      {} as never,
    );
  });

  afterEach(() => {
    jest.restoreAllMocks();
  });

  it('does not log activation or password-reset tokens', async () => {
    const log = jest.spyOn(console, 'log').mockImplementation(() => undefined);
    prisma.user.findFirst
      .mockResolvedValueOnce({
        id: 'user-1',
        email: 'person@example.test',
        status: 'PENDING',
      })
      .mockResolvedValueOnce({
        id: 'user-1',
        email: 'person@example.test',
        status: 'ACTIVE',
      });

    await service.requestActivation('person@example.test');
    await service.forgotPassword({ email: 'person@example.test' });

    expect(log).not.toHaveBeenCalled();
  });
});
