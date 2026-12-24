// Student records: viewing, entry, approval, proposed changes, imports and photos.

import { z } from 'zod';
import { ApiErrorSchema } from '../../shared/api-error.ts';
import {
  ListQuerySchema,
  paginated,
  queryBoolean,
} from '../../shared/pagination.ts';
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

export const STUDENT_PHOTO_MAX_BYTES = 5 * MEGABYTE;
export const STUDENT_PHOTO_MIME_TYPES = ['image/jpeg', 'image/png'] as const;
/** STU-06. A Draft may still have none; approval needs one. */
export const STUDENT_MAX_GUARDIANS = 3;
/** The documents set no limit or format for the import spreadsheet. */
export const STUDENT_IMPORT_MAX_BYTES = 5 * MEGABYTE;
export const STUDENT_IMPORT_MIME_TYPES = [
  'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
  'text/csv',
] as const;

export const STUDENT_STATES = [
  'DRAFT',
  'WAITING_FOR_APPROVAL',
  'ACTIVE',
  'LEFT',
] as const;
export const StudentStateSchema = z.enum(STUDENT_STATES);
export const StudentGenderSchema = z.enum(['MALE', 'FEMALE']);
export const StudentLocalLanguageSchema = z.enum(['SINHALA', 'TAMIL']);
export const StudentMediumSchema = z.enum(['SINHALA', 'TAMIL', 'ENGLISH']);

const todayInSchool = () =>
  new Intl.DateTimeFormat('en-CA', { timeZone: 'Asia/Colombo' }).format(
    new Date(),
  );

export const StudentBirthDateSchema = DateSchema.refine(
  (value) => value <= todayInSchool(),
  'The date of birth is in the future.',
);
export const StudentAdmissionNumberSchema = text(40);

export const StudentGuardianSchema = z.object({
  name: z.string(),
  phone: z.string(),
  relationship: z.string(),
  isMainContact: z.boolean(),
});

export const StudentGuardiansInputSchema = z
  .array(
    z
      .object({
        name: NameSchema,
        phone: PhoneSchema,
        relationship: text(60),
        isMainContact: z.boolean(),
      })
      .strict(),
  )
  .max(STUDENT_MAX_GUARDIANS)
  .refine(
    (list) =>
      list.length === 0 || list.filter((g) => g.isMainContact).length === 1,
    'Mark exactly one main contact.',
  );

export const StudentClassRefSchema = z.object({
  id: IdSchema,
  name: z.string(),
  gradeId: IdSchema,
  gradeName: z.string(),
  streamName: z.string().nullable(),
  academicYearId: IdSchema,
});

export const StudentActorSchema = z.object({
  accountId: IdSchema,
  name: z.string(),
});

// ───── Viewing ─────

export const StudentQuerySchema = ListQuerySchema.extend({
  gradeId: IdSchema.optional(),
  classId: IdSchema.optional(),
  /** Any state but ACTIVE needs students.profile.view. */
  state: z.enum([...STUDENT_STATES, 'ShortRecord']).optional(),
  missingEmail: queryBoolean.optional(),
  complete: queryBoolean.optional(),
});

export const StudentExportQuerySchema = StudentQuerySchema.omit({
  page: true,
  pageSize: true,
});

/** Name, photo and class (students.basic.view). The rest only with the full profile. */
export const StudentSummarySchema = z.object({
  id: IdSchema,
  fullName: z.string(),
  /** A short-lived address that is checked like any other request. */
  photoUrl: z.string().nullable(),
  class: StudentClassRefSchema.nullable(),
  paideonId: z.string().optional(),
  admissionNumber: z.string().optional(),
  state: StudentStateSchema.nullable().optional(),
  missingEmail: z.boolean().optional(),
  complete: z.boolean().optional(),
});
export const StudentListSchema = paginated(StudentSummarySchema);

export const StudentProfileSchema = z.object({
  personId: IdSchema,
  paideonId: z.string(),
  nameWithInitials: z.string().nullable(),
  localNameLanguage: StudentLocalLanguageSchema.nullable(),
  localName: z.string().nullable(),
  dateOfBirth: DateSchema.nullable(),
  gender: StudentGenderSchema.nullable(),
  schoolEmail: z.string().nullable(),
  homeAddress: z.string().nullable(),
  libraryCardNumber: z.string().nullable(),
  admissionNumber: z.string(),
  admissionDate: DateSchema.nullable(),
  gradeAtAdmission: z.object({ id: IdSchema, name: z.string() }).nullable(),
  medium: StudentMediumSchema.nullable(),
  guardians: z.array(StudentGuardianSchema),
  /** Null while the person has only a short borrower record. */
  state: StudentStateSchema.nullable(),
  everApproved: z.boolean(),
  version: VersionSchema,
  missingEmail: z.boolean(),
  /** Required details not yet filled in. */
  missingDetails: z.array(z.string()),
});

/** One student. `profile` is left out for a caller who may see only the basics. */
export const StudentSchema = z.object({
  id: IdSchema,
  fullName: z.string(),
  photoUrl: z.string().nullable(),
  class: StudentClassRefSchema.nullable(),
  profile: StudentProfileSchema.optional(),
});

// ───── Entry ─────

export const CreateStudentSchema = z
  .object({
    fullName: text(200),
    admissionNumber: StudentAdmissionNumberSchema,
    classId: IdSchema,
    nameWithInitials: text(120).optional(),
    localNameLanguage: StudentLocalLanguageSchema.optional(),
    localName: text(200).optional(),
    dateOfBirth: StudentBirthDateSchema.optional(),
    gender: StudentGenderSchema.optional(),
    schoolEmail: EmailSchema.optional(),
    homeAddress: text(500).optional(),
    libraryCardNumber: text(40).optional(),
    admissionDate: DateSchema.optional(),
    gradeAtAdmissionId: IdSchema.optional(),
    medium: StudentMediumSchema.optional(),
    guardians: StudentGuardiansInputSchema.optional(),
  })
  .strict()
  .refine((value) => !value.localName || Boolean(value.localNameLanguage), {
    message: 'Choose the language of the local name.',
    path: ['localNameLanguage'],
  });

/** null clears an optional detail. */
const studentPatchShape = {
  fullName: text(200).optional(),
  admissionNumber: StudentAdmissionNumberSchema.optional(),
  /** For a Draft only; an approved record changes class through a class move. */
  classId: IdSchema.optional(),
  nameWithInitials: text(120).nullable().optional(),
  localNameLanguage: StudentLocalLanguageSchema.nullable().optional(),
  localName: text(200).nullable().optional(),
  dateOfBirth: StudentBirthDateSchema.nullable().optional(),
  gender: StudentGenderSchema.nullable().optional(),
  schoolEmail: EmailSchema.nullable().optional(),
  homeAddress: text(500).nullable().optional(),
  libraryCardNumber: text(40).nullable().optional(),
  admissionDate: DateSchema.nullable().optional(),
  gradeAtAdmissionId: IdSchema.nullable().optional(),
  medium: StudentMediumSchema.nullable().optional(),
  guardians: StudentGuardiansInputSchema.optional(),
};

export const UpdateStudentSchema = z
  .object({ ...studentPatchShape, version: VersionSchema })
  .strict()
  .refine((value) => Object.keys(value).length > 1, 'Nothing to change.')
  .refine((value) => !(value.localName && value.localNameLanguage === null), {
    message: 'Choose the language of the local name.',
    path: ['localNameLanguage'],
  });

export const CreateStudentResultSchema = z.object({
  record: StudentSchema,
  completedShortRecord: z.boolean(),
  /** STU-08: the same name and date of birth. */
  duplicateWarnings: z.array(
    z.object({
      studentId: IdSchema,
      fullName: z.string(),
      dateOfBirth: DateSchema,
    }),
  ),
});

/** Multipart fields arrive as text. */
export const StudentPhotoSchema = z
  .object({ version: z.coerce.number().int().min(1) })
  .strict();

// ───── Approval ─────

export const StudentVersionSchema = z
  .object({ version: VersionSchema })
  .strict();

export const StudentBulkSchema = z
  .object({
    students: z
      .array(z.object({ studentId: IdSchema, version: VersionSchema }).strict())
      .min(1),
  })
  .strict()
  .refine(
    (value) =>
      new Set(value.students.map((s) => s.studentId)).size ===
      value.students.length,
    {
      message: 'A student is listed twice.',
      path: ['students'],
    },
  );

export const StudentBulkResultSchema = z.object({
  results: z.array(
    z.object({
      studentId: IdSchema,
      ok: z.boolean(),
      error: ApiErrorSchema.optional(),
    }),
  ),
});

export const StudentRejectSchema = z.object({ reason: ReasonSchema }).strict();

export const StudentApprovalListSchema = paginated(
  z.object({
    studentId: IdSchema,
    fullName: z.string(),
    admissionNumber: z.string(),
    class: StudentClassRefSchema.nullable(),
    submittedBy: StudentActorSchema,
    submittedAt: DateTimeSchema,
    version: VersionSchema,
    isReturn: z.boolean(),
    /** False for someone who created or edited the record. */
    canApprove: z.boolean(),
  }),
);

export const STUDENT_CHANGE_STATUSES = [
  'WAITING',
  'APPROVED',
  'REJECTED',
  'OUT_OF_DATE',
] as const;

export const StudentChangesSchema = z.object({
  ...studentPatchShape,
  photoUrl: z.string().optional(),
});

export const StudentChangeRequestSchema = z.object({
  id: IdSchema,
  studentId: IdSchema,
  studentName: z.string(),
  changes: StudentChangesSchema,
  baseVersion: VersionSchema,
  status: z.enum(STUDENT_CHANGE_STATUSES),
  requestedBy: StudentActorSchema,
  requestedAt: DateTimeSchema,
  decidedBy: StudentActorSchema.nullable(),
  decidedAt: DateTimeSchema.nullable(),
  reason: z.string().nullable(),
});
export const StudentChangeRequestQuerySchema = ListQuerySchema.extend({
  status: z.enum(STUDENT_CHANGE_STATUSES).optional(),
});
export const StudentChangeRequestListSchema = paginated(
  StudentChangeRequestSchema,
);

/** 200 with the saved record, or 202 with the change request that now waits. */
export const StudentSaveResultSchema = z.union([
  StudentSchema,
  StudentChangeRequestSchema,
]);

// ───── Imports and photo batches ─────

const studentImportHead = {
  id: IdSchema,
  status: z.enum(['CHECKED', 'CONFIRMED']),
  /** An unconfirmed upload is removed after this time. */
  expiresAt: DateTimeSchema,
};

export const StudentImportSchema = z.object({
  ...studentImportHead,
  rows: z.array(
    z.object({
      row: z.number().int().min(1),
      fullName: z.string().nullable(),
      admissionNumber: z.string().nullable(),
      valid: z.boolean(),
      completesShortRecord: z.boolean(),
      /** The record matched, or created on confirmation. */
      studentId: IdSchema.nullable(),
      errors: z.array(
        z.object({ field: z.string().optional(), message: z.string() }),
      ),
      warnings: z.array(z.string()),
    }),
  ),
});

export const StudentPhotoBatchSchema = z.object({
  ...studentImportHead,
  matched: z.array(
    z.object({
      itemId: IdSchema,
      fileName: z.string(),
      studentId: IdSchema,
      fullName: z.string(),
      admissionNumber: z.string(),
      previewUrl: z.string(),
    }),
  ),
  unused: z.array(z.object({ fileName: z.string(), reason: z.string() })),
});

/** The crop of each photo, in pixels of the uploaded image. */
export const ConfirmStudentPhotoBatchSchema = z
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

export const StudentPhotoBatchResultSchema = z.object({
  id: IdSchema,
  results: z.array(
    z.object({
      itemId: IdSchema,
      studentId: IdSchema,
      /** A record waiting for approval is left unchanged. */
      outcome: z.enum(['APPLIED', 'CHANGE_REQUESTED', 'UNCHANGED']),
      error: ApiErrorSchema.optional(),
    }),
  ),
});
