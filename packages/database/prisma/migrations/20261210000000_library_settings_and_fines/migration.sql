ALTER TABLE "LibraryConfig" RENAME COLUMN "maxLoansStudent" TO "studentLoanLimit";
ALTER TABLE "LibraryConfig" RENAME COLUMN "maxLoansTeacher" TO "staffLoanLimit";
ALTER TABLE "LibraryConfig" RENAME COLUMN "loanDurationDays" TO "loanLengthDays";
ALTER TABLE "LibraryConfig" RENAME COLUMN "maxRenewals" TO "renewalLimit";
ALTER TABLE "LibraryConfig" RENAME COLUMN "overdueFinePerDayLKR" TO "fineDailyAmount";
ALTER TABLE "LibraryConfig" RENAME COLUMN "maxFineLKR" TO "fineMaximumPerLoan";
ALTER TABLE "LibraryConfig"
ALTER COLUMN "studentLoanLimit" SET DEFAULT 2,
ALTER COLUMN "staffLoanLimit" SET DEFAULT 10,
ALTER COLUMN "loanLengthDays" SET DEFAULT 14,
ALTER COLUMN "renewalLimit" SET DEFAULT 1,
ADD COLUMN "holdSchoolDays" INTEGER NOT NULL DEFAULT 3,
ADD COLUMN "reservationLimit" INTEGER NOT NULL DEFAULT 2,
ADD COLUMN "overdueStopsBorrowing" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN "finesEnabled" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN "fineGraceDays" INTEGER NOT NULL DEFAULT 0;

CREATE TABLE "LibraryFinesOnPeriod" (
 "id" TEXT NOT NULL,
 "schoolId" TEXT NOT NULL,
 "fromDate" TIMESTAMP(3) NOT NULL,
 "toDate" TIMESTAMP(3),
 "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT "LibraryFinesOnPeriod_pkey" PRIMARY KEY ("id")
);
CREATE INDEX "LibraryFinesOnPeriod_schoolId_fromDate_toDate_idx"
ON "LibraryFinesOnPeriod"("schoolId","fromDate","toDate");
ALTER TABLE "LibraryFinesOnPeriod"
ADD CONSTRAINT "LibraryFinesOnPeriod_schoolId_fkey"
FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE CASCADE;
