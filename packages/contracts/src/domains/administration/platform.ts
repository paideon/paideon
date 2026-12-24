// Platform: schools, exports, deletions, platform admins, holidays, notices.

import { z } from 'zod';
import {
  ColourSchema,
  DateSchema,
  DateTimeSchema,
  EmailSchema,
  IdSchema,
  LongTextSchema,
  NameSchema,
  PhoneSchema,
  ReasonSchema,
  TitleSchema,
  text,
} from '../../shared/primitives.ts';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import { StaffRecordInputSchema } from '../staff/index.ts';

export const SCHOOL_STATUSES = ['ACTIVE', 'SUSPENDED'] as const;
export const SchoolStatusSchema = z.enum(SCHOOL_STATUSES);
export const LocalLanguageSchema = z.enum(['SINHALA', 'TAMIL']);

export const SchoolCodeSchema = z
  .string()
  .trim()
  .regex(/^[A-Za-z]{3,8}$/, 'Use 3 to 8 English letters.')
  .transform((value) => value.toUpperCase());

export const DEFAULT_STORAGE_LIMIT_GB = 20;
export const STORAGE_WARNING_PERCENT = 90;
export const SCHOOL_DELETION_WAIT_DAYS = 30;

const profileFields = {
  name: NameSchema,
  localNameLanguage: LocalLanguageSchema.nullish(),
  localName: NameSchema.nullish(),
  address: text(500).nullish(),
  phone: PhoneSchema.nullish(),
  email: EmailSchema.nullish(),
  brandColour: ColourSchema.nullish(),
};

const needsLanguage = (value: {
  localName?: string | null;
  localNameLanguage?: string | null;
}) => !value.localName || Boolean(value.localNameLanguage);
const languageMessage = {
  message: 'Choose the language of the local name.',
  path: ['localNameLanguage'],
};

export const SchoolProfileSchema = z.object({
  id: IdSchema,
  code: z.string(),
  name: z.string(),
  localNameLanguage: LocalLanguageSchema.nullable(),
  localName: z.string().nullable(),
  logoUrl: z.string().nullable(),
  address: z.string().nullable(),
  phone: z.string().nullable(),
  email: z.string().nullable(),
  brandColour: z.string().nullable(),
});

export const PlatformSchoolSchema = SchoolProfileSchema.extend({
  status: SchoolStatusSchema,
  suspendedAt: DateTimeSchema.nullable(),
  suspensionReason: z.string().nullable(),
  storageLimitGb: z.number().int().positive(),
  createdAt: DateTimeSchema,
});

export const PlatformSchoolQuerySchema = ListQuerySchema.extend({
  status: SchoolStatusSchema.optional(),
});
export const PlatformSchoolListSchema = paginated(PlatformSchoolSchema);

export const CreateSchoolSchema = z
  .object({
    code: SchoolCodeSchema,
    ...profileFields,
    /** Two complete staff records, Active without approval (ADM-04). */
    administrators: z.array(StaffRecordInputSchema).length(2),
  })
  .strict()
  .refine(needsLanguage, languageMessage);

export const UpdateSchoolProfileSchema = z
  .object(profileFields)
  .partial()
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');

export const SuspendSchoolSchema = z.object({ reason: ReasonSchema }).strict();

export const SchoolExportSchema = z.object({
  id: IdSchema,
  schoolId: IdSchema,
  status: z.enum(['PREPARING', 'READY', 'FAILED']),
  /** Present while the file is kept. It is removed after a short time. */
  downloadUrl: z.string().nullable(),
  requestedAt: DateTimeSchema,
  readyAt: DateTimeSchema.nullable(),
});

export const SchoolDeletionSchema = z.object({
  id: IdSchema,
  schoolId: IdSchema,
  schoolCode: z.string(),
  schoolName: z.string(),
  requestDate: DateSchema,
  exportId: IdSchema,
  scheduledById: IdSchema,
  scheduledAt: DateTimeSchema,
  /** The earliest time it may be carried out. */
  dueAt: DateTimeSchema,
  status: z.enum(['WAITING', 'CANCELLED', 'DONE']),
  deletedById: IdSchema.nullable(),
  deletedAt: DateTimeSchema.nullable(),
});
export const SchoolDeletionListSchema = paginated(SchoolDeletionSchema);
export const ScheduleDeletionSchema = z
  .object({ requestDate: DateSchema, exportId: IdSchema })
  .strict();
export const PerformDeletionSchema = z
  .object({ schoolCode: SchoolCodeSchema })
  .strict();

export const PlatformAdminSchema = z.object({
  id: IdSchema,
  name: z.string(),
  email: z.string(),
  state: z.enum(['NOT_ACTIVATED', 'ACTIVE', 'DEACTIVATED']),
  createdAt: DateTimeSchema,
});
export const PlatformAdminListSchema = paginated(PlatformAdminSchema).extend({
  /** True when only one platform admin is active (ADM-32). */
  onlyOneActive: z.boolean(),
});
export const CreatePlatformAdminSchema = z
  .object({ name: NameSchema, email: EmailSchema })
  .strict();

export const PlatformActivityEntrySchema = z.object({
  id: IdSchema,
  time: DateTimeSchema,
  /** null for the server command. */
  platformAdmin: z.object({ id: IdSchema, name: z.string() }).nullable(),
  action: z.string(),
  subjectAccountId: IdSchema.nullable(),
  schoolId: IdSchema.nullable(),
  details: z.string().nullable(),
});
export const PlatformActivityListSchema = paginated(
  PlatformActivityEntrySchema,
);
export const PlatformActivityQuerySchema = ListQuerySchema.extend({
  from: DateSchema.optional(),
  to: DateSchema.optional(),
  adminId: IdSchema.optional(),
  schoolId: IdSchema.optional(),
});

export const NationalHolidaySchema = z.object({
  id: IdSchema,
  date: DateSchema,
  name: z.string(),
  published: z.object({ date: DateSchema, name: z.string() }).nullable(),
  removed: z.boolean(),
});
export const HolidayListSchema = z.object({
  year: z.number().int(),
  holidays: z.array(NationalHolidaySchema),
  hasUnpublishedChanges: z.boolean(),
});
export const HolidayListsSchema = z.object({
  items: z.array(HolidayListSchema),
});
/** The whole list of a year; an entry left out is removed. */
export const SaveHolidayListSchema = z
  .array(
    z
      .object({ id: IdSchema.optional(), date: DateSchema, name: NameSchema })
      .strict(),
  )
  .max(100);

export const PLATFORM_NOTICE_AUDIENCES = [
  'administrators',
  'everyone',
] as const;
export const PlatformNoticeSchema = z.object({
  id: IdSchema,
  title: z.string(),
  text: z.string(),
  /** null means every school. */
  schoolIds: z.array(IdSchema).nullable(),
  audience: z.enum(PLATFORM_NOTICE_AUDIENCES),
  startsAt: DateTimeSchema,
  endsAt: DateTimeSchema,
  state: z.enum(['POSTED', 'WITHDRAWN']),
  postedById: IdSchema,
});
export const PlatformNoticeListSchema = paginated(PlatformNoticeSchema);
export const CreatePlatformNoticeSchema = z
  .object({
    title: TitleSchema,
    text: LongTextSchema,
    schoolIds: z.array(IdSchema).min(1).optional(),
    audience: z.enum(PLATFORM_NOTICE_AUDIENCES),
    startsAt: DateTimeSchema,
    endsAt: DateTimeSchema,
  })
  .strict()
  .refine((value) => Date.parse(value.endsAt) > Date.parse(value.startsAt), {
    message: 'The end must be after the start.',
    path: ['endsAt'],
  });

/** Counts and school names only; no person's name (ADM-36). */
export const PlatformDashboardSchema = z.object({
  generatedAt: DateTimeSchema,
  schools: z.object({
    total: z.number().int(),
    active: z.number().int(),
    suspended: z.number().int(),
    waitingForDeletion: z.number().int(),
  }),
  bySchool: z.array(
    z.object({
      schoolId: IdSchema,
      name: z.string(),
      accounts: z.object({
        active: z.number().int(),
        suspended: z.number().int(),
        notActivated: z.number().int(),
      }),
      storageUsedBytes: z.number().int().nonnegative(),
      storageLimitGb: z.number().int(),
    }),
  ),
  /** The last 30 days. */
  days: z.array(
    z.object({
      date: DateSchema,
      errors: z.number().int(),
      failedJobs: z.number().int(),
    }),
  ),
});

export const SchoolStorageSchema = z.object({
  usedBytes: z.number().int().nonnegative(),
  limitGb: z.number().int().positive(),
  warning: z.boolean(),
});
export const SetStorageLimitSchema = z
  .object({ limitGb: z.number().int().min(1).max(100000) })
  .strict();
