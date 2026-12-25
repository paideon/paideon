// Values every module sends and receives (API conventions).

import { z } from 'zod';

export const IdSchema = z.string().uuid();

/** A calendar date, YYYY-MM-DD, in the school's local time. */
export const DateSchema = z
  .string()
  .regex(/^\d{4}-\d{2}-\d{2}$/, 'Use a date like 2026-01-31.')
  .refine((value) => {
    const date = new Date(`${value}T00:00:00Z`);
    return (
      !Number.isNaN(date.getTime()) && date.toISOString().startsWith(value)
    );
  }, 'That date does not exist.');

/** ISO 8601 with an offset. */
export const DateTimeSchema = z.string().datetime({ offset: true });

/** A time of day in the school's local time, HH:MM (24 hour). */
export const TimeSchema = z
  .string()
  .regex(/^([01]\d|2[0-3]):[0-5]\d$/, 'Use a time like 07:30.');

/** Sri Lankan rupees and cents, kept exactly, as text (FIN-01). */
export const MoneySchema = z
  .string()
  .regex(/^(0|[1-9]\d{0,11})(\.\d{1,2})?$/, 'Enter an amount like 1500.00.');

/** A money figure that may be below zero, such as a balance. */
export const SignedMoneySchema = z
  .string()
  .regex(/^-?(0|[1-9]\d{0,13})(\.\d{1,2})?$/);

export const PositiveMoneySchema = MoneySchema.refine(
  (value) => Number(value) > 0,
  'The amount must be more than zero.',
);

/** Required text, trimmed. */
export const text = (max: number) => z.string().trim().min(1).max(max);

export const NameSchema = text(120);
export const TitleSchema = text(200);
export const LongTextSchema = text(5000);
/** The reason a change was made; kept in history. */
export const ReasonSchema = text(500);

export const EmailSchema = z.string().trim().toLowerCase().email().max(254);
export const PhoneSchema = z
  .string()
  .trim()
  .regex(/^\+?[0-9][0-9 -]{6,19}$/, 'Enter a phone number.');
export const ColourSchema = z.string().regex(/^#[0-9A-Fa-f]{6}$/);
export const YearNumberSchema = z.coerce.number().int().min(2000).max(2200);
/** Sent back with a change so that nobody overwrites another unnoticed. */
export const VersionSchema = z.number().int().min(1);

/** A short reference to any named record. */
export const NamedRefSchema = z.object({ id: IdSchema, name: z.string() });

/** The basic details of a person, safe to show wherever a name is allowed. */
export const PersonRefSchema = z.object({
  personId: IdSchema,
  paideonId: z.string(),
  name: z.string(),
});

/** A stored file. It is downloaded only through a request that checks access. */
export const FileRefSchema = z.object({
  id: IdSchema,
  name: z.string(),
  contentType: z.string(),
  sizeBytes: z.number().int().nonnegative(),
});

export type NamedRef = z.infer<typeof NamedRefSchema>;
export type PersonRef = z.infer<typeof PersonRefSchema>;
export type FileRef = z.infer<typeof FileRefSchema>;

export const MEGABYTE = 1024 * 1024;
