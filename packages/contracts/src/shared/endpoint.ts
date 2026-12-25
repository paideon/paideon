// An endpoint described as data, so the API and the portal share one list of
// paths, capabilities and shapes.

import type { z } from 'zod';
import type { Capability } from '../access/capabilities.ts';

export type HttpMethod = 'GET' | 'POST' | 'PUT' | 'PATCH' | 'DELETE';

export interface Endpoint {
  readonly method: HttpMethod;
  /** As written in the documents, such as "/school/grades/{gradeId}". */
  readonly path: string;
  /** Holding any one of these is enough. Empty only when `open` is set. */
  readonly capabilities: readonly Capability[];
  /** No sign-in needed. */
  readonly open?: boolean;
  readonly query?: z.ZodTypeAny;
  readonly body?: z.ZodTypeAny;
  /** The request is multipart, with `body` sent as fields beside the file(s). */
  readonly upload?: {
    readonly field: string;
    readonly maxBytes: number;
    readonly mimeTypes: readonly string[];
    readonly multiple?: boolean;
  };
  /** JSON returned on success. null means no content, or a file when `download` is set. */
  readonly response: z.ZodTypeAny | null;
  readonly download?: boolean;
  /** Needs an Idempotency-Key header. */
  readonly idempotent?: boolean;
}

export function endpoint<const T extends Endpoint>(definition: T): T {
  return definition;
}
