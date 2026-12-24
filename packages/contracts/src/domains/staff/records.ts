// Teacher and staff records: viewing, entry, approval, proposed changes,
// imports, photos and type changes.

import { z } from 'zod';
import { ApiErrorSchema } from '../../shared/api-error.ts';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  EmailSchema,
  IdSchema,
  MEGABYTE,
  NameSchema,
  PhoneSchema,
  ReasonSchema,
  VersionSchema,
  text,
} from '../../shared/primitives.ts';

/** STA-23, STU-23. */
export const STAFF_PHOTO_MAX_BYTES = 5 * MEGABYTE;
export const STAFF_PHOTO_MIME_TYPES = ['image/jpeg', 'image/png'] as const;
/** The documents set no limit or format for the import spreadsheet. */
export const STAFF_IMPORT_MAX_BYTES = 5 * MEGABYTE;
export const STAFF_IMPORT_MIME_TYPES = [
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  'text/csv',
] as const;
/** STA-10: what each school's list starts with. */
export const STAFF_DEFAULT_EMPLOYMENT_TYPES = [
  'Permanent',
  'Temporary',
  'Trainee',
  'Visiting',
] as const;

export const STAFF_TYPES = ['TEACHER', 'STAFF'] as const;
export const StaffTypeSchema = z.enum(STAFF_TYPES);
export const STAFF_STATES = [
  'DRAFT',
  'WAITING_FOR_APPROVAL',
  'ACTIVE',
  'LEFT',
] as const;
export const StaffStateSchema = z.enum(STAFF_STATES);
export const StaffGenderSchema = z.enum(['MALE', 'FEMALE']);
export const StaffLocalLanguageSchema = z.enum(['SINHALA', 'TAMIL']);

const staffTodayInSchool = () =>
  new Intl.DateTimeFormat('en-CA', { timeZone: 'Asia/Colombo' }).format(
    new Date(),
  );

/** A date that is today or earlier in the school's time. */
export const StaffPastDateSchema = DateSchema.refine(
  (value) => value <= staffTodayInSchool(),
  'The date is in the future.',
);
export const StaffEmployeeIdSchema = text(40);
export const StaffJobTitleSchema = text(120);

export const StaffActorSchema = z.object({
  accountId: IdSchema,
  name: z.string(),
});

/** STA-04: a contact has all three, or there is none. */
const STAFF_CONTACT_FIELDS = [
  'emergencyContactName',
  'emergencyContactPhone',
  'emergencyContactRelationship',
] as const;
type StaffContactInput = Partial<
  Record<(typeof STAFF_CONTACT_FIELDS)[number], string | null>
>;
const staffContactComplete = (value: StaffContactInput) => {
  const given = STAFF_CONTACT_FIELDS.filter(
    (field) => value[field] !== undefined,
  ).length;
  return given === 0 || given === STAFF_CONTACT_FIELDS.length;
};
const staffContactMessage = {
  message: 'Give the name, phone number and relationship.',
  path: ['emergencyContactName'],
};

const staffLocalNameGiven = (value: {
  localName?: string | null;
  localNameLanguage?: string | null;
}) => !value.localName || Boolean(value.localNameLanguage);
const staffLocalNameMessage = {
  message: 'Choose the language of the local name.',
  path: ['localNameLanguage'],
};

/** Details a Draft may still be without. */
const staffOptionalShape = {
  nameWithInitials: text(120).optional(),
  localNameLanguage: StaffLocalLanguageSchema.optional(),
  localName: text(200).optional(),
  dateOfBirth: StaffPastDateSchema.optional(),
  gender: StaffGenderSchema.optional(),
  schoolEmail: EmailSchema.optional(),
  homeAddress: text(500).optional(),
  libraryCardNumber: text(40).optional(),
  dateJoined: DateSchema.optional(),
  employmentTypeId: IdSchema.optional(),
  phone: PhoneSchema.optional(),
  emergencyContactName: NameSchema.optional(),
  emergencyContactPhone: PhoneSchema.optional(),
  emergencyContactRelationship: text(60).optional(),
};

// ───── The first two administrators (ADM-04) ─────

/**
 * The photo inside a JSON request: POST /platform/schools is not multipart, and
 * these records start as Active, so they must be complete (STA-03).
 */
export const StaffInlinePhotoSchema = z
  .object({
    contentType: z.enum(STAFF_PHOTO_MIME_TYPES),
    data: z
      .string()
      .base64()
      .min(4)
      .max(Math.ceil(STAFF_PHOTO_MAX_BYTES / 3) * 4),
  })
  .strict();

/** A complete teacher or staff record, sent when a school is created. */
export const StaffRecordInputSchema = z
  .object({
    ...staffOptionalShape,
    fullName: text(200),
    nameWithInitials: text(120),
    dateOfBirth: StaffPastDateSchema,
    gender: StaffGenderSchema,
    photo: StaffInlinePhotoSchema,
    schoolEmail: EmailSchema,
    employeeId: StaffEmployeeIdSchema,
    dateJoined: DateSchema,
    type: StaffTypeSchema,
    jobTitle: StaffJobTitleSchema,
    /** By name: the school's list is created together with the school. */
    employmentType: z.enum(STAFF_DEFAULT_EMPLOYMENT_TYPES),
    phone: PhoneSchema,
  })
  .omit({ employmentTypeId: true })
  .strict()
  .refine(staffLocalNameGiven, staffLocalNameMessage)
  .refine(staffContactComplete, staffContactMessage);

// ───── Viewing ─────

export const StaffQuerySchema = ListQuerySchema.extend({
  type: StaffTypeSchema.optional(),
  /** Any state but ACTIVE needs staff.profile.view or, for Drafts, staff.entry. */
  state: z.enum([...STAFF_STATES, 'ShortRecord']).optional(),
  sectionId: IdSchema.optional(),
  jobTitle: z.string().trim().max(120).optional(),
});

export const StaffExportQuerySchema = StaffQuerySchema.omit({
  page: true,
  pageSize: true,
});

/** The directory part (STA-27). The optional fields need more access. */
export const StaffSummarySchema = z.object({
  id: IdSchema,
  fullName: z.string(),
  /** A short-lived address that is checked like any other request. */
  photoUrl: z.string().nullable(),
  jobTitle: z.string(),
  schoolEmail: z.string().nullable(),
  phone: z.string().nullable().optional(),
  paideonId: z.string().optional(),
  employeeId: z.string().optional(),
  type: StaffTypeSchema.optional(),
  state: StaffStateSchema.nullable().optional(),
});
export const StaffListSchema = paginated(StaffSummarySchema);

export const StaffProfileSchema = z.object({
  personId: IdSchema,
  paideonId: z.string(),
  type: StaffTypeSchema,
  nameWithInitials: z.string().nullable(),
  localNameLanguage: StaffLocalLanguageSchema.nullable(),
  localName: z.string().nullable(),
  dateOfBirth: DateSchema.nullable(),
  gender: StaffGenderSchema.nullable(),
  homeAddress: z.string().nullable(),
  libraryCardNumber: z.string().nullable(),
  employeeId: z.string(),
  dateJoined: DateSchema.nullable(),
  employmentType: z.object({ id: IdSchema, name: z.string() }).nullable(),
  emergencyContactName: z.string().nullable(),
  emergencyContactPhone: z.string().nullable(),
  emergencyContactRelationship: z.string().nullable(),
  /** Null while the person has only a short borrower record. */
  state: StaffStateSchema.nullable(),
  everApproved: z.boolean(),
  version: VersionSchema,
  /** Required details not yet filled in. */
  missingDetails: z.array(z.string()),
});

/** One person, showing only the parts the caller may see. */
export const StaffSchema = z.object({
  id: IdSchema,
  fullName: z.string(),
  photoUrl: z.string().nullable(),
  jobTitle: z.string(),
  schoolEmail: z.string().nullable(),
  /** Left out without staff.contact.view, the full profile or your own record. */
  phone: z.string().nullable().optional(),
  profile: StaffProfileSchema.optional(),
});

/** STA-32: names and photos only. */
export const StaffMyTeacherListSchema = paginated(
  z.object({ fullName: z.string(), photoUrl: z.string().nullable() }),
);

// ───── Entry ─────

export const CreateStaffSchema = z
  .object({
    ...staffOptionalShape,
    fullName: text(200),
    employeeId: StaffEmployeeIdSchema,
    type: StaffTypeSchema,
    jobTitle: StaffJobTitleSchema,
  })
  .strict()
  .refine(staffLocalNameGiven, staffLocalNameMessage)
  .refine(staffContactComplete, staffContactMessage);

/** null clears a detail. The type is changed separately. */
const staffPatchShape = {
  fullName: text(200).optional(),
  employeeId: StaffEmployeeIdSchema.optional(),
  jobTitle: StaffJobTitleSchema.optional(),
  nameWithInitials: text(120).nullable().optional(),
  localNameLanguage: StaffLocalLanguageSchema.nullable().optional(),
  localName: text(200).nullable().optional(),
  dateOfBirth: StaffPastDateSchema.nullable().optional(),
  gender: StaffGenderSchema.nullable().optional(),
  schoolEmail: EmailSchema.nullable().optional(),
  homeAddress: text(500).nullable().optional(),
  libraryCardNumber: text(40).nullable().optional(),
  dateJoined: DateSchema.nullable().optional(),
  employmentTypeId: IdSchema.nullable().optional(),
  phone: PhoneSchema.nullable().optional(),
  emergencyContactName: NameSchema.nullable().optional(),
  emergencyContactPhone: PhoneSchema.nullable().optional(),
  emergencyContactRelationship: text(60).nullable().optional(),
};

export const UpdateStaffSchema = z
  .object({ ...staffPatchShape, version: VersionSchema })
  .strict()
  .refine((value) => Object.keys(value).length > 1, 'Nothing to change.')
  .refine(
    (value) => !(value.localName && value.localNameLanguage === null),
    staffLocalNameMessage,
  )
  // One part may be corrected; a contact is removed only as a whole.
  .refine(
    (value) =>
      STAFF_CONTACT_FIELDS.every((field) => value[field] !== null) ||
      STAFF_CONTACT_FIELDS.every((field) => value[field] === null),
    staffContactMessage,
  );

export const CreateStaffResultSchema = z.object({
  record: StaffSchema,
  completedShortRecord: z.boolean(),
  /** STA-09: the same name and date of birth. */
  duplicateWarnings: z.array(
    z.object({
      staffId: IdSchema,
      fullName: z.string(),
      dateOfBirth: DateSchema,
    }),
  ),
});

/** Multipart fields arrive as text. */
export const StaffPhotoSchema = z
  .object({ version: z.coerce.number().int().min(1) })
  .strict();

export const ChangeStaffTypeSchema = z
  .object({
    type: StaffTypeSchema,
    reason: ReasonSchema,
    version: VersionSchema,
  })
  .strict();

// ───── Approval ─────

export const StaffVersionSchema = z.object({ version: VersionSchema }).strict();

export const StaffBulkSchema = z
  .object({
    staff: z
      .array(z.object({ staffId: IdSchema, version: VersionSchema }).strict())
      .min(1),
  })
  .strict()
  .refine(
    (value) =>
      new Set(value.staff.map((s) => s.staffId)).size === value.staff.length,
    {
      message: 'A person is listed twice.',
      path: ['staff'],
    },
  );

export const StaffBulkResultSchema = z.object({
  results: z.array(
    z.object({
      staffId: IdSchema,
      ok: z.boolean(),
      error: ApiErrorSchema.optional(),
    }),
  ),
});

export const StaffRejectSchema = z.object({ reason: ReasonSchema }).strict();

export const StaffApprovalListSchema = paginated(
  z.object({
    staffId: IdSchema,
    fullName: z.string(),
    employeeId: z.string(),
    type: StaffTypeSchema,
    jobTitle: z.string(),
    submittedBy: StaffActorSchema,
    submittedAt: DateTimeSchema,
    version: VersionSchema,
    isReturn: z.boolean(),
    /** False for someone who created or edited the record, and on your own. */
    canApprove: z.boolean(),
  }),
);

export const STAFF_CHANGE_STATUSES = [
  'WAITING',
  'APPROVED',
  'REJECTED',
  'OUT_OF_DATE',
] as const;

export const StaffChangesSchema = z.object({
  ...staffPatchShape,
  photoUrl: z.string().optional(),
});

export const StaffChangeRequestSchema = z.object({
  id: IdSchema,
  staffId: IdSchema,
  staffName: z.string(),
  changes: StaffChangesSchema,
  baseVersion: VersionSchema,
  status: z.enum(STAFF_CHANGE_STATUSES),
  requestedBy: StaffActorSchema,
  requestedAt: DateTimeSchema,
  decidedBy: StaffActorSchema.nullable(),
  decidedAt: DateTimeSchema.nullable(),
  reason: z.string().nullable(),
});
export const StaffChangeRequestQuerySchema = ListQuerySchema.extend({
  status: z.enum(STAFF_CHANGE_STATUSES).optional(),
});
export const StaffChangeRequestListSchema = paginated(StaffChangeRequestSchema);

/** 200 with the saved record, or 202 with the change request that now waits. */
export const StaffSaveResultSchema = z.union([
  StaffSchema,
  StaffChangeRequestSchema,
]);

// ───── Imports and photo batches ─────

const staffImportHead = {
  id: IdSchema,
  status: z.enum(['CHECKED', 'CONFIRMED']),
  /** An unconfirmed upload is removed after this time. */
  expiresAt: DateTimeSchema,
};

export const StaffImportSchema = z.object({
  ...staffImportHead,
  rows: z.array(
    z.object({
      row: z.number().int().min(1),
      fullName: z.string().nullable(),
      employeeId: z.string().nullable(),
      valid: z.boolean(),
      completesShortRecord: z.boolean(),
      /** The record matched, or created on confirmation. */
      staffId: IdSchema.nullable(),
      errors: z.array(
        z.object({ field: z.string().optional(), message: z.string() }),
      ),
      warnings: z.array(z.string()),
    }),
  ),
});

export const StaffPhotoBatchSchema = z.object({
  ...staffImportHead,
  matched: z.array(
    z.object({
      itemId: IdSchema,
      fileName: z.string(),
      staffId: IdSchema,
      fullName: z.string(),
      employeeId: z.string(),
      previewUrl: z.string(),
    }),
  ),
  unused: z.array(z.object({ fileName: z.string(), reason: z.string() })),
});

/** The crop of each photo, in pixels of the uploaded image. */
export const ConfirmStaffPhotoBatchSchema = z
  .object({
    crops: z
      .array(
        z
          .object({
            itemId: IdSchema,
            x: z.number().int().min(0),
            y: z.number().int().min(0),
            width: z.number().int().min(1),
            height: z.number().int().min(1),
          })
          .strict(),
      )
      .min(1),
  })
  .strict();

export const StaffPhotoBatchResultSchema = z.object({
  id: IdSchema,
  results: z.array(
    z.object({
      itemId: IdSchema,
      staffId: IdSchema,
      /** A record waiting for approval, and your own, are left unchanged. */
      outcome: z.enum(['APPLIED', 'CHANGE_REQUESTED', 'UNCHANGED']),
      error: ApiErrorSchema.optional(),
    }),
  ),
});
