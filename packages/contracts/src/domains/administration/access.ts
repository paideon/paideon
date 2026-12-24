// Grants, presets, access review and the activity log.

import { z } from 'zod';
import { SCOPE_KINDS } from '../../access/types.ts';
import {
  DateSchema,
  DateTimeSchema,
  IdSchema,
  NameSchema,
  PersonRefSchema,
} from '../../shared/primitives.ts';
import {
  ListQuerySchema,
  paginated,
  queryBoolean,
} from '../../shared/pagination.ts';

export const ScopeKindSchema = z.enum(SCOPE_KINDS);
export const GRANT_SOURCES = ['SINGLE', 'PRESET', 'ASSIGNMENT'] as const;

export const CapabilityListSchema = z.object({
  items: z.array(
    z.object({
      capability: z.string(),
      description: z.string(),
      sensitive: z.boolean(),
    }),
  ),
});

export const GrantSchema = z.object({
  id: IdSchema.nullable(), // null for access from an automatic preset
  person: PersonRefSchema,
  capability: z.string(),
  scopeKind: ScopeKindSchema,
  scopeTargetId: IdSchema.nullable(),
  scopeTargetName: z.string().nullable(),
  scopeSubjectId: IdSchema.nullable(),
  scopeGradeIds: z.array(IdSchema),
  endDate: DateSchema.nullable(),
  source: z.enum([...GRANT_SOURCES, 'AUTOMATIC']),
  presetId: IdSchema.nullable(),
  assignmentId: IdSchema.nullable(),
});

export const GrantQuerySchema = ListQuerySchema.extend({
  personId: IdSchema.optional(),
  capability: z.string().optional(),
  includeEnded: queryBoolean.optional(),
});
export const GrantListSchema = paginated(GrantSchema).extend({
  /** True when the school has only one administrator (ADM-25). */
  onlyOneAdministrator: z.boolean(),
});

const needsTarget = (kind: string) =>
  kind !== 'SCHOOL' && kind !== 'OWN_RECORD';

export const CreateGrantSchema = z
  .object({
    personId: IdSchema,
    capability: z.string().min(1),
    scopeKind: ScopeKindSchema,
    scopeTargetId: IdSchema.optional(),
    /** Limits a CLASS scope to one subject (ADM-27). */
    scopeSubjectId: IdSchema.optional(),
    /** Limits a SUBJECT scope to these grades (ADM-27). */
    scopeGradeIds: z.array(IdSchema).optional(),
    endDate: DateSchema.optional(),
  })
  .strict()
  .refine(
    (value) => needsTarget(value.scopeKind) === Boolean(value.scopeTargetId),
    {
      message: 'Choose what the scope covers.',
      path: ['scopeTargetId'],
    },
  )
  .refine((value) => !value.scopeSubjectId || value.scopeKind === 'CLASS', {
    message: 'Only a class scope can be limited to a subject.',
    path: ['scopeSubjectId'],
  })
  .refine(
    (value) => !value.scopeGradeIds?.length || value.scopeKind === 'SUBJECT',
    {
      message: 'Only a subject scope can be limited to grades.',
      path: ['scopeGradeIds'],
    },
  );

export const HolderListSchema = paginated(
  z.object({ person: PersonRefSchema, grants: z.array(GrantSchema) }),
);
/** What a person can do, and why (ADM-28). */
export const PersonAccessSchema = z.object({
  person: PersonRefSchema,
  grants: z.array(GrantSchema),
  twoFactorRequired: z.boolean(),
});

export const PresetItemSchema = z
  .object({ capability: z.string().min(1), scopeKind: ScopeKindSchema })
  .strict();
export const PresetSchema = z.object({
  id: IdSchema,
  key: z.string().nullable(),
  name: z.string(),
  providedByPaideon: z.boolean(),
  items: z.array(PresetItemSchema),
  requiresTwoFactor: z.boolean(),
  archived: z.boolean(),
});
export const PresetListSchema = z.object({
  items: z.array(PresetSchema),
  assignmentPresets: z.object({
    classTeacherPresetId: IdSchema,
    subjectTeacherPresetId: IdSchema,
    sectionHeadPresetId: IdSchema,
  }),
});
export const CopyPresetSchema = z
  .object({ fromPresetId: IdSchema, name: NameSchema })
  .strict();
export const UpdatePresetSchema = z
  .object({
    name: NameSchema,
    items: z.array(PresetItemSchema),
    requiresTwoFactor: z.boolean(),
    archived: z.boolean(),
  })
  .partial()
  .strict();
export const ApplyPresetSchema = z
  .array(
    z
      .object({
        personId: IdSchema,
        scopeTargetId: IdSchema.optional(),
        endDate: DateSchema.optional(),
      })
      .strict(),
  )
  .min(1)
  .max(500);
export const AssignmentPresetsSchema = z
  .object({
    classTeacherPresetId: IdSchema,
    subjectTeacherPresetId: IdSchema,
    sectionHeadPresetId: IdSchema,
  })
  .strict();

export const ActivityEntrySchema = z.object({
  id: IdSchema,
  time: DateTimeSchema,
  actor: z.object({ accountId: IdSchema, name: z.string() }).nullable(),
  actorKind: z.enum(['SCHOOL_USER', 'PLATFORM_ADMIN', 'SYSTEM']),
  action: z.string(),
  recordKind: z.string().nullable(),
  recordId: IdSchema.nullable(),
  /** Hidden when the entry is restricted and the reader cannot see the record (ADM-30). */
  details: z.string().nullable(),
  restricted: z.boolean(),
});
export const ActivityListSchema = paginated(ActivityEntrySchema);
export const ActivityQuerySchema = ListQuerySchema.extend({
  from: DateSchema.optional(),
  to: DateSchema.optional(),
  personId: IdSchema.optional(),
  action: z.string().optional(),
  recordKind: z.string().optional(),
  recordId: IdSchema.optional(),
});
