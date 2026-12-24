// Sign-in, own account, and administrators' work on accounts.

import { z } from 'zod';
import {
  DateTimeSchema,
  EmailSchema,
  IdSchema,
  PersonRefSchema,
  ReasonSchema,
} from '../../shared/primitives.ts';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import { SCOPE_KINDS } from '../../access/types.ts';

export const PASSWORD_MIN_LENGTH = 10; // ADM-20
export const PASSWORD_MAX_LENGTH = 128;
export const SIGN_IN_MAX_FAILURES = 5; // ADM-23
export const SIGN_IN_WAIT_MINUTES = 15;
export const IDLE_TIMEOUT_TWO_FACTOR_MINUTES = 30;
export const IDLE_TIMEOUT_MINUTES = 12 * 60;
export const SESSION_MAX_DAYS = 30; // ADM-38
export const EMAIL_LINK_HOURS = 24; // ADM-19

export const NewPasswordSchema = z
  .string()
  .min(PASSWORD_MIN_LENGTH)
  .max(PASSWORD_MAX_LENGTH);
const existingPassword = z.string().min(1).max(PASSWORD_MAX_LENGTH);
/** A code from the authenticator app, or a recovery code. */
export const SecondFactorCodeSchema = z.string().trim().min(6).max(32);

export const SignInSchema = z
  .object({ email: EmailSchema, password: existingPassword })
  .strict();
export const SignInResultSchema = z.discriminatedUnion('result', [
  z.object({
    result: z.literal('SIGNED_IN'),
    twoFactorSetupRequired: z.boolean(),
  }),
  z.object({ result: z.literal('CODE_REQUIRED'), stepToken: z.string() }),
]);
export const TwoFactorSignInSchema = z
  .object({ stepToken: z.string().min(1), code: SecondFactorCodeSchema })
  .strict();
export const SessionStartedSchema = z.object({
  twoFactorSetupRequired: z.boolean(),
});
export const EmailOnlySchema = z.object({ email: EmailSchema }).strict();
/** Always the same answer, whether or not the email has an account (ADM-19). */
export const LinkRequestedSchema = z.object({ accepted: z.literal(true) });
export const SetPasswordByLinkSchema = z
  .object({ token: z.string().min(1), password: NewPasswordSchema })
  .strict();
export const ChangePasswordSchema = z
  .object({ currentPassword: existingPassword, newPassword: NewPasswordSchema })
  .strict();
export const PasswordOnlySchema = z
  .object({ password: existingPassword })
  .strict();
export const TwoFactorSetupSchema = z.object({
  secret: z.string(),
  otpauthUrl: z.string(),
});
export const ConfirmTwoFactorSchema = z
  .object({ code: SecondFactorCodeSchema })
  .strict();
/** Shown only this once. */
export const RecoveryCodesSchema = z.object({
  recoveryCodes: z.array(z.string()),
});

export const MeSchema = z.object({
  accountId: IdSchema,
  kind: z.enum(['SCHOOL', 'PLATFORM']),
  email: z.string(),
  name: z.string(),
  person: PersonRefSchema.nullable(),
  school: z
    .object({
      id: IdSchema,
      code: z.string(),
      name: z.string(),
      logoUrl: z.string().nullable(),
      brandColour: z.string().nullable(),
    })
    .nullable(),
  capabilities: z.array(
    z.object({
      capability: z.string(),
      scopeKind: z.enum([...SCOPE_KINDS, 'PLATFORM']),
      scopeTargetId: IdSchema.nullable(),
      scopeSubjectId: IdSchema.nullable(),
      scopeGradeIds: z.array(IdSchema),
    }),
  ),
  twoFactorEnabled: z.boolean(),
  twoFactorSetupRequired: z.boolean(),
});

export const SessionSchema = z.object({
  id: IdSchema,
  device: z.string().nullable(),
  createdAt: DateTimeSchema,
  lastActiveAt: DateTimeSchema,
  current: z.boolean(),
});
export const SessionListSchema = paginated(SessionSchema);

export const ACCOUNT_STATES = ['NOT_ACTIVATED', 'ACTIVE', 'SUSPENDED'] as const;
export const AccountSchema = z.object({
  id: IdSchema,
  person: PersonRefSchema,
  signInEmail: z.string().nullable(),
  state: z.enum(ACCOUNT_STATES),
  adminSuspendedAt: DateTimeSchema.nullable(),
  adminSuspensionReason: z.string().nullable(),
  leavingSuspended: z.boolean(),
  twoFactorEnabled: z.boolean(),
  lockedUntil: DateTimeSchema.nullable(),
});
export const AccountListSchema = paginated(AccountSchema);
export const AccountQuerySchema = ListQuerySchema.extend({
  state: z.enum(ACCOUNT_STATES).optional(),
});
export const SuspendAccountSchema = z.object({ reason: ReasonSchema }).strict();
