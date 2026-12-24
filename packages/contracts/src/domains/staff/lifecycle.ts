// History, leaving and returning, performance notes, digital IDs and settings.

import { z } from 'zod';
import { ListQuerySchema, paginated } from '../../shared/pagination.ts';
import {
  DateSchema,
  DateTimeSchema,
  FileRefSchema,
  IdSchema,
  LongTextSchema,
  MoneySchema,
  ReasonSchema,
  TitleSchema,
} from '../../shared/primitives.ts';
import { StaffAssignmentSchema, StaffLeaveRequestSchema } from './duties.ts';
import {
  StaffActorSchema,
  StaffEmployeeIdSchema,
  StaffPastDateSchema,
  StaffTypeSchema,
} from './records.ts';

export const STAFF_LEAVING_KINDS = [
  'RESIGNED',
  'RETIRED',
  'TRANSFERRED',
  'CONTRACT_ENDED',
] as const;
export const StaffLeavingKindSchema = z.enum(STAFF_LEAVING_KINDS);

export const StaffHistorySchema = z.object({
  employeeIds: z.array(
    z.object({
      number: z.string(),
      from: DateSchema,
      to: DateSchema.nullable(),
    }),
  ),
  typeChanges: z.array(
    z.object({
      from: StaffTypeSchema,
      to: StaffTypeSchema,
      reason: z.string(),
      changedBy: StaffActorSchema,
      changedAt: DateTimeSchema,
    }),
  ),
  assignments: z.array(StaffAssignmentSchema),
  leavings: z.array(
    z.object({
      id: IdSchema,
      kind: StaffLeavingKindSchema,
      date: DateSchema,
      reason: z.string(),
      fromState: z.enum(['ACTIVE', 'DRAFT', 'SHORT_BORROWER_RECORD']),
      undoneAt: DateTimeSchema.nullable(),
      undoneBy: StaffActorSchema.nullable(),
      undoReason: z.string().nullable(),
    }),
  ),
});

// ───── Leaving and returning (STA-33 to STA-39) ─────

export const StaffLeavingWarningsSchema = z.object({
  unreturnedBooks: z.array(
    z.object({ loanId: IdSchema, title: z.string(), dueDate: DateSchema }),
  ),
  unpaidFines: z.array(
    z.object({
      fineId: IdSchema,
      description: z.string(),
      amount: MoneySchema,
    }),
  ),
  /** Assignments that will end. */
  assignments: z.array(StaffAssignmentSchema),
  /** Leave that will be cancelled. */
  leave: z.array(StaffLeaveRequestSchema),
});

export const RecordStaffLeavingSchema = z
  .object({
    kind: StaffLeavingKindSchema,
    date: StaffPastDateSchema,
    reason: ReasonSchema,
  })
  .strict();
export const UndoStaffLeavingSchema = z
  .object({ reason: ReasonSchema })
  .strict();
export const ReturnStaffSchema = z
  .object({ newEmployeeId: StaffEmployeeIdSchema.optional() })
  .strict();

// ───── Performance notes (STA-60 to STA-62) ─────

const staffPerformanceContent = {
  date: DateSchema,
  title: z.string(),
  text: z.string().nullable(),
  file: FileRefSchema.nullable(),
};

export const StaffPerformanceNoteSchema = z.object({
  id: IdSchema,
  ...staffPerformanceContent,
  createdBy: StaffActorSchema,
  createdAt: DateTimeSchema,
  updatedAt: DateTimeSchema,
  earlierVersions: z.array(
    z.object({
      ...staffPerformanceContent,
      writtenBy: StaffActorSchema.nullable(),
      writtenAt: DateTimeSchema,
    }),
  ),
});
export const StaffPerformanceNoteListSchema = paginated(
  StaffPerformanceNoteSchema,
);
export const StaffPerformanceNoteQuerySchema = ListQuerySchema;

export const CreateStaffPerformanceNoteSchema = z
  .object({
    date: DateSchema,
    title: TitleSchema,
    text: LongTextSchema.optional(),
  })
  .strict();
export const UpdateStaffPerformanceNoteSchema = z
  .object({
    date: DateSchema.optional(),
    title: TitleSchema.optional(),
    text: LongTextSchema.nullable().optional(),
  })
  .strict()
  .refine((value) => Object.keys(value).length > 0, 'Nothing to change.');

// ───── Digital ID (STA-65 to STA-67) and settings ─────

export const StaffDigitalIdSchema = z.object({
  schoolName: z.string(),
  schoolLogoUrl: z.string().nullable(),
  fullName: z.string(),
  photoUrl: z.string().nullable(),
  jobTitle: z.string(),
  paideonId: z.string(),
  /** Only the Paideon ID (STA-66). */
  qrValue: z.string(),
});

export const PrintStaffIdCardsSchema = z
  .object({
    staffIds: z
      .array(IdSchema)
      .min(1)
      .refine(
        (ids) => new Set(ids).size === ids.length,
        'A person is listed twice.',
      ),
  })
  .strict();

export const StaffSettingsSchema = z.object({
  /** Null means no limit (STA-47). */
  weeklyPeriodLimit: z.number().int().positive().nullable(),
});
export const UpdateStaffSettingsSchema = z
  .object({
    weeklyPeriodLimit: z.number().int().positive().max(200).nullable(),
  })
  .strict();
