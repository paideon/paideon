// School profile (public part), years, terms and structure.

import { z } from 'zod';
import {
  DateSchema,
  IdSchema,
  NameSchema,
  text,
} from '../../shared/primitives.ts';
import {
  ListQuerySchema,
  paginated,
  queryBoolean,
} from '../../shared/pagination.ts';

export const LOGO_MAX_BYTES = 5 * 1024 * 1024;
export const LOGO_MIME_TYPES = ['image/jpeg', 'image/png'] as const;

export const PublicSchoolSchema = z.object({
  name: z.string(),
  logoUrl: z.string().nullable(),
  brandColour: z.string().nullable(),
});

export const TermSchema = z.object({
  id: IdSchema,
  academicYearId: IdSchema,
  name: z.string(),
  startDate: DateSchema,
  endDate: DateSchema,
});
export const AcademicYearSchema = z.object({
  id: IdSchema,
  name: z.string(),
  startDate: DateSchema,
  endDate: DateSchema,
  /** Decided by the dates (ADM-12). */
  current: z.boolean(),
  terms: z.array(TermSchema),
});
export const AcademicYearListSchema = paginated(AcademicYearSchema);

export const PeriodInputSchema = z
  .object({ name: NameSchema, startDate: DateSchema, endDate: DateSchema })
  .strict()
  .refine((value) => value.endDate >= value.startDate, {
    message: 'The end date is before the start date.',
    path: ['endDate'],
  });

export const GradeSchema = z.object({
  id: IdSchema,
  name: z.string(),
  order: z.number().int(),
  archived: z.boolean(),
});
export const StreamSchema = z.object({
  id: IdSchema,
  name: z.string(),
  archived: z.boolean(),
});
export const SectionSchema = z.object({
  id: IdSchema,
  name: z.string(),
  gradeIds: z.array(IdSchema),
  streamIds: z.array(IdSchema),
  archived: z.boolean(),
});
export const SchoolClassSchema = z.object({
  id: IdSchema,
  academicYearId: IdSchema,
  gradeId: IdSchema,
  streamId: IdSchema.nullable(),
  sectionId: IdSchema.nullable(),
  name: z.string(),
  archived: z.boolean(),
});
export const SubjectSchema = z.object({
  id: IdSchema,
  name: z.string(),
  shortCode: z.string(),
  gradeIds: z.array(IdSchema),
  archived: z.boolean(),
});
export const RoomSchema = z.object({
  id: IdSchema,
  name: z.string(),
  type: z.string(),
  capacity: z.number().int().nullable(),
  archived: z.boolean(),
});

export const StructureQuerySchema = ListQuerySchema.extend({
  archived: queryBoolean.optional(),
});
export const ClassQuerySchema = StructureQuerySchema.extend({
  academicYearId: IdSchema.optional(),
  gradeId: IdSchema.optional(),
  streamId: IdSchema.optional(),
});

export const GradeListSchema = paginated(GradeSchema);
export const StreamListSchema = paginated(StreamSchema);
export const SectionListSchema = paginated(SectionSchema);
export const SchoolClassListSchema = paginated(SchoolClassSchema);
export const SubjectListSchema = paginated(SubjectSchema);
export const RoomListSchema = paginated(RoomSchema);

const archived = z.boolean().optional();
const gradeFields = {
  name: NameSchema,
  order: z.number().int().min(0).max(1000),
};
export const CreateGradeSchema = z.object(gradeFields).strict();
export const UpdateGradeSchema = z
  .object({ ...gradeFields, archived })
  .partial()
  .strict();
export const CreateStreamSchema = z.object({ name: NameSchema }).strict();
export const UpdateStreamSchema = z
  .object({ name: NameSchema, archived })
  .partial()
  .strict();
const sectionFields = {
  name: NameSchema,
  gradeIds: z.array(IdSchema),
  streamIds: z.array(IdSchema),
};
export const CreateSectionSchema = z
  .object(sectionFields)
  .strict()
  .refine(
    (value) => value.gradeIds.length + value.streamIds.length > 0,
    'Choose a grade or a stream.',
  );
export const UpdateSectionSchema = z
  .object({ ...sectionFields, archived })
  .partial()
  .strict();
const subjectFields = {
  name: NameSchema,
  shortCode: text(20),
  gradeIds: z.array(IdSchema),
};
export const CreateSubjectSchema = z.object(subjectFields).strict();
export const UpdateSubjectSchema = z
  .object({ ...subjectFields, archived })
  .partial()
  .strict();
const roomFields = {
  name: NameSchema,
  type: text(60),
  capacity: z.number().int().min(1).max(10000).nullish(),
};
export const CreateRoomSchema = z.object(roomFields).strict();
export const UpdateRoomSchema = z
  .object({ ...roomFields, archived })
  .partial()
  .strict();
const classFields = {
  academicYearId: IdSchema,
  gradeId: IdSchema,
  streamId: IdSchema.nullish(),
  name: NameSchema,
};
export const CreateClassSchema = z.object(classFields).strict();
export const UpdateClassSchema = z
  .object({ ...classFields, archived })
  .partial()
  .strict();
export const CopyClassesSchema = z.object({ fromYearId: IdSchema }).strict();
