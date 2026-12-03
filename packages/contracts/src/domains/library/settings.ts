import { z } from 'zod';

export const LibrarySettingsSchema = z.object({
  studentLoanLimit: z.number().int().min(1).max(100),
  staffLoanLimit: z.number().int().min(1).max(100),
  loanLengthDays: z.number().int().min(1).max(365),
  renewalLimit: z.number().int().min(0).max(20),
  holdSchoolDays: z.number().int().min(1).max(365),
  reservationLimit: z.number().int().min(0).max(100),
  overdueStopsBorrowing: z.boolean(),
  finesEnabled: z.boolean(),
  fineDailyAmount: z.number().nonnegative().max(100000),
  fineGraceDays: z.number().int().min(0).max(365),
  fineMaximumPerLoan: z.number().nonnegative().max(100000),
});
export type LibrarySettingsData = z.infer<typeof LibrarySettingsSchema>;
export const LibrarySettingsPatchSchema =
  LibrarySettingsSchema.partial().strict();
export type LibrarySettingsPatchData = z.infer<
  typeof LibrarySettingsPatchSchema
>;
