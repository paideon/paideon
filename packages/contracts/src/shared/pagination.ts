// Every list accepts page, pageSize, q and sort, and returns items, page,
// pageSize and total (API conventions).

import { z } from 'zod';

export const MAX_PAGE_SIZE = 100;
export const DEFAULT_PAGE_SIZE = 25;

export const ListQuerySchema = z.object({
  page: z.coerce.number().int().min(1).default(1),
  pageSize: z.coerce
    .number()
    .int()
    .min(1)
    .max(MAX_PAGE_SIZE)
    .default(DEFAULT_PAGE_SIZE),
  q: z.string().trim().max(200).optional(),
  /** A field name; a leading "-" sorts downwards. */
  sort: z
    .string()
    .regex(/^-?[a-zA-Z][a-zA-Z0-9.]*$/)
    .max(60)
    .optional(),
});

export type ListQuery = z.infer<typeof ListQuerySchema>;

export function paginated<T extends z.ZodTypeAny>(item: T) {
  return z.object({
    items: z.array(item),
    page: z.number().int().min(1),
    pageSize: z.number().int().min(1),
    total: z.number().int().nonnegative(),
  });
}

/** Query-string booleans arrive as the text "true" or "false". */
export const queryBoolean = z
  .union([z.boolean(), z.enum(['true', 'false'])])
  .transform((value) => value === true || value === 'true');
