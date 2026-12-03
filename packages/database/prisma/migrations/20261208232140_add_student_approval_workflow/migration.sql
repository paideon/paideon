CREATE TYPE "StudentRecordStatus" AS ENUM ('DRAFT', 'WAITING', 'APPROVED');
CREATE TYPE "StudentSubmissionStatus" AS ENUM ('WAITING', 'APPROVED', 'REJECTED');

ALTER TABLE "StudentProfile"
ADD COLUMN "recordStatus" "StudentRecordStatus" NOT NULL DEFAULT 'APPROVED',
ADD COLUMN "enteredById" TEXT,
ADD COLUMN "lastEditedById" TEXT;

ALTER TABLE "StudentProfile"
ADD CONSTRAINT "StudentProfile_enteredById_fkey"
FOREIGN KEY ("enteredById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE,
ADD CONSTRAINT "StudentProfile_lastEditedById_fkey"
FOREIGN KEY ("lastEditedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;

CREATE INDEX "StudentProfile_schoolId_recordStatus_idx"
ON "StudentProfile"("schoolId", "recordStatus");

CREATE TABLE "StudentSubmission" (
    "id" TEXT NOT NULL,
    "schoolId" TEXT NOT NULL,
    "studentProfileId" TEXT NOT NULL,
    "submittedById" TEXT NOT NULL,
    "decidedById" TEXT,
    "status" "StudentSubmissionStatus" NOT NULL DEFAULT 'WAITING',
    "reason" TEXT,
    "submittedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "decidedAt" TIMESTAMP(3),
    CONSTRAINT "StudentSubmission_pkey" PRIMARY KEY ("id")
);

CREATE INDEX "StudentSubmission_schoolId_status_submittedAt_idx"
ON "StudentSubmission"("schoolId", "status", "submittedAt");
CREATE INDEX "StudentSubmission_studentProfileId_status_submittedAt_idx"
ON "StudentSubmission"("studentProfileId", "status", "submittedAt");

ALTER TABLE "StudentSubmission"
ADD CONSTRAINT "StudentSubmission_schoolId_fkey"
FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE RESTRICT ON UPDATE CASCADE,
ADD CONSTRAINT "StudentSubmission_studentProfileId_fkey"
FOREIGN KEY ("studentProfileId") REFERENCES "StudentProfile"("id") ON DELETE CASCADE ON UPDATE CASCADE,
ADD CONSTRAINT "StudentSubmission_submittedById_fkey"
FOREIGN KEY ("submittedById") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE,
ADD CONSTRAINT "StudentSubmission_decidedById_fkey"
FOREIGN KEY ("decidedById") REFERENCES "User"("id") ON DELETE SET NULL ON UPDATE CASCADE;
