// The error body of the API (API conventions).

import { z } from 'zod';

export const ApiErrorSchema = z.object({
  /** Stable, read by software. */
  code: z.string(),
  /** Tells a person what is wrong. */
  message: z.string(),
  /** The numbered rule that caused the refusal, such as "LIB-12". */
  rule: z.string().optional(),
  /** Field name to message. */
  fields: z.record(z.string(), z.string()).optional(),
});

export type ApiError = z.infer<typeof ApiErrorSchema>;

export const GENERAL_ERRORS = {
  INVALID_REQUEST: 400,
  NOT_SIGNED_IN: 401,
  NOT_ALLOWED: 403,
  NOT_FOUND: 404,
  TOO_MANY_ATTEMPTS: 429,
} as const;

export type GeneralErrorCode = keyof typeof GENERAL_ERRORS;

/** A module error: code to HTTP status and rule. */
export type ErrorCatalogue = Readonly<
  Record<string, { status: number; rule?: string }>
>;

/** Header carried by requests that create a loan, return, renewal, reservation or payment. */
export const IDEMPOTENCY_HEADER = 'Idempotency-Key';
export const IdempotencyKeySchema = z.string().trim().min(8).max(128);
