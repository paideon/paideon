-- Extensions used by the integrity constraints at the end of this file.

CREATE EXTENSION IF NOT EXISTS btree_gist;

-- CreateEnum
CREATE TYPE "LocalLanguage" AS ENUM ('SINHALA', 'TAMIL');

-- CreateEnum
CREATE TYPE "Gender" AS ENUM ('MALE', 'FEMALE');

-- CreateEnum
CREATE TYPE "Medium" AS ENUM ('SINHALA', 'TAMIL', 'ENGLISH');

-- CreateEnum
CREATE TYPE "SchoolStatus" AS ENUM ('ACTIVE', 'SUSPENDED');

-- CreateEnum
CREATE TYPE "SchoolExportStatus" AS ENUM ('PREPARING', 'READY', 'FAILED');

-- CreateEnum
CREATE TYPE "SchoolDeletionStatus" AS ENUM ('WAITING', 'CANCELLED', 'DONE');

-- CreateEnum
CREATE TYPE "PlatformNoticeAudience" AS ENUM ('ADMINISTRATORS', 'EVERYONE');

-- CreateEnum
CREATE TYPE "PlatformNoticeState" AS ENUM ('POSTED', 'WITHDRAWN');

-- CreateEnum
CREATE TYPE "PlatformErrorKind" AS ENUM ('REQUEST_ERROR', 'JOB_FAILURE');

-- CreateEnum
CREATE TYPE "AccountKind" AS ENUM ('SCHOOL', 'PLATFORM');

-- CreateEnum
CREATE TYPE "EmailLinkPurpose" AS ENUM ('ACTIVATION', 'PASSWORD_RESET');

-- CreateEnum
CREATE TYPE "ScopeKind" AS ENUM ('OWN_RECORD', 'CLASS', 'GRADE', 'STREAM', 'SECTION', 'SUBJECT', 'HOUSE', 'CLUB', 'EVENT', 'DEPARTMENT', 'SCHOOL');

-- CreateEnum
CREATE TYPE "GrantSource" AS ENUM ('SINGLE', 'PRESET', 'ASSIGNMENT');

-- CreateEnum
CREATE TYPE "AssignmentKind" AS ENUM ('CLASS_TEACHER', 'SUBJECT_TEACHER', 'SECTION_HEAD', 'SUBJECT_COORDINATOR', 'DEPARTMENT_HEAD', 'TEACHER_IN_CHARGE', 'RELIEF_CLASS_TEACHER');

-- CreateEnum
CREATE TYPE "ActorKind" AS ENUM ('SCHOOL_USER', 'PLATFORM_ADMIN', 'SYSTEM');

-- CreateEnum
CREATE TYPE "PersonType" AS ENUM ('STUDENT', 'TEACHER', 'STAFF');

-- CreateEnum
CREATE TYPE "StudentState" AS ENUM ('DRAFT', 'WAITING_FOR_APPROVAL', 'ACTIVE', 'LEFT');

-- CreateEnum
CREATE TYPE "StudentSubmissionDecision" AS ENUM ('WAITING', 'APPROVED', 'REJECTED');

-- CreateEnum
CREATE TYPE "StudentChangeStatus" AS ENUM ('WAITING', 'APPROVED', 'REJECTED', 'OUT_OF_DATE');

-- CreateEnum
CREATE TYPE "StudentImportKind" AS ENUM ('STUDENTS', 'PHOTOS');

-- CreateEnum
CREATE TYPE "StudentImportStatus" AS ENUM ('CHECKED', 'CONFIRMED');

-- CreateEnum
CREATE TYPE "StudentPromotionStatus" AS ENUM ('PREPARED', 'APPROVED', 'UNDONE');

-- CreateEnum
CREATE TYPE "StudentPromotionOutcome" AS ENUM ('PROMOTE', 'REPEAT', 'LEAVE');

-- CreateEnum
CREATE TYPE "StudentLeaveKind" AS ENUM ('TRANSFERRED', 'WITHDRAWN', 'COMPLETED_SCHOOL');

-- CreateEnum
CREATE TYPE "StudentPriorState" AS ENUM ('ACTIVE', 'DRAFT', 'SHORT_BORROWER_RECORD');

-- CreateEnum
CREATE TYPE "StudentReturnOutcome" AS ENUM ('OPEN', 'APPROVED', 'CANCELLED', 'ENDED_BY_LEAVING');

-- CreateEnum
CREATE TYPE "StaffState" AS ENUM ('DRAFT', 'WAITING_FOR_APPROVAL', 'ACTIVE', 'LEFT');

-- CreateEnum
CREATE TYPE "StaffSubmissionDecision" AS ENUM ('WAITING', 'APPROVED', 'REJECTED');

-- CreateEnum
CREATE TYPE "StaffChangeStatus" AS ENUM ('WAITING', 'APPROVED', 'REJECTED', 'OUT_OF_DATE');

-- CreateEnum
CREATE TYPE "StaffImportKind" AS ENUM ('STAFF', 'PHOTOS');

-- CreateEnum
CREATE TYPE "StaffImportStatus" AS ENUM ('CHECKED', 'CONFIRMED');

-- CreateEnum
CREATE TYPE "StaffAttendanceStatus" AS ENUM ('PRESENT', 'ABSENT', 'ON_LEAVE', 'OFFICIAL_DUTY');

-- CreateEnum
CREATE TYPE "StaffLeavePortion" AS ENUM ('FULL_DAYS', 'MORNING', 'AFTERNOON');

-- CreateEnum
CREATE TYPE "StaffLeaveStatus" AS ENUM ('WAITING', 'APPROVED', 'REJECTED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "StaffLeaveChangeKind" AS ENUM ('DATES_CHANGED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "StaffLeavingKind" AS ENUM ('RESIGNED', 'RETIRED', 'TRANSFERRED', 'CONTRACT_ENDED');

-- CreateEnum
CREATE TYPE "StaffPriorState" AS ENUM ('ACTIVE', 'DRAFT', 'SHORT_BORROWER_RECORD');

-- CreateEnum
CREATE TYPE "StaffReturnOutcome" AS ENUM ('OPEN', 'APPROVED', 'CANCELLED', 'ENDED_BY_LEAVING');

-- CreateEnum
CREATE TYPE "CalendarWeekday" AS ENUM ('MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY', 'SATURDAY', 'SUNDAY');

-- CreateEnum
CREATE TYPE "CalendarDateKind" AS ENUM ('CLOSED', 'EXTRA_SCHOOL_DAY');

-- CreateEnum
CREATE TYPE "CalendarProvidedCategory" AS ENUM ('HOLIDAY', 'EXTRA_SCHOOL_DAY', 'TERM_DATE', 'EXAMINATION', 'SCHOOL_EVENT', 'SPORTS', 'CULTURAL', 'TRIP', 'MEETING', 'DEADLINE', 'SPECIAL_DAY');

-- CreateEnum
CREATE TYPE "CalendarEntryState" AS ENUM ('DRAFT', 'WAITING', 'PUBLISHED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "CalendarAudienceKind" AS ENUM ('WHOLE_SCHOOL', 'STAFF', 'CHOSEN');

-- CreateEnum
CREATE TYPE "CalendarRepeat" AS ENUM ('WEEKLY', 'MONTHLY', 'YEARLY');

-- CreateEnum
CREATE TYPE "CalendarReminderUnit" AS ENUM ('HOURS', 'DAYS');

-- CreateEnum
CREATE TYPE "TimetableSlotKind" AS ENUM ('TEACHING', 'INTERVAL', 'OTHER');

-- CreateEnum
CREATE TYPE "TimetableVersionState" AS ENUM ('DRAFT', 'IN_REVIEW', 'ACCEPTED', 'PUBLISHED');

-- CreateEnum
CREATE TYPE "TimetableEntryKind" AS ENUM ('LESSON', 'ACTIVITY', 'SPLIT');

-- CreateEnum
CREATE TYPE "TimetableSpecialDayState" AS ENUM ('DRAFT', 'PUBLISHED', 'REMOVED');

-- CreateEnum
CREATE TYPE "TimetableChangeKind" AS ENUM ('SWAP', 'MOVE', 'CANCEL', 'EXTRA');

-- CreateEnum
CREATE TYPE "TimetableCoverOutcome" AS ENUM ('RELIEF_TEACHER', 'JOINED', 'SELF_STUDY', 'CANCELLED');

-- CreateEnum
CREATE TYPE "AttendanceStatus" AS ENUM ('PRESENT', 'ABSENT', 'LATE', 'EXCUSED', 'OFFICIAL_DUTY');

-- CreateEnum
CREATE TYPE "AttendanceExcuseReason" AS ENUM ('MEDICAL', 'SCHOOL_ACTIVITY', 'BEREAVEMENT_OR_EMERGENCY', 'OTHER');

-- CreateEnum
CREATE TYPE "AttendanceRequestState" AS ENUM ('WAITING', 'APPROVED', 'REJECTED', 'WITHDRAWN', 'CLOSED');

-- CreateEnum
CREATE TYPE "AcademicSubmissionState" AS ENUM ('WAITING', 'ACCEPTED', 'RETURNED', 'WITHDRAWN');

-- CreateEnum
CREATE TYPE "AcademicCoverageStatus" AS ENUM ('NOT_STARTED', 'IN_PROGRESS', 'DONE');

-- CreateEnum
CREATE TYPE "AcademicPlanKind" AS ENUM ('WEEK', 'LESSON');

-- CreateEnum
CREATE TYPE "AcademicPlanState" AS ENUM ('DRAFT', 'WAITING', 'ACCEPTED', 'RETURNED');

-- CreateEnum
CREATE TYPE "AcademicHandInMode" AS ENUM ('ONLINE', 'PAPER', 'NOTHING');

-- CreateEnum
CREATE TYPE "ActivityHouseState" AS ENUM ('ACTIVE', 'RETIRED');

-- CreateEnum
CREATE TYPE "ActivityInChargeKind" AS ENUM ('HOUSE', 'CLUB', 'EVENT');

-- CreateEnum
CREATE TYPE "ActivityClubKind" AS ENUM ('CLUB', 'SOCIETY', 'TEAM', 'UNIFORMED_GROUP', 'OTHER');

-- CreateEnum
CREATE TYPE "ActivityClubState" AS ENUM ('OPEN', 'CLOSED');

-- CreateEnum
CREATE TYPE "ActivityClubRequestState" AS ENUM ('WAITING', 'APPROVED', 'DECLINED');

-- CreateEnum
CREATE TYPE "ActivityPositionFor" AS ENUM ('SCHOOL', 'HOUSE', 'CLUB');

-- CreateEnum
CREATE TYPE "ActivityEventKind" AS ENUM ('SPORTS_MEET', 'COMPETITION', 'TOURNAMENT', 'CULTURAL', 'TRIP', 'OTHER');

-- CreateEnum
CREATE TYPE "ActivityEventState" AS ENUM ('DRAFT', 'WAITING', 'APPROVED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "ActivityAudienceKind" AS ENUM ('WHOLE_SCHOOL', 'STAFF', 'SECTION', 'GRADE', 'CLASS', 'CLUB', 'HOUSE', 'PERSON');

-- CreateEnum
CREATE TYPE "ActivityRegistrationState" AS ENUM ('REGISTERED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "ActivityLevel" AS ENUM ('SCHOOL', 'ZONAL', 'PROVINCIAL', 'NATIONAL', 'INTERNATIONAL');

-- CreateEnum
CREATE TYPE "LibraryCopyCondition" AS ENUM ('GOOD', 'FAIR', 'POOR');

-- CreateEnum
CREATE TYPE "LibraryCopyStatus" AS ENUM ('AVAILABLE', 'ON_LOAN', 'ON_HOLD', 'LOST', 'DAMAGED', 'WITHDRAWN');

-- CreateEnum
CREATE TYPE "LibraryImportStatus" AS ENUM ('CHECKED', 'CONFIRMED');

-- CreateEnum
CREATE TYPE "LibraryLoanStatus" AS ENUM ('OPEN', 'RETURNED', 'LOST', 'UNDONE');

-- CreateEnum
CREATE TYPE "LibraryReservationStatus" AS ENUM ('WAITING', 'READY', 'COLLECTED', 'CANCELLED', 'EXPIRED');

-- CreateEnum
CREATE TYPE "LibraryCopyEventType" AS ENUM ('LOST', 'DAMAGED', 'REPAIRED', 'FOUND', 'WITHDRAWN', 'RESTORED');

-- CreateEnum
CREATE TYPE "FinanceListState" AS ENUM ('ACTIVE', 'RETIRED');

-- CreateEnum
CREATE TYPE "FinanceChargePeriod" AS ENUM ('ONCE', 'EACH_TERM', 'EACH_YEAR');

-- CreateEnum
CREATE TYPE "FinanceConcessionKind" AS ENUM ('PERCENTAGE', 'FIXED_AMOUNT');

-- CreateEnum
CREATE TYPE "FinanceChargeSource" AS ENUM ('ISSUED', 'INDIVIDUAL', 'LIBRARY_FINE');

-- CreateEnum
CREATE TYPE "FinanceChargeState" AS ENUM ('OPEN', 'CANCELLED');

-- CreateEnum
CREATE TYPE "FinanceConcessionState" AS ENUM ('PROPOSED', 'APPROVED', 'DECLINED', 'ENDED');

-- CreateEnum
CREATE TYPE "FinancePaymentMethod" AS ENUM ('CASH', 'BANK_DEPOSIT');

-- CreateEnum
CREATE TYPE "FinanceEntryState" AS ENUM ('VALID', 'CANCELLED');

-- CreateEnum
CREATE TYPE "FinanceReceiptKind" AS ENUM ('PAYMENT', 'OTHER_INCOME');

-- CreateEnum
CREATE TYPE "FinanceRefundState" AS ENUM ('PROPOSED', 'APPROVED', 'PAID', 'DECLINED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "FinanceRefundMethod" AS ENUM ('CASH', 'BANK_TRANSFER');

-- CreateEnum
CREATE TYPE "FinanceExpenseState" AS ENUM ('WAITING', 'RECORDED', 'DECLINED', 'CANCELLED');

-- CreateEnum
CREATE TYPE "FinanceMonthState" AS ENUM ('CLOSED', 'REOPENED');

-- CreateEnum
CREATE TYPE "FinanceCounterKind" AS ENUM ('RECEIPT', 'EXPENSE');

-- CreateTable
CREATE TABLE "SchoolCode" (
    "code" TEXT NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SchoolCode_pkey" PRIMARY KEY ("code")
);

-- CreateTable
CREATE TABLE "School" (
    "id" UUID NOT NULL,
    "code" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "localNameLanguage" "LocalLanguage",
    "localName" TEXT,
    "logoFileId" UUID,
    "address" TEXT,
    "phone" TEXT,
    "email" TEXT,
    "brandColour" TEXT,
    "status" "SchoolStatus" NOT NULL DEFAULT 'ACTIVE',
    "suspendedAt" TIMESTAMPTZ(3),
    "suspensionReason" TEXT,
    "storageLimitGb" INTEGER NOT NULL DEFAULT 20,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "School_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolExport" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "schoolCode" TEXT NOT NULL,
    "status" "SchoolExportStatus" NOT NULL DEFAULT 'PREPARING',
    "storageKey" TEXT,
    "sizeBytes" BIGINT,
    "failureReason" TEXT,
    "readyAt" TIMESTAMPTZ(3),
    "removedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolExport_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolDeletion" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "schoolCode" TEXT NOT NULL,
    "schoolName" TEXT NOT NULL,
    "requestDate" DATE NOT NULL,
    "exportId" UUID NOT NULL,
    "scheduledById" UUID NOT NULL,
    "scheduledAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "status" "SchoolDeletionStatus" NOT NULL DEFAULT 'WAITING',
    "cancelledById" UUID,
    "cancelledAt" TIMESTAMPTZ(3),
    "deletedById" UUID,
    "deletedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolDeletion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PlatformActivityEntry" (
    "id" UUID NOT NULL,
    "time" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "platformAdminId" UUID,
    "action" TEXT NOT NULL,
    "subjectAccountId" UUID,
    "schoolId" UUID,
    "details" TEXT,

    CONSTRAINT "PlatformActivityEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "NationalHoliday" (
    "id" UUID NOT NULL,
    "year" INTEGER NOT NULL,
    "date" DATE NOT NULL,
    "name" TEXT NOT NULL,
    "publishedDate" DATE,
    "publishedName" TEXT,
    "publishedAt" TIMESTAMPTZ(3),
    "removed" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "NationalHoliday_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PlatformNotice" (
    "id" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "text" TEXT NOT NULL,
    "allSchools" BOOLEAN NOT NULL DEFAULT false,
    "audience" "PlatformNoticeAudience" NOT NULL,
    "startsAt" TIMESTAMPTZ(3) NOT NULL,
    "endsAt" TIMESTAMPTZ(3) NOT NULL,
    "state" "PlatformNoticeState" NOT NULL DEFAULT 'POSTED',
    "postedById" UUID NOT NULL,
    "withdrawnById" UUID,
    "withdrawnAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "PlatformNotice_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PlatformNoticeSchool" (
    "noticeId" UUID NOT NULL,
    "schoolId" UUID NOT NULL,

    CONSTRAINT "PlatformNoticeSchool_pkey" PRIMARY KEY ("noticeId", "schoolId")
);

-- CreateTable
CREATE TABLE "PlatformErrorEvent" (
    "id" UUID NOT NULL,
    "occurredAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "kind" "PlatformErrorKind" NOT NULL,
    "source" TEXT NOT NULL,
    "errorCode" TEXT,

    CONSTRAINT "PlatformErrorEvent_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Account" (
    "id" UUID NOT NULL,
    "kind" "AccountKind" NOT NULL,
    "schoolId" UUID,
    "personId" UUID,
    "name" TEXT,
    "signInEmail" TEXT,
    "passwordHash" TEXT,
    "activatedAt" TIMESTAMPTZ(3),
    "adminSuspendedAt" TIMESTAMPTZ(3),
    "adminSuspensionReason" TEXT,
    "leavingSuspended" BOOLEAN NOT NULL DEFAULT false,
    "deactivatedAt" TIMESTAMPTZ(3),
    "twoFactorSecret" TEXT,
    "pendingTwoFactorSecret" TEXT,
    "twoFactorEnabledAt" TIMESTAMPTZ(3),
    "recoveryCodeHashes" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "failedAttempts" INTEGER NOT NULL DEFAULT 0,
    "lockedUntil" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Account_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "EmailLink" (
    "id" UUID NOT NULL,
    "accountId" UUID NOT NULL,
    "purpose" "EmailLinkPurpose" NOT NULL,
    "tokenHash" TEXT NOT NULL,
    "expiresAt" TIMESTAMPTZ(3) NOT NULL,
    "usedAt" TIMESTAMPTZ(3),
    "cancelledAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "EmailLink_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Session" (
    "id" UUID NOT NULL,
    "accountId" UUID NOT NULL,
    "tokenHash" TEXT NOT NULL,
    "device" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastActiveAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expiresAt" TIMESTAMPTZ(3) NOT NULL,
    "endedAt" TIMESTAMPTZ(3),

    CONSTRAINT "Session_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SignInChallenge" (
    "id" UUID NOT NULL,
    "accountId" UUID NOT NULL,
    "tokenHash" TEXT NOT NULL,
    "expiresAt" TIMESTAMPTZ(3) NOT NULL,
    "usedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "SignInChallenge_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "KnownDevice" (
    "id" UUID NOT NULL,
    "accountId" UUID NOT NULL,
    "deviceHash" TEXT NOT NULL,
    "description" TEXT,
    "firstSeenAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "lastSeenAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "KnownDevice_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "IdempotencyKey" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "accountId" UUID NOT NULL,
    "key" TEXT NOT NULL,
    "method" TEXT NOT NULL,
    "path" TEXT NOT NULL,
    "requestHash" TEXT NOT NULL,
    "responseStatus" INTEGER,
    "responseBody" JSONB,
    "expiresAt" TIMESTAMPTZ(3) NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "IdempotencyKey_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicYear" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicYear_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Term" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "academicYearId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Term_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Grade" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "order" INTEGER NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Grade_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Stream" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Stream_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Section" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Section_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SectionGrade" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "sectionId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SectionGrade_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SectionStream" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "sectionId" UUID NOT NULL,
    "streamId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SectionStream_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolClass" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "academicYearId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "streamId" UUID,
    "name" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolClass_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Subject" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "shortCode" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Subject_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SubjectGrade" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "subjectId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SubjectGrade_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Room" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "capacity" INTEGER,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Room_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Preset" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "key" TEXT,
    "name" TEXT NOT NULL,
    "providedByPaideon" BOOLEAN NOT NULL DEFAULT false,
    "requiresTwoFactor" BOOLEAN NOT NULL DEFAULT false,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "copiedFromId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Preset_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PresetItem" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "presetId" UUID NOT NULL,
    "capability" TEXT NOT NULL,
    "scopeKind" "ScopeKind" NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "PresetItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AssignmentPreset" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "assignmentKind" "AssignmentKind" NOT NULL,
    "presetId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AssignmentPreset_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Grant" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "personId" UUID NOT NULL,
    "capability" TEXT NOT NULL,
    "scopeKind" "ScopeKind" NOT NULL,
    "classId" UUID,
    "gradeId" UUID,
    "streamId" UUID,
    "sectionId" UUID,
    "subjectId" UUID,
    "houseId" UUID,
    "clubId" UUID,
    "eventId" UUID,
    "departmentId" UUID,
    "scopeSubjectId" UUID,
    "endDate" DATE,
    "source" "GrantSource" NOT NULL,
    "presetId" UUID,
    "classTeacherAssignmentId" UUID,
    "subjectAssignmentId" UUID,
    "sectionHeadAssignmentId" UUID,
    "coordinatorAssignmentId" UUID,
    "departmentHeadAssignmentId" UUID,
    "inChargeAssignmentId" UUID,
    "registerReliefAssignmentId" UUID,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Grant_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "GrantScopeGrade" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "grantId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "GrantScopeGrade_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StoredFile" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "storageKey" TEXT NOT NULL,
    "originalName" TEXT NOT NULL,
    "contentType" TEXT NOT NULL,
    "sizeBytes" BIGINT NOT NULL,
    "sha256" TEXT NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StoredFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivityEntry" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "time" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "actorId" UUID,
    "actorKind" "ActorKind" NOT NULL,
    "action" TEXT NOT NULL,
    "recordKind" TEXT,
    "recordId" UUID,
    "details" TEXT,
    "changes" JSONB,
    "reason" TEXT,
    "restricted" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "ActivityEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Person" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "paideonId" TEXT NOT NULL,
    "personType" "PersonType" NOT NULL,
    "fullName" TEXT NOT NULL,
    "nameWithInitials" TEXT,
    "localNameLanguage" "LocalLanguage",
    "localName" TEXT,
    "dateOfBirth" DATE,
    "gender" "Gender",
    "photoId" UUID,
    "schoolEmail" TEXT,
    "homeAddress" TEXT,
    "libraryCardNumber" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Person_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PaideonIdCounter" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "personType" "PersonType" NOT NULL,
    "lastNumber" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "PaideonIdCounter_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RetiredPaideonId" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "paideonId" TEXT NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "RetiredPaideonId_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Student" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "personId" UUID NOT NULL,
    "admissionNumber" TEXT NOT NULL,
    "admissionDate" DATE,
    "gradeAtAdmissionId" UUID,
    "medium" "Medium",
    "state" "StudentState",
    "everApproved" BOOLEAN NOT NULL DEFAULT false,
    "beganAsShortRecord" BOOLEAN NOT NULL DEFAULT false,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Student_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentAdmissionNumber" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "number" TEXT NOT NULL,
    "from" DATE NOT NULL,
    "to" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentAdmissionNumber_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Guardian" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "phone" TEXT NOT NULL,
    "relationship" TEXT NOT NULL,
    "isMainContact" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Guardian_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ClassMembership" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ClassMembership_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentDocumentType" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentDocumentType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentDocument" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "typeId" UUID NOT NULL,
    "fileId" UUID NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentDocument_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentDocumentDeletion" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "typeId" UUID NOT NULL,
    "deletedById" UUID NOT NULL,
    "deletedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentDocumentDeletion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentSubmission" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "submittedById" UUID NOT NULL,
    "decision" "StudentSubmissionDecision" NOT NULL DEFAULT 'WAITING',
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "reason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentSubmission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentEditor" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "accountId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentEditor_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentChangeRequest" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "changes" JSONB NOT NULL,
    "baseVersion" INTEGER NOT NULL,
    "status" "StudentChangeStatus" NOT NULL DEFAULT 'WAITING',
    "requestedById" UUID NOT NULL,
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "reason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentChangeRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentImport" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "kind" "StudentImportKind" NOT NULL,
    "status" "StudentImportStatus" NOT NULL DEFAULT 'CHECKED',
    "fileId" UUID,
    "expiresAt" TIMESTAMPTZ(3) NOT NULL,
    "confirmedById" UUID,
    "confirmedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentImport_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentImportItem" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "importId" UUID NOT NULL,
    "position" INTEGER NOT NULL,
    "fileName" TEXT,
    "fileId" UUID,
    "studentId" UUID,
    "data" JSONB,
    "valid" BOOLEAN NOT NULL,
    "errors" JSONB NOT NULL DEFAULT '[]',
    "warnings" JSONB NOT NULL DEFAULT '[]',
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentImportItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentPromotion" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "fromYearId" UUID NOT NULL,
    "toYearId" UUID NOT NULL,
    "status" "StudentPromotionStatus" NOT NULL DEFAULT 'PREPARED',
    "approvedById" UUID,
    "approvedAt" TIMESTAMPTZ(3),
    "undoneById" UUID,
    "undoneAt" TIMESTAMPTZ(3),
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentPromotion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentPromotionItem" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "promotionId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "studentVersion" INTEGER NOT NULL,
    "fromClassId" UUID NOT NULL,
    "outcome" "StudentPromotionOutcome",
    "toClassId" UUID,
    "leaveKind" "StudentLeaveKind",
    "leaveReason" TEXT,
    "destinationSchool" TEXT,
    "endedMembershipId" UUID,
    "startedMembershipId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentPromotionItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentLeaving" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "kind" "StudentLeaveKind" NOT NULL,
    "date" DATE NOT NULL,
    "reason" TEXT NOT NULL,
    "destinationSchool" TEXT,
    "promotionId" UUID,
    "fromState" "StudentPriorState" NOT NULL,
    "membershipId" UUID,
    "undoneAt" TIMESTAMPTZ(3),
    "undoneById" UUID,
    "undoReason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentLeaving_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentReturn" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "before" JSONB NOT NULL,
    "newAdmissionNumber" TEXT,
    "outcome" "StudentReturnOutcome" NOT NULL DEFAULT 'OPEN',
    "endedById" UUID,
    "endedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentReturn_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentSettings" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "firstEmailGradeId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffEmploymentType" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffEmploymentType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffMember" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "personId" UUID NOT NULL,
    "employeeId" TEXT NOT NULL,
    "dateJoined" DATE,
    "jobTitle" TEXT NOT NULL,
    "employmentTypeId" UUID,
    "phone" TEXT,
    "emergencyContactName" TEXT,
    "emergencyContactPhone" TEXT,
    "emergencyContactRelationship" TEXT,
    "state" "StaffState",
    "everApproved" BOOLEAN NOT NULL DEFAULT false,
    "beganAsShortRecord" BOOLEAN NOT NULL DEFAULT false,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffMember_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffEmployeeIdHistory" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "number" TEXT NOT NULL,
    "from" DATE NOT NULL,
    "to" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffEmployeeIdHistory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffTypeChange" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "from" "PersonType" NOT NULL,
    "to" "PersonType" NOT NULL,
    "reason" TEXT NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffTypeChange_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffQualification" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "institution" TEXT NOT NULL,
    "year" INTEGER NOT NULL,
    "fileId" UUID,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffQualification_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffDocumentType" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffDocumentType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffDocument" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "typeId" UUID NOT NULL,
    "fileId" UUID NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffDocument_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffDocumentDeletion" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "typeId" UUID NOT NULL,
    "deletedById" UUID NOT NULL,
    "deletedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffDocumentDeletion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffSubmission" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "submittedById" UUID NOT NULL,
    "decision" "StaffSubmissionDecision" NOT NULL DEFAULT 'WAITING',
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "reason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffSubmission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffEditor" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "accountId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffEditor_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffChangeRequest" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "changes" JSONB NOT NULL,
    "baseVersion" INTEGER NOT NULL,
    "status" "StaffChangeStatus" NOT NULL DEFAULT 'WAITING',
    "requestedById" UUID NOT NULL,
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "reason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffChangeRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffImport" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "kind" "StaffImportKind" NOT NULL,
    "status" "StaffImportStatus" NOT NULL DEFAULT 'CHECKED',
    "fileId" UUID,
    "expiresAt" TIMESTAMPTZ(3) NOT NULL,
    "confirmedById" UUID,
    "confirmedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffImport_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffImportItem" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "importId" UUID NOT NULL,
    "position" INTEGER NOT NULL,
    "fileName" TEXT,
    "fileId" UUID,
    "staffMemberId" UUID,
    "data" JSONB,
    "valid" BOOLEAN NOT NULL,
    "errors" JSONB NOT NULL DEFAULT '[]',
    "warnings" JSONB NOT NULL DEFAULT '[]',
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffImportItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ClassTeacherAssignment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE,
    "effectiveEndDate" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ClassTeacherAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SubjectAssignment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "subjectId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE,
    "effectiveEndDate" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SubjectAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SectionHeadAssignment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "sectionId" UUID NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE,
    "effectiveEndDate" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SectionHeadAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CoordinatorAssignment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "subjectId" UUID NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE,
    "effectiveEndDate" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CoordinatorAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CoordinatorAssignmentGrade" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "assignmentId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CoordinatorAssignmentGrade_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffAttendanceDay" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "status" "StaffAttendanceStatus" NOT NULL,
    "arrivalTime" TIME(0),
    "departureTime" TIME(0),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffAttendanceDay_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffLeaveType" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "yearlyAllowance" DECIMAL(5, 1),
    "medical" BOOLEAN NOT NULL DEFAULT false,
    "asksReason" BOOLEAN NOT NULL DEFAULT false,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffLeaveType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffLeaveRequest" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "typeId" UUID NOT NULL,
    "firstDate" DATE NOT NULL,
    "lastDate" DATE NOT NULL,
    "portion" "StaffLeavePortion" NOT NULL DEFAULT 'FULL_DAYS',
    "reason" TEXT,
    "status" "StaffLeaveStatus" NOT NULL DEFAULT 'WAITING',
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "decisionReason" TEXT,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffLeaveRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffLeaveChange" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "requestId" UUID NOT NULL,
    "kind" "StaffLeaveChangeKind" NOT NULL,
    "changedById" UUID NOT NULL,
    "reason" TEXT,
    "previousFirstDate" DATE NOT NULL,
    "previousLastDate" DATE NOT NULL,
    "previousPortion" "StaffLeavePortion" NOT NULL,
    "newFirstDate" DATE,
    "newLastDate" DATE,
    "newPortion" "StaffLeavePortion",
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffLeaveChange_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffLeaving" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "kind" "StaffLeavingKind" NOT NULL,
    "date" DATE NOT NULL,
    "reason" TEXT NOT NULL,
    "fromState" "StaffPriorState" NOT NULL,
    "undoneAt" TIMESTAMPTZ(3),
    "undoneById" UUID,
    "undoReason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffLeaving_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffReturn" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "before" JSONB NOT NULL,
    "newEmployeeId" TEXT,
    "outcome" "StaffReturnOutcome" NOT NULL DEFAULT 'OPEN',
    "endedById" UUID,
    "endedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffReturn_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffPerformanceNote" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "title" TEXT NOT NULL,
    "text" TEXT,
    "fileId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffPerformanceNote_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffPerformanceNoteVersion" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "noteId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "title" TEXT NOT NULL,
    "text" TEXT,
    "fileId" UUID,
    "writtenById" UUID,
    "writtenAt" TIMESTAMPTZ(3) NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffPerformanceNoteVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StaffSettings" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "weeklyPeriodLimit" INTEGER,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StaffSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarSettings" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "weeklyDays" "CalendarWeekday"[] DEFAULT ARRAY['MONDAY', 'TUESDAY', 'WEDNESDAY', 'THURSDAY', 'FRIDAY']::"CalendarWeekday"[],
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarDate" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "kind" "CalendarDateKind" NOT NULL,
    "name" TEXT NOT NULL,
    "wholeSchool" BOOLEAN NOT NULL,
    "nationalHolidayId" UUID,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarDate_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarDateGrade" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "calendarDateId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarDateGrade_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarDateClass" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "calendarDateId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarDateClass_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarNationalHolidayDecision" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "nationalHolidayId" UUID NOT NULL,
    "publishedDate" DATE,
    "publishedName" TEXT,
    "accepted" BOOLEAN NOT NULL,
    "decidedById" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarNationalHolidayDecision_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarCategory" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "colour" TEXT NOT NULL,
    "provided" BOOLEAN NOT NULL DEFAULT false,
    "providedKey" "CalendarProvidedCategory",
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarCategory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarEntry" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "categoryId" UUID NOT NULL,
    "state" "CalendarEntryState" NOT NULL DEFAULT 'DRAFT',
    "audienceKind" "CalendarAudienceKind" NOT NULL,
    "allDay" BOOLEAN NOT NULL,
    "startDate" DATE NOT NULL,
    "startTime" TIME(0),
    "endDate" DATE NOT NULL,
    "endTime" TIME(0),
    "roomId" UUID,
    "placeText" TEXT,
    "organiserPersonId" UUID,
    "organiserText" TEXT,
    "description" TEXT,
    "repeats" "CalendarRepeat",
    "repeatUntil" DATE,
    "continuesEntryId" UUID,
    "submittedAt" TIMESTAMPTZ(3),
    "submittedById" UUID,
    "returnReason" TEXT,
    "publishedAt" TIMESTAMPTZ(3),
    "publishedById" UUID,
    "cancelledAt" TIMESTAMPTZ(3),
    "cancelledById" UUID,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarEntryAudience" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "entryId" UUID NOT NULL,
    "sectionId" UUID,
    "gradeId" UUID,
    "classId" UUID,
    "clubId" UUID,
    "houseId" UUID,
    "personId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarEntryAudience_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarEntryFile" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "entryId" UUID NOT NULL,
    "fileId" UUID NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarEntryFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarEntryReminder" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "entryId" UUID NOT NULL,
    "amount" INTEGER NOT NULL,
    "unit" "CalendarReminderUnit" NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarEntryReminder_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarOccurrenceChange" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "entryId" UUID NOT NULL,
    "originalDate" DATE NOT NULL,
    "cancelled" BOOLEAN NOT NULL DEFAULT false,
    "title" TEXT,
    "startDate" DATE,
    "startTime" TIME(0),
    "endDate" DATE,
    "endTime" TIME(0),
    "roomId" UUID,
    "placeText" TEXT,
    "description" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarOccurrenceChange_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "CalendarLink" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "personId" UUID NOT NULL,
    "secretHash" TEXT NOT NULL,
    "turnedOffAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "CalendarLink_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetablePattern" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetablePattern_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetablePatternDay" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "patternId" UUID NOT NULL,
    "weekday" "CalendarWeekday" NOT NULL,
    "morningEnds" TIME(0) NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetablePatternDay_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableSlot" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "patternDayId" UUID NOT NULL,
    "kind" "TimetableSlotKind" NOT NULL,
    "name" TEXT,
    "startTime" TIME(0) NOT NULL,
    "endTime" TIME(0) NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableSlot_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableClassSetup" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "patternId" UUID NOT NULL,
    "homeRoomId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableClassSetup_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableSubjectPeriods" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "gradeId" UUID,
    "classId" UUID,
    "subjectId" UUID NOT NULL,
    "periodsPerWeek" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableSubjectPeriods_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableUnavailability" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "weekday" "CalendarWeekday" NOT NULL,
    "startTime" TIME(0) NOT NULL,
    "endTime" TIME(0) NOT NULL,
    "note" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableUnavailability_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableSettings" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "freePeriodsAllowed" BOOLEAN NOT NULL DEFAULT false,
    "dailyReliefLimit" INTEGER,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableVersion" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "sectionId" UUID NOT NULL,
    "academicYearId" UUID NOT NULL,
    "state" "TimetableVersionState" NOT NULL DEFAULT 'DRAFT',
    "revision" INTEGER NOT NULL DEFAULT 1,
    "copiedFromId" UUID,
    "reviewComments" TEXT,
    "reviewedById" UUID,
    "reviewedAt" TIMESTAMPTZ(3),
    "startDate" DATE,
    "publishedById" UUID,
    "publishedAt" TIMESTAMPTZ(3),
    "replacedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableVersionClass" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "versionId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "patternId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableVersionClass_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableVersionPeriod" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "versionId" UUID NOT NULL,
    "patternId" UUID NOT NULL,
    "slotId" UUID NOT NULL,
    "weekday" "CalendarWeekday" NOT NULL,
    "kind" "TimetableSlotKind" NOT NULL,
    "name" TEXT,
    "startTime" TIME(0) NOT NULL,
    "endTime" TIME(0) NOT NULL,
    "morningEnds" TIME(0) NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableVersionPeriod_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableEntry" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "versionId" UUID NOT NULL,
    "weekday" "CalendarWeekday" NOT NULL,
    "slotId" UUID NOT NULL,
    "double" BOOLEAN NOT NULL DEFAULT false,
    "kind" "TimetableEntryKind" NOT NULL,
    "sharedId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetablePart" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "entryId" UUID,
    "specialEntryId" UUID,
    "changeId" UUID,
    "name" TEXT,
    "subjectId" UUID,
    "roomId" UUID,
    "medium" "Medium",
    "groupId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetablePart_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetablePartClass" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "partId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetablePartClass_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetablePartTeacher" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "partId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetablePartTeacher_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableSpecialDay" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "name" TEXT NOT NULL,
    "state" "TimetableSpecialDayState" NOT NULL DEFAULT 'DRAFT',
    "publishedById" UUID,
    "publishedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "removedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableSpecialDay_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableSpecialDayClass" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "specialDayId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableSpecialDayClass_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableSpecialEntry" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "specialDayId" UUID NOT NULL,
    "startTime" TIME(0) NOT NULL,
    "endTime" TIME(0) NOT NULL,
    "kind" "TimetableEntryKind" NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableSpecialEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableExtraDayChoice" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "calendarDateId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "followsWeekday" "CalendarWeekday",
    "specialDayId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableExtraDayChoice_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableChange" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "kind" "TimetableChangeKind" NOT NULL,
    "entryId" UUID,
    "specialEntryId" UUID,
    "otherEntryId" UUID,
    "otherSpecialEntryId" UUID,
    "newSlotId" UUID,
    "newStartTime" TIME(0),
    "newEndTime" TIME(0),
    "newRoomId" UUID,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableChange_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableCoverNeed" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "startTime" TIME(0),
    "endTime" TIME(0),
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableCoverNeed_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "TimetableCoverArrangement" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "partId" UUID NOT NULL,
    "awayStaffId" UUID,
    "outcome" "TimetableCoverOutcome" NOT NULL,
    "staffMemberId" UUID,
    "joinedPartId" UUID,
    "instructions" TEXT,
    "cancelledAt" TIMESTAMPTZ(3),
    "cancelledById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "TimetableCoverArrangement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AttendanceRegister" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "completedAt" TIMESTAMPTZ(3),
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AttendanceRegister_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AttendanceMark" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "registerId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "status" "AttendanceStatus" NOT NULL,
    "excuseReason" "AttendanceExcuseReason",
    "note" TEXT,
    "arrivalTime" TIME(0),
    "leftEarlyTime" TIME(0),
    "leftEarlyReason" TEXT,
    "changeReason" TEXT,
    "changeRequestId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AttendanceMark_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AttendanceMarkChange" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "markId" UUID NOT NULL,
    "oldValues" JSONB,
    "newValues" JSONB NOT NULL,
    "changedById" UUID NOT NULL,
    "changedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "reason" TEXT,
    "requestId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AttendanceMarkChange_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AttendanceCorrectionRequest" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "studentId" UUID NOT NULL,
    "status" "AttendanceStatus" NOT NULL,
    "excuseReason" "AttendanceExcuseReason",
    "note" TEXT,
    "arrivalTime" TIME(0),
    "leftEarlyTime" TIME(0),
    "leftEarlyReason" TEXT,
    "reason" TEXT NOT NULL,
    "requestedById" UUID NOT NULL,
    "state" "AttendanceRequestState" NOT NULL DEFAULT 'WAITING',
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "rejectionReason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AttendanceCorrectionRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AttendancePlannedExcuse" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "status" "AttendanceStatus" NOT NULL,
    "excuseReason" "AttendanceExcuseReason",
    "note" TEXT,
    "firstDate" DATE NOT NULL,
    "lastDate" DATE NOT NULL,
    "cancelledAt" TIMESTAMPTZ(3),
    "cancelledById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AttendancePlannedExcuse_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "RegisterReliefAssignment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "staffMemberId" UUID NOT NULL,
    "classId" UUID NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "RegisterReliefAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AttendanceSettings" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "effectiveFrom" DATE NOT NULL,
    "lateTime" TIME(0),
    "reminderTime" TIME(0),
    "closingTime" TIME(0),
    "lowestPercentage" INTEGER,
    "absencesInARow" INTEGER,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AttendanceSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicSettings" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "subjectsOutsideStream" BOOLEAN NOT NULL DEFAULT false,
    "weeklyPlansRequired" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicSubjectList" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "academicYearId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "streamId" UUID,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicSubjectList_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicChoiceGroup" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "listId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "least" INTEGER NOT NULL,
    "most" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicChoiceGroup_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicSubjectListEntry" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "listId" UUID NOT NULL,
    "subjectId" UUID NOT NULL,
    "compulsory" BOOLEAN NOT NULL,
    "choiceGroupId" UUID,
    "places" INTEGER,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicSubjectListEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicBlockedPair" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "listId" UUID NOT NULL,
    "subjectAId" UUID NOT NULL,
    "subjectBId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicBlockedPair_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicSubjectChoice" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "academicYearId" UUID NOT NULL,
    "subjectId" UUID NOT NULL,
    "medium" "Medium",
    "startDate" DATE NOT NULL,
    "endDate" DATE,
    "reason" TEXT,
    "recordedById" UUID NOT NULL,
    "submissionId" UUID,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicSubjectChoice_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicChoicePeriod" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "academicYearId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "streamId" UUID,
    "openedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "closingDate" DATE NOT NULL,
    "closedAt" TIMESTAMPTZ(3),
    "closedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicChoicePeriod_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicChoiceSubmission" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "periodId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "state" "AcademicSubmissionState" NOT NULL DEFAULT 'WAITING',
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "returnReason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicChoiceSubmission_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicChoiceSubmissionSubject" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "submissionId" UUID NOT NULL,
    "subjectId" UUID NOT NULL,
    "medium" "Medium",
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicChoiceSubmissionSubject_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicGroupPlacement" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "groupId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "startDate" DATE NOT NULL,
    "endDate" DATE,
    "placedById" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicGroupPlacement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicSyllabus" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "academicYearId" UUID NOT NULL,
    "subjectId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "medium" "Medium",
    "copiedFromId" UUID,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicSyllabus_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicSyllabusUnit" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "syllabusId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "position" INTEGER NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicSyllabusUnit_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicSyllabusTopic" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "unitId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "position" INTEGER NOT NULL,
    "objectives" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "targetTermId" UUID,
    "periods" INTEGER,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicSyllabusTopic_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicCoverage" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "topicId" UUID NOT NULL,
    "classId" UUID,
    "groupId" UUID,
    "status" "AcademicCoverageStatus" NOT NULL,
    "startedOn" DATE,
    "doneOn" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicCoverage_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicLessonPlan" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "teacherId" UUID NOT NULL,
    "subjectId" UUID NOT NULL,
    "kind" "AcademicPlanKind" NOT NULL,
    "weekStart" DATE,
    "date" DATE,
    "title" TEXT NOT NULL,
    "text" TEXT,
    "state" "AcademicPlanState" NOT NULL DEFAULT 'DRAFT',
    "submittedAt" TIMESTAMPTZ(3),
    "reviewedById" UUID,
    "reviewedAt" TIMESTAMPTZ(3),
    "reviewComment" TEXT,
    "shared" BOOLEAN NOT NULL DEFAULT false,
    "copiedFromId" UUID,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicLessonPlan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicLessonPlanTarget" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "planId" UUID NOT NULL,
    "classId" UUID,
    "groupId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicLessonPlanTarget_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicLessonPlanTopic" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "planId" UUID NOT NULL,
    "topicId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicLessonPlanTopic_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicLessonPlanFile" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "planId" UUID NOT NULL,
    "fileId" UUID NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicLessonPlanFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicMaterial" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "description" TEXT,
    "subjectId" UUID NOT NULL,
    "topicId" UUID,
    "links" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "copiedFromId" UUID,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicMaterial_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicMaterialTarget" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "materialId" UUID NOT NULL,
    "classId" UUID,
    "groupId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicMaterialTarget_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicMaterialFile" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "materialId" UUID NOT NULL,
    "fileId" UUID NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicMaterialFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicAssignment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "instructions" TEXT,
    "subjectId" UUID NOT NULL,
    "releaseAt" TIMESTAMPTZ(3) NOT NULL,
    "dueAt" TIMESTAMPTZ(3),
    "maxMark" DECIMAL(6, 2),
    "handIn" "AcademicHandInMode" NOT NULL,
    "lateAllowed" BOOLEAN NOT NULL DEFAULT true,
    "groupWork" BOOLEAN NOT NULL DEFAULT false,
    "withdrawnAt" TIMESTAMPTZ(3),
    "withdrawnById" UUID,
    "setById" UUID NOT NULL,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicAssignmentTarget" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "assignmentId" UUID NOT NULL,
    "classId" UUID,
    "groupId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicAssignmentTarget_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicAssignmentFile" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "assignmentId" UUID NOT NULL,
    "fileId" UUID NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicAssignmentFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicWorkGroup" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "assignmentId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicWorkGroup_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicWorkGroupMember" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "workGroupId" UUID NOT NULL,
    "assignmentId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicWorkGroupMember_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicStudentWork" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "assignmentId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "workGroupId" UUID,
    "dueAt" TIMESTAMPTZ(3),
    "excused" BOOLEAN NOT NULL DEFAULT false,
    "redoRequestedAt" TIMESTAMPTZ(3),
    "redoDueAt" TIMESTAMPTZ(3),
    "redoComment" TEXT,
    "mark" DECIMAL(6, 2),
    "comment" TEXT,
    "returnedAt" TIMESTAMPTZ(3),
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicStudentWork_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicFeedbackFile" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "workId" UUID NOT NULL,
    "fileId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicFeedbackFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicHandIn" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "workId" UUID NOT NULL,
    "handedInAt" TIMESTAMPTZ(3) NOT NULL,
    "onPaper" BOOLEAN NOT NULL,
    "text" TEXT,
    "links" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "handedInById" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicHandIn_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicHandInFile" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "handInId" UUID NOT NULL,
    "fileId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicHandInFile_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicMarkChange" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "workId" UUID NOT NULL,
    "oldMark" DECIMAL(6, 2),
    "newMark" DECIMAL(6, 2),
    "oldComment" TEXT,
    "newComment" TEXT,
    "changedById" UUID NOT NULL,
    "changedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicMarkChange_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicComment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "subjectId" UUID,
    "writerId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "text" TEXT NOT NULL,
    "shared" BOOLEAN NOT NULL DEFAULT false,
    "forReport" BOOLEAN NOT NULL DEFAULT false,
    "withdrawnAt" TIMESTAMPTZ(3),
    "withdrawnById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicComment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AcademicCommentVersion" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "commentId" UUID NOT NULL,
    "subjectId" UUID,
    "text" TEXT NOT NULL,
    "shared" BOOLEAN NOT NULL,
    "forReport" BOOLEAN NOT NULL,
    "changedById" UUID NOT NULL,
    "changedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "AcademicCommentVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivitySettings" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "clubLimit" INTEGER,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ActivitySettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "HousePointReason" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "HousePointReason_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivityPointsRow" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "eventKind" "ActivityEventKind" NOT NULL,
    "place" INTEGER NOT NULL,
    "points" INTEGER NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ActivityPointsRow_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivityAwardType" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ActivityAwardType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivityPosition" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "for" "ActivityPositionFor" NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ActivityPosition_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivityCertificateTemplate" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "logoId" UUID,
    "participationWording" TEXT NOT NULL,
    "placeWording" TEXT NOT NULL,
    "awardWording" TEXT NOT NULL,
    "signatureLines" TEXT[],
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ActivityCertificateTemplate_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "House" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "colour" TEXT NOT NULL,
    "logoId" UUID,
    "state" "ActivityHouseState" NOT NULL DEFAULT 'ACTIVE',
    "retiredAt" TIMESTAMPTZ(3),
    "retiredById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "House_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "InChargeAssignment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "kind" "ActivityInChargeKind" NOT NULL,
    "houseId" UUID,
    "clubId" UUID,
    "eventId" UUID,
    "staffMemberId" UUID NOT NULL,
    "academicYearId" UUID,
    "endDate" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "InChargeAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "HousePlacement" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "houseId" UUID NOT NULL,
    "from" DATE NOT NULL,
    "to" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "HousePlacement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "HousePointEntry" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "houseId" UUID NOT NULL,
    "studentId" UUID,
    "points" INTEGER NOT NULL,
    "reasonId" UUID,
    "date" DATE NOT NULL,
    "eventId" UUID,
    "itemId" UUID,
    "note" TEXT,
    "reversesId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "HousePointEntry_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Club" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "kind" "ActivityClubKind" NOT NULL,
    "description" TEXT,
    "meetingDay" "CalendarWeekday",
    "meetingTime" TIME(0),
    "places" INTEGER,
    "state" "ActivityClubState" NOT NULL DEFAULT 'OPEN',
    "closedAt" TIMESTAMPTZ(3),
    "closedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Club_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ClubGrade" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "clubId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ClubGrade_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ClubRequest" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "clubId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "state" "ActivityClubRequestState" NOT NULL DEFAULT 'WAITING',
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ClubRequest_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ClubMembership" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "clubId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "from" DATE NOT NULL,
    "to" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ClubMembership_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ClubSession" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "clubId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "time" TIME(0),
    "place" TEXT,
    "note" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ClubSession_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ClubSessionAttendance" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "sessionId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "present" BOOLEAN NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ClubSessionAttendance_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivityPositionHolder" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "positionId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "houseId" UUID,
    "clubId" UUID,
    "from" DATE NOT NULL,
    "to" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "ActivityPositionHolder_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEvent" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "kind" "ActivityEventKind" NOT NULL,
    "start" TIMESTAMPTZ(3) NOT NULL,
    "end" TIMESTAMPTZ(3) NOT NULL,
    "venue" TEXT,
    "description" TEXT,
    "state" "ActivityEventState" NOT NULL DEFAULT 'DRAFT',
    "returnComment" TEXT,
    "cancelReason" TEXT,
    "submittedAt" TIMESTAMPTZ(3),
    "submittedById" UUID,
    "approvedAt" TIMESTAMPTZ(3),
    "approvedById" UUID,
    "cancelledAt" TIMESTAMPTZ(3),
    "cancelledById" UUID,
    "calendarEntryId" UUID,
    "registrationOpen" BOOLEAN NOT NULL DEFAULT false,
    "deadline" TIMESTAMPTZ(3),
    "places" INTEGER,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEvent_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEventAudience" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "eventId" UUID NOT NULL,
    "kind" "ActivityAudienceKind" NOT NULL,
    "sectionId" UUID,
    "gradeId" UUID,
    "classId" UUID,
    "clubId" UUID,
    "houseId" UUID,
    "personId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEventAudience_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEventEligibility" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "eventId" UUID NOT NULL,
    "gradeId" UUID,
    "houseId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEventEligibility_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEventRegistration" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "eventId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "state" "ActivityRegistrationState" NOT NULL DEFAULT 'REGISTERED',
    "registeredById" UUID NOT NULL,
    "cancelledAt" TIMESTAMPTZ(3),
    "cancelledById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEventRegistration_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEventConsent" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "eventId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "received" BOOLEAN NOT NULL,
    "date" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEventConsent_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEventItem" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "eventId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "houseLimit" INTEGER,
    "placesRecorded" INTEGER NOT NULL DEFAULT 3,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEventItem_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEventItemGrade" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "itemId" UUID NOT NULL,
    "gradeId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEventItemGrade_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEventItemEntrant" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "itemId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEventItemEntrant_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEventItemResult" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "itemId" UUID NOT NULL,
    "place" INTEGER NOT NULL,
    "studentId" UUID NOT NULL,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEventItemResult_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "SchoolEventReport" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "eventId" UUID NOT NULL,
    "text" TEXT NOT NULL,
    "writtenById" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "SchoolEventReport_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentAchievement" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "awardTypeId" UUID,
    "competition" TEXT,
    "level" "ActivityLevel" NOT NULL,
    "place" TEXT,
    "date" DATE NOT NULL,
    "note" TEXT,
    "eventId" UUID,
    "version" INTEGER NOT NULL DEFAULT 1,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentAchievement_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "StudentAchievementVersion" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "achievementId" UUID NOT NULL,
    "version" INTEGER NOT NULL,
    "studentId" UUID NOT NULL,
    "awardTypeId" UUID,
    "competition" TEXT,
    "level" "ActivityLevel" NOT NULL,
    "place" TEXT,
    "date" DATE NOT NULL,
    "note" TEXT,
    "eventId" UUID,
    "changedById" UUID,
    "changedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "StudentAchievementVersion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibrarySettings" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentLoanLimit" INTEGER NOT NULL DEFAULT 2,
    "staffLoanLimit" INTEGER NOT NULL DEFAULT 10,
    "loanLengthDays" INTEGER NOT NULL DEFAULT 14,
    "renewalLimit" INTEGER NOT NULL DEFAULT 1,
    "holdSchoolDays" INTEGER NOT NULL DEFAULT 3,
    "reservationLimit" INTEGER NOT NULL DEFAULT 2,
    "overdueStopsBorrowing" BOOLEAN NOT NULL DEFAULT false,
    "finesEnabled" BOOLEAN NOT NULL DEFAULT false,
    "fineDailyAmount" DECIMAL(14, 2),
    "fineGraceDays" INTEGER,
    "fineMaximumPerLoan" DECIMAL(14, 2),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibrarySettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryCategory" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryCategory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryShelf" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "archived" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryShelf_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryTitle" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "title" TEXT NOT NULL,
    "authors" TEXT[],
    "categoryId" UUID NOT NULL,
    "isbn" TEXT,
    "publisher" TEXT,
    "publicationYear" INTEGER,
    "language" TEXT,
    "description" TEXT,
    "coverId" UUID,
    "deweyNumber" TEXT,
    "reviewedAt" TIMESTAMPTZ(3),
    "reviewedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryTitle_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryBarcodeCounter" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "lastNumber" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryBarcodeCounter_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryBarcode" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "number" TEXT NOT NULL,
    "issuedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "issuedById" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryBarcode_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryCopy" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "titleId" UUID NOT NULL,
    "barcodeId" UUID NOT NULL,
    "shelfId" UUID NOT NULL,
    "condition" "LibraryCopyCondition" NOT NULL,
    "status" "LibraryCopyStatus" NOT NULL DEFAULT 'AVAILABLE',
    "forBorrowing" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryCopy_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryImport" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "fileId" UUID NOT NULL,
    "status" "LibraryImportStatus" NOT NULL DEFAULT 'CHECKED',
    "confirmedById" UUID,
    "confirmedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryImport_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryImportRow" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "importId" UUID NOT NULL,
    "position" INTEGER NOT NULL,
    "data" JSONB NOT NULL,
    "valid" BOOLEAN NOT NULL,
    "errors" JSONB NOT NULL DEFAULT '[]',
    "titleId" UUID,
    "copyId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryImportRow_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryLoan" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "copyId" UUID NOT NULL,
    "borrowerId" UUID NOT NULL,
    "issuedAt" TIMESTAMPTZ(3) NOT NULL,
    "issuedById" UUID NOT NULL,
    "dueDate" DATE NOT NULL,
    "status" "LibraryLoanStatus" NOT NULL DEFAULT 'OPEN',
    "returnedAt" TIMESTAMPTZ(3),
    "returnedById" UUID,
    "renewalCount" INTEGER NOT NULL DEFAULT 0,
    "overrideReason" TEXT,
    "overriddenRules" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "enteredLater" BOOLEAN NOT NULL DEFAULT false,
    "undoneAt" TIMESTAMPTZ(3),
    "undoneById" UUID,
    "copyStatusBefore" "LibraryCopyStatus" NOT NULL DEFAULT 'AVAILABLE',
    "reservationId" UUID,
    "displacedReservationId" UUID,
    "displacedHoldUntil" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryLoan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryRenewal" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "loanId" UUID NOT NULL,
    "renewedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "renewedById" UUID NOT NULL,
    "previousDueDate" DATE NOT NULL,
    "newDueDate" DATE NOT NULL,
    "enteredLater" BOOLEAN NOT NULL DEFAULT false,
    "overrideReason" TEXT,
    "overriddenRules" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryRenewal_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryExtraLoan" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "loanId" UUID NOT NULL,
    "reason" TEXT NOT NULL,
    "approvedById" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryExtraLoan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryTemporaryLimit" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "borrowerId" UUID NOT NULL,
    "limit" INTEGER NOT NULL,
    "reason" TEXT NOT NULL,
    "approvedById" UUID NOT NULL,
    "endDate" DATE NOT NULL,
    "endedEarlyAt" TIMESTAMPTZ(3),
    "endedEarlyById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryTemporaryLimit_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryReservation" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "titleId" UUID NOT NULL,
    "borrowerId" UUID NOT NULL,
    "placedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "placedById" UUID NOT NULL,
    "status" "LibraryReservationStatus" NOT NULL DEFAULT 'WAITING',
    "heldCopyId" UUID,
    "holdUntil" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryReservation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryCopyEvent" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "copyId" UUID NOT NULL,
    "type" "LibraryCopyEventType" NOT NULL,
    "note" TEXT,
    "loanId" UUID,
    "replacementNote" TEXT,
    "replacementCopyId" UUID,
    "replacementRecordedAt" TIMESTAMPTZ(3),
    "replacementRecordedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryCopyEvent_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryBlock" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "borrowerId" UUID NOT NULL,
    "copyEventId" UUID NOT NULL,
    "note" TEXT,
    "removedAt" TIMESTAMPTZ(3),
    "removedById" UUID,
    "removalReason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryBlock_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryFine" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "loanId" UUID NOT NULL,
    "lateSchoolDays" INTEGER NOT NULL,
    "dailyAmount" DECIMAL(14, 2) NOT NULL,
    "amount" DECIMAL(14, 2) NOT NULL,
    "cancelledAmount" DECIMAL(14, 2),
    "cancelReason" TEXT,
    "cancelledById" UUID,
    "cancelledAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryFine_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryFinePeriod" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "fromDate" DATE NOT NULL,
    "toDate" DATE,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryFinePeriod_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryFinePayment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "fineId" UUID NOT NULL,
    "amount" DECIMAL(14, 2) NOT NULL,
    "paidAt" TIMESTAMPTZ(3) NOT NULL,
    "recordedById" UUID NOT NULL,
    "fromFinance" BOOLEAN NOT NULL DEFAULT false,
    "cancelledAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryFinePayment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryStocktake" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "finishedAt" TIMESTAMPTZ(3),
    "finishedById" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryStocktake_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryStocktakeShelf" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "stocktakeId" UUID NOT NULL,
    "shelfId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryStocktakeShelf_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "LibraryStocktakeScan" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "stocktakeId" UUID NOT NULL,
    "barcode" TEXT NOT NULL,
    "shelfId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "LibraryStocktakeScan_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceFund" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "state" "FinanceListState" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceFund_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceChargeType" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "fundId" UUID NOT NULL,
    "period" "FinanceChargePeriod" NOT NULL,
    "system" BOOLEAN NOT NULL DEFAULT false,
    "state" "FinanceListState" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceChargeType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceFeeAmount" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "chargeTypeId" UUID NOT NULL,
    "yearId" UUID NOT NULL,
    "termId" UUID,
    "gradeId" UUID,
    "streamId" UUID,
    "amount" DECIMAL(14, 2) NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceFeeAmount_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceConcessionType" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "kind" "FinanceConcessionKind" NOT NULL,
    "value" DECIMAL(14, 2) NOT NULL,
    "state" "FinanceListState" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceConcessionType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceIncomeCategory" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "state" "FinanceListState" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceIncomeCategory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceExpenseCategory" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "name" TEXT NOT NULL,
    "state" "FinanceListState" NOT NULL DEFAULT 'ACTIVE',
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceExpenseCategory_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceSettings" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "receiptPrefix" TEXT,
    "receiptMinDigits" INTEGER NOT NULL DEFAULT 5,
    "expenseApprovalLimit" DECIMAL(14, 2),
    "libraryFineFundId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceSettings_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceCounter" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "kind" "FinanceCounterKind" NOT NULL,
    "last" INTEGER NOT NULL DEFAULT 0,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceCounter_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceCharge" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "chargeTypeId" UUID NOT NULL,
    "fundId" UUID NOT NULL,
    "yearId" UUID,
    "termId" UUID,
    "period" "FinanceChargePeriod" NOT NULL,
    "amount" DECIMAL(14, 2) NOT NULL,
    "dueDate" DATE NOT NULL,
    "source" "FinanceChargeSource" NOT NULL,
    "note" TEXT,
    "libraryFineId" UUID,
    "issuedById" UUID,
    "state" "FinanceChargeState" NOT NULL DEFAULT 'OPEN',
    "cancelReason" TEXT,
    "cancelledById" UUID,
    "cancelledAt" TIMESTAMPTZ(3),
    "waivedAmount" DECIMAL(14, 2),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceCharge_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceConcession" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "typeId" UUID NOT NULL,
    "kind" "FinanceConcessionKind" NOT NULL,
    "value" DECIMAL(14, 2) NOT NULL,
    "startsInTermId" UUID,
    "startsInYearId" UUID,
    "endsOn" DATE,
    "reason" TEXT NOT NULL,
    "appliesToOpen" BOOLEAN NOT NULL,
    "state" "FinanceConcessionState" NOT NULL DEFAULT 'PROPOSED',
    "proposedById" UUID NOT NULL,
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "declineReason" TEXT,
    "endedById" UUID,
    "endedAt" TIMESTAMPTZ(3),
    "endReason" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceConcession_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceConcessionChargeType" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "concessionId" UUID NOT NULL,
    "chargeTypeId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceConcessionChargeType_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceReceipt" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "number" INTEGER NOT NULL DEFAULT 0,
    "text" TEXT NOT NULL DEFAULT '',
    "kind" "FinanceReceiptKind" NOT NULL,
    "state" "FinanceEntryState" NOT NULL DEFAULT 'VALID',
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceReceipt_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinancePayment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "amount" DECIMAL(14, 2) NOT NULL,
    "date" DATE NOT NULL,
    "method" "FinancePaymentMethod" NOT NULL,
    "bankSlip" TEXT,
    "payerName" TEXT NOT NULL,
    "receiptId" UUID NOT NULL,
    "state" "FinanceEntryState" NOT NULL DEFAULT 'VALID',
    "cancelReason" TEXT,
    "cancelledById" UUID,
    "cancelledAt" TIMESTAMPTZ(3),
    "recordedById" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinancePayment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinancePaymentAllocation" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "paymentId" UUID NOT NULL,
    "chargeId" UUID NOT NULL,
    "amount" DECIMAL(14, 2) NOT NULL,
    "atReceipt" BOOLEAN NOT NULL DEFAULT false,
    "releasedAt" TIMESTAMPTZ(3),
    "libraryFinePaymentId" UUID,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinancePaymentAllocation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceOtherIncome" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "fundId" UUID NOT NULL,
    "categoryId" UUID NOT NULL,
    "date" DATE NOT NULL,
    "amount" DECIMAL(14, 2) NOT NULL,
    "payerName" TEXT NOT NULL,
    "method" "FinancePaymentMethod" NOT NULL,
    "description" TEXT,
    "receiptId" UUID NOT NULL,
    "state" "FinanceEntryState" NOT NULL DEFAULT 'VALID',
    "cancelReason" TEXT,
    "cancelledById" UUID,
    "cancelledAt" TIMESTAMPTZ(3),
    "recordedById" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceOtherIncome_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceRefund" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "studentId" UUID NOT NULL,
    "paymentId" UUID,
    "amount" DECIMAL(14, 2) NOT NULL,
    "reason" TEXT NOT NULL,
    "state" "FinanceRefundState" NOT NULL DEFAULT 'PROPOSED',
    "proposedById" UUID NOT NULL,
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "declineReason" TEXT,
    "paidOn" DATE,
    "paidBy" "FinanceRefundMethod",
    "reference" TEXT,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceRefund_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceExpense" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "number" TEXT NOT NULL DEFAULT '',
    "fundId" UUID NOT NULL,
    "categoryId" UUID NOT NULL,
    "payee" TEXT NOT NULL,
    "date" DATE NOT NULL,
    "amount" DECIMAL(14, 2) NOT NULL,
    "description" TEXT,
    "reference" TEXT,
    "billId" UUID,
    "state" "FinanceExpenseState" NOT NULL DEFAULT 'WAITING',
    "recordedById" UUID NOT NULL,
    "decidedById" UUID,
    "decidedAt" TIMESTAMPTZ(3),
    "cancelReason" TEXT,
    "cancelledById" UUID,
    "cancelledAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceExpense_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceBudget" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "fundId" UUID NOT NULL,
    "yearId" UUID NOT NULL,
    "categoryId" UUID NOT NULL,
    "amount" DECIMAL(14, 2) NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceBudget_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FinanceMonthClosing" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "month" DATE NOT NULL,
    "state" "FinanceMonthState" NOT NULL DEFAULT 'CLOSED',
    "closedById" UUID NOT NULL,
    "closedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "reopenedById" UUID,
    "reopenReason" TEXT,
    "reopenedAt" TIMESTAMPTZ(3),
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "FinanceMonthClosing_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Department" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Department_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DepartmentHeadAssignment" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "DepartmentHeadAssignment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Notification" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Notification_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Announcement" (
    "id" UUID NOT NULL,
    "schoolId" UUID NOT NULL,
    "createdAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "createdById" UUID,
    "updatedAt" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedById" UUID,

    CONSTRAINT "Announcement_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "School_code_key" ON "School"("code");

-- CreateIndex
CREATE INDEX "SchoolExport_schoolId_createdAt_idx" ON "SchoolExport"("schoolId", "createdAt");

-- CreateIndex
CREATE INDEX "SchoolDeletion_schoolId_status_idx" ON "SchoolDeletion"("schoolId", "status");

-- CreateIndex
CREATE INDEX "SchoolDeletion_exportId_idx" ON "SchoolDeletion"("exportId");

-- CreateIndex
CREATE INDEX "SchoolDeletion_scheduledById_idx" ON "SchoolDeletion"("scheduledById");

-- CreateIndex
CREATE INDEX "SchoolDeletion_cancelledById_idx" ON "SchoolDeletion"("cancelledById");

-- CreateIndex
CREATE INDEX "SchoolDeletion_deletedById_idx" ON "SchoolDeletion"("deletedById");

-- CreateIndex
CREATE INDEX "PlatformActivityEntry_time_idx" ON "PlatformActivityEntry"("time");

-- CreateIndex
CREATE INDEX "PlatformActivityEntry_schoolId_time_idx" ON "PlatformActivityEntry"("schoolId", "time");

-- CreateIndex
CREATE INDEX "PlatformActivityEntry_platformAdminId_idx" ON "PlatformActivityEntry"("platformAdminId");

-- CreateIndex
CREATE INDEX "NationalHoliday_year_date_idx" ON "NationalHoliday"("year", "date");

-- CreateIndex
CREATE INDEX "PlatformNotice_state_startsAt_endsAt_idx" ON "PlatformNotice"("state", "startsAt", "endsAt");

-- CreateIndex
CREATE INDEX "PlatformNotice_postedById_idx" ON "PlatformNotice"("postedById");

-- CreateIndex
CREATE INDEX "PlatformNotice_withdrawnById_idx" ON "PlatformNotice"("withdrawnById");

-- CreateIndex
CREATE INDEX "PlatformNoticeSchool_schoolId_idx" ON "PlatformNoticeSchool"("schoolId");

-- CreateIndex
CREATE INDEX "PlatformErrorEvent_occurredAt_kind_idx" ON "PlatformErrorEvent"("occurredAt", "kind");

-- CreateIndex
CREATE UNIQUE INDEX "Account_schoolId_personId_key" ON "Account"("schoolId", "personId");

-- CreateIndex
CREATE INDEX "Account_schoolId_signInEmail_idx" ON "Account"("schoolId", "signInEmail");

-- CreateIndex
CREATE UNIQUE INDEX "EmailLink_tokenHash_key" ON "EmailLink"("tokenHash");

-- CreateIndex
CREATE INDEX "EmailLink_accountId_idx" ON "EmailLink"("accountId");

-- CreateIndex
CREATE UNIQUE INDEX "Session_tokenHash_key" ON "Session"("tokenHash");

-- CreateIndex
CREATE INDEX "Session_accountId_endedAt_idx" ON "Session"("accountId", "endedAt");

-- CreateIndex
CREATE UNIQUE INDEX "SignInChallenge_tokenHash_key" ON "SignInChallenge"("tokenHash");

-- CreateIndex
CREATE INDEX "SignInChallenge_accountId_idx" ON "SignInChallenge"("accountId");

-- CreateIndex
CREATE UNIQUE INDEX "KnownDevice_accountId_deviceHash_key" ON "KnownDevice"("accountId", "deviceHash");

-- CreateIndex
CREATE UNIQUE INDEX "IdempotencyKey_schoolId_id_key" ON "IdempotencyKey"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "IdempotencyKey_schoolId_accountId_key_key" ON "IdempotencyKey"("schoolId", "accountId", "key");

-- CreateIndex
CREATE INDEX "IdempotencyKey_accountId_idx" ON "IdempotencyKey"("accountId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicYear_schoolId_id_key" ON "AcademicYear"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicYear_schoolId_startDate_idx" ON "AcademicYear"("schoolId", "startDate");

-- CreateIndex
CREATE UNIQUE INDEX "Term_schoolId_id_key" ON "Term"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Term_schoolId_academicYearId_name_key" ON "Term"("schoolId", "academicYearId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "Grade_schoolId_id_key" ON "Grade"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Grade_schoolId_name_key" ON "Grade"("schoolId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "Stream_schoolId_id_key" ON "Stream"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Stream_schoolId_name_key" ON "Stream"("schoolId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "Section_schoolId_id_key" ON "Section"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Section_schoolId_name_key" ON "Section"("schoolId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "SectionGrade_schoolId_id_key" ON "SectionGrade"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SectionGrade_schoolId_sectionId_gradeId_key" ON "SectionGrade"("schoolId", "sectionId", "gradeId");

-- CreateIndex
CREATE INDEX "SectionGrade_schoolId_gradeId_idx" ON "SectionGrade"("schoolId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "SectionStream_schoolId_id_key" ON "SectionStream"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SectionStream_schoolId_sectionId_streamId_key" ON "SectionStream"("schoolId", "sectionId", "streamId");

-- CreateIndex
CREATE INDEX "SectionStream_schoolId_streamId_idx" ON "SectionStream"("schoolId", "streamId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolClass_schoolId_id_key" ON "SchoolClass"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolClass_schoolId_academicYearId_gradeId_name_key" ON "SchoolClass"("schoolId", "academicYearId", "gradeId", "name");

-- CreateIndex
CREATE INDEX "SchoolClass_schoolId_gradeId_idx" ON "SchoolClass"("schoolId", "gradeId");

-- CreateIndex
CREATE INDEX "SchoolClass_schoolId_streamId_idx" ON "SchoolClass"("schoolId", "streamId");

-- CreateIndex
CREATE UNIQUE INDEX "Subject_schoolId_id_key" ON "Subject"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Subject_schoolId_name_key" ON "Subject"("schoolId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "Subject_schoolId_shortCode_key" ON "Subject"("schoolId", "shortCode");

-- CreateIndex
CREATE UNIQUE INDEX "SubjectGrade_schoolId_id_key" ON "SubjectGrade"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SubjectGrade_schoolId_subjectId_gradeId_key" ON "SubjectGrade"("schoolId", "subjectId", "gradeId");

-- CreateIndex
CREATE INDEX "SubjectGrade_schoolId_gradeId_idx" ON "SubjectGrade"("schoolId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "Room_schoolId_id_key" ON "Room"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Room_schoolId_name_key" ON "Room"("schoolId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "Preset_schoolId_id_key" ON "Preset"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Preset_schoolId_name_key" ON "Preset"("schoolId", "name");

-- CreateIndex
CREATE UNIQUE INDEX "Preset_schoolId_key_key" ON "Preset"("schoolId", "key");

-- CreateIndex
CREATE INDEX "Preset_schoolId_copiedFromId_idx" ON "Preset"("schoolId", "copiedFromId");

-- CreateIndex
CREATE UNIQUE INDEX "PresetItem_schoolId_id_key" ON "PresetItem"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "PresetItem_schoolId_presetId_capability_scopeKind_key" ON "PresetItem"("schoolId", "presetId", "capability", "scopeKind");

-- CreateIndex
CREATE UNIQUE INDEX "AssignmentPreset_schoolId_id_key" ON "AssignmentPreset"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AssignmentPreset_schoolId_assignmentKind_key" ON "AssignmentPreset"("schoolId", "assignmentKind");

-- CreateIndex
CREATE INDEX "AssignmentPreset_schoolId_presetId_idx" ON "AssignmentPreset"("schoolId", "presetId");

-- CreateIndex
CREATE UNIQUE INDEX "Grant_schoolId_id_key" ON "Grant"("schoolId", "id");

-- CreateIndex
CREATE INDEX "Grant_schoolId_personId_removedAt_idx" ON "Grant"("schoolId", "personId", "removedAt");

-- CreateIndex
CREATE INDEX "Grant_schoolId_capability_removedAt_idx" ON "Grant"("schoolId", "capability", "removedAt");

-- CreateIndex
CREATE INDEX "Grant_schoolId_classId_idx" ON "Grant"("schoolId", "classId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_gradeId_idx" ON "Grant"("schoolId", "gradeId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_streamId_idx" ON "Grant"("schoolId", "streamId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_sectionId_idx" ON "Grant"("schoolId", "sectionId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_subjectId_idx" ON "Grant"("schoolId", "subjectId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_houseId_idx" ON "Grant"("schoolId", "houseId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_clubId_idx" ON "Grant"("schoolId", "clubId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_eventId_idx" ON "Grant"("schoolId", "eventId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_departmentId_idx" ON "Grant"("schoolId", "departmentId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_scopeSubjectId_idx" ON "Grant"("schoolId", "scopeSubjectId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_presetId_idx" ON "Grant"("schoolId", "presetId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_classTeacherAssignmentId_idx" ON "Grant"("schoolId", "classTeacherAssignmentId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_subjectAssignmentId_idx" ON "Grant"("schoolId", "subjectAssignmentId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_sectionHeadAssignmentId_idx" ON "Grant"("schoolId", "sectionHeadAssignmentId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_coordinatorAssignmentId_idx" ON "Grant"("schoolId", "coordinatorAssignmentId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_departmentHeadAssignmentId_idx" ON "Grant"("schoolId", "departmentHeadAssignmentId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_inChargeAssignmentId_idx" ON "Grant"("schoolId", "inChargeAssignmentId");

-- CreateIndex
CREATE INDEX "Grant_schoolId_registerReliefAssignmentId_idx" ON "Grant"("schoolId", "registerReliefAssignmentId");

-- CreateIndex
CREATE INDEX "Grant_removedById_idx" ON "Grant"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "GrantScopeGrade_schoolId_id_key" ON "GrantScopeGrade"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "GrantScopeGrade_schoolId_grantId_gradeId_key" ON "GrantScopeGrade"("schoolId", "grantId", "gradeId");

-- CreateIndex
CREATE INDEX "GrantScopeGrade_schoolId_gradeId_idx" ON "GrantScopeGrade"("schoolId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "StoredFile_storageKey_key" ON "StoredFile"("storageKey");

-- CreateIndex
CREATE UNIQUE INDEX "StoredFile_schoolId_id_key" ON "StoredFile"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StoredFile_schoolId_removedAt_idx" ON "StoredFile"("schoolId", "removedAt");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityEntry_schoolId_id_key" ON "ActivityEntry"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ActivityEntry_schoolId_time_idx" ON "ActivityEntry"("schoolId", "time");

-- CreateIndex
CREATE INDEX "ActivityEntry_schoolId_actorId_time_idx" ON "ActivityEntry"("schoolId", "actorId", "time");

-- CreateIndex
CREATE INDEX "ActivityEntry_schoolId_recordKind_recordId_time_idx" ON "ActivityEntry"("schoolId", "recordKind", "recordId", "time");

-- CreateIndex
CREATE INDEX "ActivityEntry_schoolId_action_time_idx" ON "ActivityEntry"("schoolId", "action", "time");

-- CreateIndex
CREATE INDEX "ActivityEntry_actorId_idx" ON "ActivityEntry"("actorId");

-- CreateIndex
CREATE UNIQUE INDEX "Person_paideonId_key" ON "Person"("paideonId");

-- CreateIndex
CREATE UNIQUE INDEX "Person_schoolId_id_key" ON "Person"("schoolId", "id");

-- CreateIndex
CREATE INDEX "Person_schoolId_fullName_idx" ON "Person"("schoolId", "fullName");

-- CreateIndex
CREATE INDEX "Person_schoolId_libraryCardNumber_idx" ON "Person"("schoolId", "libraryCardNumber");

-- CreateIndex
CREATE INDEX "Person_schoolId_photoId_idx" ON "Person"("schoolId", "photoId");

-- CreateIndex
CREATE UNIQUE INDEX "PaideonIdCounter_schoolId_id_key" ON "PaideonIdCounter"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "PaideonIdCounter_schoolId_personType_key" ON "PaideonIdCounter"("schoolId", "personType");

-- CreateIndex
CREATE UNIQUE INDEX "RetiredPaideonId_paideonId_key" ON "RetiredPaideonId"("paideonId");

-- CreateIndex
CREATE UNIQUE INDEX "RetiredPaideonId_schoolId_id_key" ON "RetiredPaideonId"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Student_personId_key" ON "Student"("personId");

-- CreateIndex
CREATE UNIQUE INDEX "Student_schoolId_id_key" ON "Student"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Student_schoolId_personId_key" ON "Student"("schoolId", "personId");

-- CreateIndex
CREATE INDEX "Student_schoolId_state_idx" ON "Student"("schoolId", "state");

-- CreateIndex
CREATE INDEX "Student_schoolId_admissionNumber_idx" ON "Student"("schoolId", "admissionNumber");

-- CreateIndex
CREATE INDEX "Student_schoolId_gradeAtAdmissionId_idx" ON "Student"("schoolId", "gradeAtAdmissionId");

-- CreateIndex
CREATE UNIQUE INDEX "StudentAdmissionNumber_schoolId_id_key" ON "StudentAdmissionNumber"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentAdmissionNumber_schoolId_studentId_idx" ON "StudentAdmissionNumber"("schoolId", "studentId");

-- CreateIndex
CREATE UNIQUE INDEX "Guardian_schoolId_id_key" ON "Guardian"("schoolId", "id");

-- CreateIndex
CREATE INDEX "Guardian_schoolId_studentId_idx" ON "Guardian"("schoolId", "studentId");

-- CreateIndex
CREATE UNIQUE INDEX "ClassMembership_schoolId_id_key" ON "ClassMembership"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ClassMembership_schoolId_studentId_startDate_idx" ON "ClassMembership"("schoolId", "studentId", "startDate");

-- CreateIndex
CREATE INDEX "ClassMembership_schoolId_classId_endDate_idx" ON "ClassMembership"("schoolId", "classId", "endDate");

-- CreateIndex
CREATE UNIQUE INDEX "StudentDocumentType_schoolId_id_key" ON "StudentDocumentType"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StudentDocument_schoolId_id_key" ON "StudentDocument"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentDocument_schoolId_studentId_idx" ON "StudentDocument"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "StudentDocument_schoolId_typeId_idx" ON "StudentDocument"("schoolId", "typeId");

-- CreateIndex
CREATE INDEX "StudentDocument_schoolId_fileId_idx" ON "StudentDocument"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "StudentDocument_removedById_idx" ON "StudentDocument"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "StudentDocumentDeletion_schoolId_id_key" ON "StudentDocumentDeletion"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentDocumentDeletion_schoolId_studentId_idx" ON "StudentDocumentDeletion"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "StudentDocumentDeletion_schoolId_typeId_idx" ON "StudentDocumentDeletion"("schoolId", "typeId");

-- CreateIndex
CREATE INDEX "StudentDocumentDeletion_deletedById_idx" ON "StudentDocumentDeletion"("deletedById");

-- CreateIndex
CREATE UNIQUE INDEX "StudentSubmission_schoolId_id_key" ON "StudentSubmission"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentSubmission_schoolId_decision_createdAt_idx" ON "StudentSubmission"("schoolId", "decision", "createdAt");

-- CreateIndex
CREATE INDEX "StudentSubmission_schoolId_studentId_idx" ON "StudentSubmission"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "StudentSubmission_submittedById_idx" ON "StudentSubmission"("submittedById");

-- CreateIndex
CREATE INDEX "StudentSubmission_decidedById_idx" ON "StudentSubmission"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "StudentEditor_schoolId_id_key" ON "StudentEditor"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StudentEditor_schoolId_studentId_accountId_key" ON "StudentEditor"("schoolId", "studentId", "accountId");

-- CreateIndex
CREATE INDEX "StudentEditor_accountId_idx" ON "StudentEditor"("accountId");

-- CreateIndex
CREATE UNIQUE INDEX "StudentChangeRequest_schoolId_id_key" ON "StudentChangeRequest"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentChangeRequest_schoolId_status_createdAt_idx" ON "StudentChangeRequest"("schoolId", "status", "createdAt");

-- CreateIndex
CREATE INDEX "StudentChangeRequest_schoolId_studentId_idx" ON "StudentChangeRequest"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "StudentChangeRequest_requestedById_idx" ON "StudentChangeRequest"("requestedById");

-- CreateIndex
CREATE INDEX "StudentChangeRequest_decidedById_idx" ON "StudentChangeRequest"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "StudentImport_schoolId_id_key" ON "StudentImport"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentImport_schoolId_status_expiresAt_idx" ON "StudentImport"("schoolId", "status", "expiresAt");

-- CreateIndex
CREATE INDEX "StudentImport_schoolId_fileId_idx" ON "StudentImport"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "StudentImport_confirmedById_idx" ON "StudentImport"("confirmedById");

-- CreateIndex
CREATE UNIQUE INDEX "StudentImportItem_schoolId_id_key" ON "StudentImportItem"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StudentImportItem_schoolId_importId_position_key" ON "StudentImportItem"("schoolId", "importId", "position");

-- CreateIndex
CREATE INDEX "StudentImportItem_schoolId_fileId_idx" ON "StudentImportItem"("schoolId", "fileId");

-- CreateIndex
CREATE UNIQUE INDEX "StudentPromotion_schoolId_id_key" ON "StudentPromotion"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentPromotion_schoolId_fromYearId_idx" ON "StudentPromotion"("schoolId", "fromYearId");

-- CreateIndex
CREATE INDEX "StudentPromotion_schoolId_toYearId_idx" ON "StudentPromotion"("schoolId", "toYearId");

-- CreateIndex
CREATE INDEX "StudentPromotion_approvedById_idx" ON "StudentPromotion"("approvedById");

-- CreateIndex
CREATE INDEX "StudentPromotion_undoneById_idx" ON "StudentPromotion"("undoneById");

-- CreateIndex
CREATE UNIQUE INDEX "StudentPromotionItem_schoolId_id_key" ON "StudentPromotionItem"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StudentPromotionItem_schoolId_promotionId_studentId_key" ON "StudentPromotionItem"("schoolId", "promotionId", "studentId");

-- CreateIndex
CREATE INDEX "StudentPromotionItem_schoolId_studentId_idx" ON "StudentPromotionItem"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "StudentPromotionItem_schoolId_fromClassId_idx" ON "StudentPromotionItem"("schoolId", "fromClassId");

-- CreateIndex
CREATE INDEX "StudentPromotionItem_schoolId_toClassId_idx" ON "StudentPromotionItem"("schoolId", "toClassId");

-- CreateIndex
CREATE INDEX "StudentPromotionItem_schoolId_endedMembershipId_idx" ON "StudentPromotionItem"("schoolId", "endedMembershipId");

-- CreateIndex
CREATE INDEX "StudentPromotionItem_schoolId_startedMembershipId_idx" ON "StudentPromotionItem"("schoolId", "startedMembershipId");

-- CreateIndex
CREATE UNIQUE INDEX "StudentLeaving_schoolId_id_key" ON "StudentLeaving"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentLeaving_schoolId_studentId_createdAt_idx" ON "StudentLeaving"("schoolId", "studentId", "createdAt");

-- CreateIndex
CREATE INDEX "StudentLeaving_schoolId_kind_date_idx" ON "StudentLeaving"("schoolId", "kind", "date");

-- CreateIndex
CREATE INDEX "StudentLeaving_schoolId_promotionId_idx" ON "StudentLeaving"("schoolId", "promotionId");

-- CreateIndex
CREATE INDEX "StudentLeaving_schoolId_membershipId_idx" ON "StudentLeaving"("schoolId", "membershipId");

-- CreateIndex
CREATE INDEX "StudentLeaving_undoneById_idx" ON "StudentLeaving"("undoneById");

-- CreateIndex
CREATE UNIQUE INDEX "StudentReturn_schoolId_id_key" ON "StudentReturn"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentReturn_schoolId_studentId_idx" ON "StudentReturn"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "StudentReturn_endedById_idx" ON "StudentReturn"("endedById");

-- CreateIndex
CREATE UNIQUE INDEX "StudentSettings_schoolId_id_key" ON "StudentSettings"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StudentSettings_schoolId_key" ON "StudentSettings"("schoolId");

-- CreateIndex
CREATE INDEX "StudentSettings_schoolId_firstEmailGradeId_idx" ON "StudentSettings"("schoolId", "firstEmailGradeId");

-- CreateIndex
CREATE UNIQUE INDEX "StaffEmploymentType_schoolId_id_key" ON "StaffEmploymentType"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StaffMember_personId_key" ON "StaffMember"("personId");

-- CreateIndex
CREATE UNIQUE INDEX "StaffMember_schoolId_id_key" ON "StaffMember"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StaffMember_schoolId_personId_key" ON "StaffMember"("schoolId", "personId");

-- CreateIndex
CREATE INDEX "StaffMember_schoolId_state_idx" ON "StaffMember"("schoolId", "state");

-- CreateIndex
CREATE INDEX "StaffMember_schoolId_employeeId_idx" ON "StaffMember"("schoolId", "employeeId");

-- CreateIndex
CREATE INDEX "StaffMember_schoolId_jobTitle_idx" ON "StaffMember"("schoolId", "jobTitle");

-- CreateIndex
CREATE INDEX "StaffMember_schoolId_employmentTypeId_idx" ON "StaffMember"("schoolId", "employmentTypeId");

-- CreateIndex
CREATE UNIQUE INDEX "StaffEmployeeIdHistory_schoolId_id_key" ON "StaffEmployeeIdHistory"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffEmployeeIdHistory_schoolId_staffMemberId_idx" ON "StaffEmployeeIdHistory"("schoolId", "staffMemberId");

-- CreateIndex
CREATE UNIQUE INDEX "StaffTypeChange_schoolId_id_key" ON "StaffTypeChange"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffTypeChange_schoolId_staffMemberId_idx" ON "StaffTypeChange"("schoolId", "staffMemberId");

-- CreateIndex
CREATE UNIQUE INDEX "StaffQualification_schoolId_id_key" ON "StaffQualification"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffQualification_schoolId_staffMemberId_idx" ON "StaffQualification"("schoolId", "staffMemberId");

-- CreateIndex
CREATE INDEX "StaffQualification_schoolId_fileId_idx" ON "StaffQualification"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "StaffQualification_removedById_idx" ON "StaffQualification"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffDocumentType_schoolId_id_key" ON "StaffDocumentType"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StaffDocument_schoolId_id_key" ON "StaffDocument"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffDocument_schoolId_staffMemberId_idx" ON "StaffDocument"("schoolId", "staffMemberId");

-- CreateIndex
CREATE INDEX "StaffDocument_schoolId_typeId_idx" ON "StaffDocument"("schoolId", "typeId");

-- CreateIndex
CREATE INDEX "StaffDocument_schoolId_fileId_idx" ON "StaffDocument"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "StaffDocument_removedById_idx" ON "StaffDocument"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffDocumentDeletion_schoolId_id_key" ON "StaffDocumentDeletion"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffDocumentDeletion_schoolId_staffMemberId_idx" ON "StaffDocumentDeletion"("schoolId", "staffMemberId");

-- CreateIndex
CREATE INDEX "StaffDocumentDeletion_schoolId_typeId_idx" ON "StaffDocumentDeletion"("schoolId", "typeId");

-- CreateIndex
CREATE INDEX "StaffDocumentDeletion_deletedById_idx" ON "StaffDocumentDeletion"("deletedById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffSubmission_schoolId_id_key" ON "StaffSubmission"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffSubmission_schoolId_decision_createdAt_idx" ON "StaffSubmission"("schoolId", "decision", "createdAt");

-- CreateIndex
CREATE INDEX "StaffSubmission_schoolId_staffMemberId_idx" ON "StaffSubmission"("schoolId", "staffMemberId");

-- CreateIndex
CREATE INDEX "StaffSubmission_submittedById_idx" ON "StaffSubmission"("submittedById");

-- CreateIndex
CREATE INDEX "StaffSubmission_decidedById_idx" ON "StaffSubmission"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffEditor_schoolId_id_key" ON "StaffEditor"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StaffEditor_schoolId_staffMemberId_accountId_key" ON "StaffEditor"("schoolId", "staffMemberId", "accountId");

-- CreateIndex
CREATE INDEX "StaffEditor_accountId_idx" ON "StaffEditor"("accountId");

-- CreateIndex
CREATE UNIQUE INDEX "StaffChangeRequest_schoolId_id_key" ON "StaffChangeRequest"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffChangeRequest_schoolId_status_createdAt_idx" ON "StaffChangeRequest"("schoolId", "status", "createdAt");

-- CreateIndex
CREATE INDEX "StaffChangeRequest_schoolId_staffMemberId_idx" ON "StaffChangeRequest"("schoolId", "staffMemberId");

-- CreateIndex
CREATE INDEX "StaffChangeRequest_requestedById_idx" ON "StaffChangeRequest"("requestedById");

-- CreateIndex
CREATE INDEX "StaffChangeRequest_decidedById_idx" ON "StaffChangeRequest"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffImport_schoolId_id_key" ON "StaffImport"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffImport_schoolId_status_expiresAt_idx" ON "StaffImport"("schoolId", "status", "expiresAt");

-- CreateIndex
CREATE INDEX "StaffImport_schoolId_fileId_idx" ON "StaffImport"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "StaffImport_confirmedById_idx" ON "StaffImport"("confirmedById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffImportItem_schoolId_id_key" ON "StaffImportItem"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StaffImportItem_schoolId_importId_position_key" ON "StaffImportItem"("schoolId", "importId", "position");

-- CreateIndex
CREATE INDEX "StaffImportItem_schoolId_fileId_idx" ON "StaffImportItem"("schoolId", "fileId");

-- CreateIndex
CREATE UNIQUE INDEX "ClassTeacherAssignment_schoolId_id_key" ON "ClassTeacherAssignment"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ClassTeacherAssignment_schoolId_staffMemberId_startDate_idx" ON "ClassTeacherAssignment"("schoolId", "staffMemberId", "startDate");

-- CreateIndex
CREATE INDEX "ClassTeacherAssignment_schoolId_classId_startDate_idx" ON "ClassTeacherAssignment"("schoolId", "classId", "startDate");

-- CreateIndex
CREATE UNIQUE INDEX "SubjectAssignment_schoolId_id_key" ON "SubjectAssignment"("schoolId", "id");

-- CreateIndex
CREATE INDEX "SubjectAssignment_schoolId_staffMemberId_startDate_idx" ON "SubjectAssignment"("schoolId", "staffMemberId", "startDate");

-- CreateIndex
CREATE INDEX "SubjectAssignment_schoolId_classId_subjectId_idx" ON "SubjectAssignment"("schoolId", "classId", "subjectId");

-- CreateIndex
CREATE INDEX "SubjectAssignment_schoolId_subjectId_idx" ON "SubjectAssignment"("schoolId", "subjectId");

-- CreateIndex
CREATE UNIQUE INDEX "SectionHeadAssignment_schoolId_id_key" ON "SectionHeadAssignment"("schoolId", "id");

-- CreateIndex
CREATE INDEX "SectionHeadAssignment_schoolId_staffMemberId_startDate_idx" ON "SectionHeadAssignment"("schoolId", "staffMemberId", "startDate");

-- CreateIndex
CREATE INDEX "SectionHeadAssignment_schoolId_sectionId_startDate_idx" ON "SectionHeadAssignment"("schoolId", "sectionId", "startDate");

-- CreateIndex
CREATE UNIQUE INDEX "CoordinatorAssignment_schoolId_id_key" ON "CoordinatorAssignment"("schoolId", "id");

-- CreateIndex
CREATE INDEX "CoordinatorAssignment_schoolId_staffMemberId_startDate_idx" ON "CoordinatorAssignment"("schoolId", "staffMemberId", "startDate");

-- CreateIndex
CREATE INDEX "CoordinatorAssignment_schoolId_subjectId_startDate_idx" ON "CoordinatorAssignment"("schoolId", "subjectId", "startDate");

-- CreateIndex
CREATE UNIQUE INDEX "CoordinatorAssignmentGrade_schoolId_id_key" ON "CoordinatorAssignmentGrade"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "CoordinatorAssignmentGrade_schoolId_assignmentId_gradeId_key" ON "CoordinatorAssignmentGrade"("schoolId", "assignmentId", "gradeId");

-- CreateIndex
CREATE INDEX "CoordinatorAssignmentGrade_schoolId_gradeId_idx" ON "CoordinatorAssignmentGrade"("schoolId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "StaffAttendanceDay_schoolId_id_key" ON "StaffAttendanceDay"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StaffAttendanceDay_schoolId_staffMemberId_date_key" ON "StaffAttendanceDay"("schoolId", "staffMemberId", "date");

-- CreateIndex
CREATE INDEX "StaffAttendanceDay_schoolId_date_idx" ON "StaffAttendanceDay"("schoolId", "date");

-- CreateIndex
CREATE UNIQUE INDEX "StaffLeaveType_schoolId_id_key" ON "StaffLeaveType"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StaffLeaveRequest_schoolId_id_key" ON "StaffLeaveRequest"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffLeaveRequest_schoolId_staffMemberId_firstDate_idx" ON "StaffLeaveRequest"("schoolId", "staffMemberId", "firstDate");

-- CreateIndex
CREATE INDEX "StaffLeaveRequest_schoolId_status_firstDate_idx" ON "StaffLeaveRequest"("schoolId", "status", "firstDate");

-- CreateIndex
CREATE INDEX "StaffLeaveRequest_schoolId_typeId_idx" ON "StaffLeaveRequest"("schoolId", "typeId");

-- CreateIndex
CREATE INDEX "StaffLeaveRequest_decidedById_idx" ON "StaffLeaveRequest"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffLeaveChange_schoolId_id_key" ON "StaffLeaveChange"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffLeaveChange_schoolId_requestId_createdAt_idx" ON "StaffLeaveChange"("schoolId", "requestId", "createdAt");

-- CreateIndex
CREATE INDEX "StaffLeaveChange_changedById_idx" ON "StaffLeaveChange"("changedById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffLeaving_schoolId_id_key" ON "StaffLeaving"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffLeaving_schoolId_staffMemberId_createdAt_idx" ON "StaffLeaving"("schoolId", "staffMemberId", "createdAt");

-- CreateIndex
CREATE INDEX "StaffLeaving_undoneById_idx" ON "StaffLeaving"("undoneById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffReturn_schoolId_id_key" ON "StaffReturn"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffReturn_schoolId_staffMemberId_idx" ON "StaffReturn"("schoolId", "staffMemberId");

-- CreateIndex
CREATE INDEX "StaffReturn_endedById_idx" ON "StaffReturn"("endedById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffPerformanceNote_schoolId_id_key" ON "StaffPerformanceNote"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffPerformanceNote_schoolId_staffMemberId_date_idx" ON "StaffPerformanceNote"("schoolId", "staffMemberId", "date");

-- CreateIndex
CREATE INDEX "StaffPerformanceNote_schoolId_fileId_idx" ON "StaffPerformanceNote"("schoolId", "fileId");

-- CreateIndex
CREATE UNIQUE INDEX "StaffPerformanceNoteVersion_schoolId_id_key" ON "StaffPerformanceNoteVersion"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StaffPerformanceNoteVersion_schoolId_noteId_writtenAt_idx" ON "StaffPerformanceNoteVersion"("schoolId", "noteId", "writtenAt");

-- CreateIndex
CREATE INDEX "StaffPerformanceNoteVersion_schoolId_fileId_idx" ON "StaffPerformanceNoteVersion"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "StaffPerformanceNoteVersion_writtenById_idx" ON "StaffPerformanceNoteVersion"("writtenById");

-- CreateIndex
CREATE UNIQUE INDEX "StaffSettings_schoolId_id_key" ON "StaffSettings"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StaffSettings_schoolId_key" ON "StaffSettings"("schoolId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarSettings_schoolId_id_key" ON "CalendarSettings"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarSettings_schoolId_key" ON "CalendarSettings"("schoolId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarDate_schoolId_id_key" ON "CalendarDate"("schoolId", "id");

-- CreateIndex
CREATE INDEX "CalendarDate_schoolId_date_idx" ON "CalendarDate"("schoolId", "date");

-- CreateIndex
CREATE INDEX "CalendarDate_nationalHolidayId_idx" ON "CalendarDate"("nationalHolidayId");

-- CreateIndex
CREATE INDEX "CalendarDate_removedById_idx" ON "CalendarDate"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarDateGrade_schoolId_id_key" ON "CalendarDateGrade"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarDateGrade_schoolId_calendarDateId_gradeId_key" ON "CalendarDateGrade"("schoolId", "calendarDateId", "gradeId");

-- CreateIndex
CREATE INDEX "CalendarDateGrade_schoolId_gradeId_idx" ON "CalendarDateGrade"("schoolId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarDateClass_schoolId_id_key" ON "CalendarDateClass"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarDateClass_schoolId_calendarDateId_classId_key" ON "CalendarDateClass"("schoolId", "calendarDateId", "classId");

-- CreateIndex
CREATE INDEX "CalendarDateClass_schoolId_classId_idx" ON "CalendarDateClass"("schoolId", "classId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarNationalHolidayDecision_schoolId_id_key" ON "CalendarNationalHolidayDecision"("schoolId", "id");

-- CreateIndex
CREATE INDEX "CalendarNationalHolidayDecision_schoolId_nationalHolidayId__idx" ON "CalendarNationalHolidayDecision"("schoolId", "nationalHolidayId", "createdAt");

-- CreateIndex
CREATE INDEX "CalendarNationalHolidayDecision_nationalHolidayId_idx" ON "CalendarNationalHolidayDecision"("nationalHolidayId");

-- CreateIndex
CREATE INDEX "CalendarNationalHolidayDecision_decidedById_idx" ON "CalendarNationalHolidayDecision"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarCategory_schoolId_id_key" ON "CalendarCategory"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarCategory_schoolId_providedKey_key" ON "CalendarCategory"("schoolId", "providedKey");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntry_schoolId_id_key" ON "CalendarEntry"("schoolId", "id");

-- CreateIndex
CREATE INDEX "CalendarEntry_schoolId_startDate_idx" ON "CalendarEntry"("schoolId", "startDate");

-- CreateIndex
CREATE INDEX "CalendarEntry_schoolId_state_startDate_idx" ON "CalendarEntry"("schoolId", "state", "startDate");

-- CreateIndex
CREATE INDEX "CalendarEntry_schoolId_categoryId_idx" ON "CalendarEntry"("schoolId", "categoryId");

-- CreateIndex
CREATE INDEX "CalendarEntry_schoolId_roomId_idx" ON "CalendarEntry"("schoolId", "roomId");

-- CreateIndex
CREATE INDEX "CalendarEntry_schoolId_organiserPersonId_idx" ON "CalendarEntry"("schoolId", "organiserPersonId");

-- CreateIndex
CREATE INDEX "CalendarEntry_schoolId_continuesEntryId_idx" ON "CalendarEntry"("schoolId", "continuesEntryId");

-- CreateIndex
CREATE INDEX "CalendarEntry_submittedById_idx" ON "CalendarEntry"("submittedById");

-- CreateIndex
CREATE INDEX "CalendarEntry_publishedById_idx" ON "CalendarEntry"("publishedById");

-- CreateIndex
CREATE INDEX "CalendarEntry_cancelledById_idx" ON "CalendarEntry"("cancelledById");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryAudience_schoolId_id_key" ON "CalendarEntryAudience"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryAudience_schoolId_entryId_sectionId_key" ON "CalendarEntryAudience"("schoolId", "entryId", "sectionId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryAudience_schoolId_entryId_gradeId_key" ON "CalendarEntryAudience"("schoolId", "entryId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryAudience_schoolId_entryId_classId_key" ON "CalendarEntryAudience"("schoolId", "entryId", "classId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryAudience_schoolId_entryId_clubId_key" ON "CalendarEntryAudience"("schoolId", "entryId", "clubId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryAudience_schoolId_entryId_houseId_key" ON "CalendarEntryAudience"("schoolId", "entryId", "houseId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryAudience_schoolId_entryId_personId_key" ON "CalendarEntryAudience"("schoolId", "entryId", "personId");

-- CreateIndex
CREATE INDEX "CalendarEntryAudience_schoolId_sectionId_idx" ON "CalendarEntryAudience"("schoolId", "sectionId");

-- CreateIndex
CREATE INDEX "CalendarEntryAudience_schoolId_gradeId_idx" ON "CalendarEntryAudience"("schoolId", "gradeId");

-- CreateIndex
CREATE INDEX "CalendarEntryAudience_schoolId_classId_idx" ON "CalendarEntryAudience"("schoolId", "classId");

-- CreateIndex
CREATE INDEX "CalendarEntryAudience_schoolId_clubId_idx" ON "CalendarEntryAudience"("schoolId", "clubId");

-- CreateIndex
CREATE INDEX "CalendarEntryAudience_schoolId_houseId_idx" ON "CalendarEntryAudience"("schoolId", "houseId");

-- CreateIndex
CREATE INDEX "CalendarEntryAudience_schoolId_personId_idx" ON "CalendarEntryAudience"("schoolId", "personId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryFile_schoolId_id_key" ON "CalendarEntryFile"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryFile_schoolId_entryId_fileId_key" ON "CalendarEntryFile"("schoolId", "entryId", "fileId");

-- CreateIndex
CREATE INDEX "CalendarEntryFile_schoolId_fileId_idx" ON "CalendarEntryFile"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "CalendarEntryFile_removedById_idx" ON "CalendarEntryFile"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryReminder_schoolId_id_key" ON "CalendarEntryReminder"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarEntryReminder_schoolId_entryId_unit_amount_key" ON "CalendarEntryReminder"("schoolId", "entryId", "unit", "amount");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarOccurrenceChange_schoolId_id_key" ON "CalendarOccurrenceChange"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarOccurrenceChange_schoolId_entryId_originalDate_key" ON "CalendarOccurrenceChange"("schoolId", "entryId", "originalDate");

-- CreateIndex
CREATE INDEX "CalendarOccurrenceChange_schoolId_roomId_idx" ON "CalendarOccurrenceChange"("schoolId", "roomId");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarLink_secretHash_key" ON "CalendarLink"("secretHash");

-- CreateIndex
CREATE UNIQUE INDEX "CalendarLink_schoolId_id_key" ON "CalendarLink"("schoolId", "id");

-- CreateIndex
CREATE INDEX "CalendarLink_schoolId_personId_idx" ON "CalendarLink"("schoolId", "personId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetablePattern_schoolId_id_key" ON "TimetablePattern"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetablePatternDay_schoolId_id_key" ON "TimetablePatternDay"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetablePatternDay_schoolId_patternId_weekday_key" ON "TimetablePatternDay"("schoolId", "patternId", "weekday");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSlot_schoolId_id_key" ON "TimetableSlot"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetableSlot_schoolId_patternDayId_idx" ON "TimetableSlot"("schoolId", "patternDayId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableClassSetup_schoolId_id_key" ON "TimetableClassSetup"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableClassSetup_schoolId_classId_key" ON "TimetableClassSetup"("schoolId", "classId");

-- CreateIndex
CREATE INDEX "TimetableClassSetup_schoolId_patternId_idx" ON "TimetableClassSetup"("schoolId", "patternId");

-- CreateIndex
CREATE INDEX "TimetableClassSetup_schoolId_homeRoomId_idx" ON "TimetableClassSetup"("schoolId", "homeRoomId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSubjectPeriods_schoolId_id_key" ON "TimetableSubjectPeriods"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSubjectPeriods_schoolId_gradeId_subjectId_key" ON "TimetableSubjectPeriods"("schoolId", "gradeId", "subjectId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSubjectPeriods_schoolId_classId_subjectId_key" ON "TimetableSubjectPeriods"("schoolId", "classId", "subjectId");

-- CreateIndex
CREATE INDEX "TimetableSubjectPeriods_schoolId_subjectId_idx" ON "TimetableSubjectPeriods"("schoolId", "subjectId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableUnavailability_schoolId_id_key" ON "TimetableUnavailability"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetableUnavailability_schoolId_staffMemberId_weekday_idx" ON "TimetableUnavailability"("schoolId", "staffMemberId", "weekday");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSettings_schoolId_id_key" ON "TimetableSettings"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSettings_schoolId_key" ON "TimetableSettings"("schoolId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableVersion_schoolId_id_key" ON "TimetableVersion"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetableVersion_schoolId_sectionId_academicYearId_startDat_idx" ON "TimetableVersion"("schoolId", "sectionId", "academicYearId", "startDate");

-- CreateIndex
CREATE INDEX "TimetableVersion_schoolId_academicYearId_idx" ON "TimetableVersion"("schoolId", "academicYearId");

-- CreateIndex
CREATE INDEX "TimetableVersion_schoolId_copiedFromId_idx" ON "TimetableVersion"("schoolId", "copiedFromId");

-- CreateIndex
CREATE INDEX "TimetableVersion_reviewedById_idx" ON "TimetableVersion"("reviewedById");

-- CreateIndex
CREATE INDEX "TimetableVersion_publishedById_idx" ON "TimetableVersion"("publishedById");

-- CreateIndex
CREATE INDEX "TimetableVersion_schoolId_replacedById_idx" ON "TimetableVersion"("schoolId", "replacedById");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableVersionClass_schoolId_id_key" ON "TimetableVersionClass"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableVersionClass_schoolId_versionId_classId_key" ON "TimetableVersionClass"("schoolId", "versionId", "classId");

-- CreateIndex
CREATE INDEX "TimetableVersionClass_schoolId_classId_idx" ON "TimetableVersionClass"("schoolId", "classId");

-- CreateIndex
CREATE INDEX "TimetableVersionClass_schoolId_patternId_idx" ON "TimetableVersionClass"("schoolId", "patternId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableVersionPeriod_schoolId_id_key" ON "TimetableVersionPeriod"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableVersionPeriod_schoolId_versionId_slotId_key" ON "TimetableVersionPeriod"("schoolId", "versionId", "slotId");

-- CreateIndex
CREATE INDEX "TimetableVersionPeriod_schoolId_patternId_idx" ON "TimetableVersionPeriod"("schoolId", "patternId");

-- CreateIndex
CREATE INDEX "TimetableVersionPeriod_schoolId_slotId_idx" ON "TimetableVersionPeriod"("schoolId", "slotId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableEntry_schoolId_id_key" ON "TimetableEntry"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetableEntry_schoolId_versionId_weekday_idx" ON "TimetableEntry"("schoolId", "versionId", "weekday");

-- CreateIndex
CREATE INDEX "TimetableEntry_schoolId_sharedId_idx" ON "TimetableEntry"("schoolId", "sharedId");

-- CreateIndex
CREATE INDEX "TimetableEntry_schoolId_slotId_idx" ON "TimetableEntry"("schoolId", "slotId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetablePart_schoolId_id_key" ON "TimetablePart"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetablePart_schoolId_entryId_idx" ON "TimetablePart"("schoolId", "entryId");

-- CreateIndex
CREATE INDEX "TimetablePart_schoolId_specialEntryId_idx" ON "TimetablePart"("schoolId", "specialEntryId");

-- CreateIndex
CREATE INDEX "TimetablePart_schoolId_changeId_idx" ON "TimetablePart"("schoolId", "changeId");

-- CreateIndex
CREATE INDEX "TimetablePart_schoolId_subjectId_idx" ON "TimetablePart"("schoolId", "subjectId");

-- CreateIndex
CREATE INDEX "TimetablePart_schoolId_roomId_idx" ON "TimetablePart"("schoolId", "roomId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetablePartClass_schoolId_id_key" ON "TimetablePartClass"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetablePartClass_schoolId_partId_classId_key" ON "TimetablePartClass"("schoolId", "partId", "classId");

-- CreateIndex
CREATE INDEX "TimetablePartClass_schoolId_classId_idx" ON "TimetablePartClass"("schoolId", "classId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetablePartTeacher_schoolId_id_key" ON "TimetablePartTeacher"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetablePartTeacher_schoolId_partId_staffMemberId_key" ON "TimetablePartTeacher"("schoolId", "partId", "staffMemberId");

-- CreateIndex
CREATE INDEX "TimetablePartTeacher_schoolId_staffMemberId_idx" ON "TimetablePartTeacher"("schoolId", "staffMemberId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSpecialDay_schoolId_id_key" ON "TimetableSpecialDay"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetableSpecialDay_schoolId_date_idx" ON "TimetableSpecialDay"("schoolId", "date");

-- CreateIndex
CREATE INDEX "TimetableSpecialDay_publishedById_idx" ON "TimetableSpecialDay"("publishedById");

-- CreateIndex
CREATE INDEX "TimetableSpecialDay_removedById_idx" ON "TimetableSpecialDay"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSpecialDayClass_schoolId_id_key" ON "TimetableSpecialDayClass"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSpecialDayClass_schoolId_specialDayId_classId_key" ON "TimetableSpecialDayClass"("schoolId", "specialDayId", "classId");

-- CreateIndex
CREATE INDEX "TimetableSpecialDayClass_schoolId_classId_idx" ON "TimetableSpecialDayClass"("schoolId", "classId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableSpecialEntry_schoolId_id_key" ON "TimetableSpecialEntry"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetableSpecialEntry_schoolId_specialDayId_idx" ON "TimetableSpecialEntry"("schoolId", "specialDayId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableExtraDayChoice_schoolId_id_key" ON "TimetableExtraDayChoice"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableExtraDayChoice_schoolId_calendarDateId_classId_key" ON "TimetableExtraDayChoice"("schoolId", "calendarDateId", "classId");

-- CreateIndex
CREATE INDEX "TimetableExtraDayChoice_schoolId_classId_idx" ON "TimetableExtraDayChoice"("schoolId", "classId");

-- CreateIndex
CREATE INDEX "TimetableExtraDayChoice_schoolId_specialDayId_idx" ON "TimetableExtraDayChoice"("schoolId", "specialDayId");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableChange_schoolId_id_key" ON "TimetableChange"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetableChange_schoolId_date_idx" ON "TimetableChange"("schoolId", "date");

-- CreateIndex
CREATE INDEX "TimetableChange_schoolId_entryId_idx" ON "TimetableChange"("schoolId", "entryId");

-- CreateIndex
CREATE INDEX "TimetableChange_schoolId_specialEntryId_idx" ON "TimetableChange"("schoolId", "specialEntryId");

-- CreateIndex
CREATE INDEX "TimetableChange_schoolId_otherEntryId_idx" ON "TimetableChange"("schoolId", "otherEntryId");

-- CreateIndex
CREATE INDEX "TimetableChange_schoolId_otherSpecialEntryId_idx" ON "TimetableChange"("schoolId", "otherSpecialEntryId");

-- CreateIndex
CREATE INDEX "TimetableChange_schoolId_newSlotId_idx" ON "TimetableChange"("schoolId", "newSlotId");

-- CreateIndex
CREATE INDEX "TimetableChange_schoolId_newRoomId_idx" ON "TimetableChange"("schoolId", "newRoomId");

-- CreateIndex
CREATE INDEX "TimetableChange_removedById_idx" ON "TimetableChange"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableCoverNeed_schoolId_id_key" ON "TimetableCoverNeed"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetableCoverNeed_schoolId_date_idx" ON "TimetableCoverNeed"("schoolId", "date");

-- CreateIndex
CREATE INDEX "TimetableCoverNeed_schoolId_staffMemberId_idx" ON "TimetableCoverNeed"("schoolId", "staffMemberId");

-- CreateIndex
CREATE INDEX "TimetableCoverNeed_removedById_idx" ON "TimetableCoverNeed"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "TimetableCoverArrangement_schoolId_id_key" ON "TimetableCoverArrangement"("schoolId", "id");

-- CreateIndex
CREATE INDEX "TimetableCoverArrangement_schoolId_date_idx" ON "TimetableCoverArrangement"("schoolId", "date");

-- CreateIndex
CREATE INDEX "TimetableCoverArrangement_schoolId_staffMemberId_date_idx" ON "TimetableCoverArrangement"("schoolId", "staffMemberId", "date");

-- CreateIndex
CREATE INDEX "TimetableCoverArrangement_schoolId_partId_idx" ON "TimetableCoverArrangement"("schoolId", "partId");

-- CreateIndex
CREATE INDEX "TimetableCoverArrangement_schoolId_awayStaffId_idx" ON "TimetableCoverArrangement"("schoolId", "awayStaffId");

-- CreateIndex
CREATE INDEX "TimetableCoverArrangement_schoolId_joinedPartId_idx" ON "TimetableCoverArrangement"("schoolId", "joinedPartId");

-- CreateIndex
CREATE INDEX "TimetableCoverArrangement_cancelledById_idx" ON "TimetableCoverArrangement"("cancelledById");

-- CreateIndex
CREATE UNIQUE INDEX "AttendanceRegister_schoolId_id_key" ON "AttendanceRegister"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AttendanceRegister_schoolId_classId_date_key" ON "AttendanceRegister"("schoolId", "classId", "date");

-- CreateIndex
CREATE INDEX "AttendanceRegister_schoolId_date_idx" ON "AttendanceRegister"("schoolId", "date");

-- CreateIndex
CREATE UNIQUE INDEX "AttendanceMark_schoolId_id_key" ON "AttendanceMark"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AttendanceMark_schoolId_registerId_studentId_key" ON "AttendanceMark"("schoolId", "registerId", "studentId");

-- CreateIndex
CREATE INDEX "AttendanceMark_schoolId_studentId_idx" ON "AttendanceMark"("schoolId", "studentId");

-- CreateIndex
CREATE UNIQUE INDEX "AttendanceMarkChange_schoolId_id_key" ON "AttendanceMarkChange"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AttendanceMarkChange_schoolId_markId_changedAt_idx" ON "AttendanceMarkChange"("schoolId", "markId", "changedAt");

-- CreateIndex
CREATE INDEX "AttendanceMarkChange_changedById_idx" ON "AttendanceMarkChange"("changedById");

-- CreateIndex
CREATE INDEX "AttendanceMarkChange_schoolId_requestId_idx" ON "AttendanceMarkChange"("schoolId", "requestId");

-- CreateIndex
CREATE UNIQUE INDEX "AttendanceCorrectionRequest_schoolId_id_key" ON "AttendanceCorrectionRequest"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AttendanceCorrectionRequest_schoolId_state_date_idx" ON "AttendanceCorrectionRequest"("schoolId", "state", "date");

-- CreateIndex
CREATE INDEX "AttendanceCorrectionRequest_schoolId_classId_idx" ON "AttendanceCorrectionRequest"("schoolId", "classId");

-- CreateIndex
CREATE INDEX "AttendanceCorrectionRequest_schoolId_studentId_idx" ON "AttendanceCorrectionRequest"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "AttendanceCorrectionRequest_requestedById_idx" ON "AttendanceCorrectionRequest"("requestedById");

-- CreateIndex
CREATE INDEX "AttendanceCorrectionRequest_decidedById_idx" ON "AttendanceCorrectionRequest"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "AttendancePlannedExcuse_schoolId_id_key" ON "AttendancePlannedExcuse"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AttendancePlannedExcuse_schoolId_studentId_firstDate_idx" ON "AttendancePlannedExcuse"("schoolId", "studentId", "firstDate");

-- CreateIndex
CREATE INDEX "AttendancePlannedExcuse_cancelledById_idx" ON "AttendancePlannedExcuse"("cancelledById");

-- CreateIndex
CREATE UNIQUE INDEX "RegisterReliefAssignment_schoolId_id_key" ON "RegisterReliefAssignment"("schoolId", "id");

-- CreateIndex
CREATE INDEX "RegisterReliefAssignment_schoolId_classId_startDate_idx" ON "RegisterReliefAssignment"("schoolId", "classId", "startDate");

-- CreateIndex
CREATE INDEX "RegisterReliefAssignment_schoolId_staffMemberId_startDate_idx" ON "RegisterReliefAssignment"("schoolId", "staffMemberId", "startDate");

-- CreateIndex
CREATE UNIQUE INDEX "AttendanceSettings_schoolId_id_key" ON "AttendanceSettings"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AttendanceSettings_schoolId_effectiveFrom_key" ON "AttendanceSettings"("schoolId", "effectiveFrom");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicSettings_schoolId_id_key" ON "AcademicSettings"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicSettings_schoolId_key" ON "AcademicSettings"("schoolId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicSubjectList_schoolId_id_key" ON "AcademicSubjectList"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicSubjectList_schoolId_academicYearId_idx" ON "AcademicSubjectList"("schoolId", "academicYearId");

-- CreateIndex
CREATE INDEX "AcademicSubjectList_schoolId_gradeId_idx" ON "AcademicSubjectList"("schoolId", "gradeId");

-- CreateIndex
CREATE INDEX "AcademicSubjectList_schoolId_streamId_idx" ON "AcademicSubjectList"("schoolId", "streamId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicChoiceGroup_schoolId_id_key" ON "AcademicChoiceGroup"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicChoiceGroup_schoolId_id_listId_key" ON "AcademicChoiceGroup"("schoolId", "id", "listId");

-- CreateIndex
CREATE INDEX "AcademicChoiceGroup_schoolId_listId_idx" ON "AcademicChoiceGroup"("schoolId", "listId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicSubjectListEntry_schoolId_id_key" ON "AcademicSubjectListEntry"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicSubjectListEntry_schoolId_listId_subjectId_key" ON "AcademicSubjectListEntry"("schoolId", "listId", "subjectId");

-- CreateIndex
CREATE INDEX "AcademicSubjectListEntry_schoolId_subjectId_idx" ON "AcademicSubjectListEntry"("schoolId", "subjectId");

-- CreateIndex
CREATE INDEX "AcademicSubjectListEntry_schoolId_choiceGroupId_listId_idx" ON "AcademicSubjectListEntry"("schoolId", "choiceGroupId", "listId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicBlockedPair_schoolId_id_key" ON "AcademicBlockedPair"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicBlockedPair_schoolId_listId_idx" ON "AcademicBlockedPair"("schoolId", "listId");

-- CreateIndex
CREATE INDEX "AcademicBlockedPair_schoolId_subjectAId_idx" ON "AcademicBlockedPair"("schoolId", "subjectAId");

-- CreateIndex
CREATE INDEX "AcademicBlockedPair_schoolId_subjectBId_idx" ON "AcademicBlockedPair"("schoolId", "subjectBId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicSubjectChoice_schoolId_id_key" ON "AcademicSubjectChoice"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicSubjectChoice_schoolId_studentId_academicYearId_idx" ON "AcademicSubjectChoice"("schoolId", "studentId", "academicYearId");

-- CreateIndex
CREATE INDEX "AcademicSubjectChoice_schoolId_academicYearId_subjectId_idx" ON "AcademicSubjectChoice"("schoolId", "academicYearId", "subjectId");

-- CreateIndex
CREATE INDEX "AcademicSubjectChoice_schoolId_subjectId_idx" ON "AcademicSubjectChoice"("schoolId", "subjectId");

-- CreateIndex
CREATE INDEX "AcademicSubjectChoice_recordedById_idx" ON "AcademicSubjectChoice"("recordedById");

-- CreateIndex
CREATE INDEX "AcademicSubjectChoice_schoolId_submissionId_studentId_idx" ON "AcademicSubjectChoice"("schoolId", "submissionId", "studentId");

-- CreateIndex
CREATE INDEX "AcademicSubjectChoice_removedById_idx" ON "AcademicSubjectChoice"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicChoicePeriod_schoolId_id_key" ON "AcademicChoicePeriod"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicChoicePeriod_schoolId_academicYearId_gradeId_idx" ON "AcademicChoicePeriod"("schoolId", "academicYearId", "gradeId");

-- CreateIndex
CREATE INDEX "AcademicChoicePeriod_schoolId_gradeId_idx" ON "AcademicChoicePeriod"("schoolId", "gradeId");

-- CreateIndex
CREATE INDEX "AcademicChoicePeriod_schoolId_streamId_idx" ON "AcademicChoicePeriod"("schoolId", "streamId");

-- CreateIndex
CREATE INDEX "AcademicChoicePeriod_closedById_idx" ON "AcademicChoicePeriod"("closedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicChoiceSubmission_schoolId_id_key" ON "AcademicChoiceSubmission"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicChoiceSubmission_schoolId_id_studentId_key" ON "AcademicChoiceSubmission"("schoolId", "id", "studentId");

-- CreateIndex
CREATE INDEX "AcademicChoiceSubmission_schoolId_periodId_state_idx" ON "AcademicChoiceSubmission"("schoolId", "periodId", "state");

-- CreateIndex
CREATE INDEX "AcademicChoiceSubmission_schoolId_studentId_idx" ON "AcademicChoiceSubmission"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "AcademicChoiceSubmission_decidedById_idx" ON "AcademicChoiceSubmission"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicChoiceSubmissionSubject_schoolId_id_key" ON "AcademicChoiceSubmissionSubject"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicChoiceSubmissionSubject_schoolId_submissionId_subje_key" ON "AcademicChoiceSubmissionSubject"("schoolId", "submissionId", "subjectId");

-- CreateIndex
CREATE INDEX "AcademicChoiceSubmissionSubject_schoolId_subjectId_idx" ON "AcademicChoiceSubmissionSubject"("schoolId", "subjectId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicGroupPlacement_schoolId_id_key" ON "AcademicGroupPlacement"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicGroupPlacement_schoolId_groupId_idx" ON "AcademicGroupPlacement"("schoolId", "groupId");

-- CreateIndex
CREATE INDEX "AcademicGroupPlacement_schoolId_studentId_idx" ON "AcademicGroupPlacement"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "AcademicGroupPlacement_placedById_idx" ON "AcademicGroupPlacement"("placedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicSyllabus_schoolId_id_key" ON "AcademicSyllabus"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicSyllabus_schoolId_academicYearId_idx" ON "AcademicSyllabus"("schoolId", "academicYearId");

-- CreateIndex
CREATE INDEX "AcademicSyllabus_schoolId_subjectId_idx" ON "AcademicSyllabus"("schoolId", "subjectId");

-- CreateIndex
CREATE INDEX "AcademicSyllabus_schoolId_gradeId_idx" ON "AcademicSyllabus"("schoolId", "gradeId");

-- CreateIndex
CREATE INDEX "AcademicSyllabus_schoolId_copiedFromId_idx" ON "AcademicSyllabus"("schoolId", "copiedFromId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicSyllabusUnit_schoolId_id_key" ON "AcademicSyllabusUnit"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicSyllabusUnit_schoolId_syllabusId_idx" ON "AcademicSyllabusUnit"("schoolId", "syllabusId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicSyllabusTopic_schoolId_id_key" ON "AcademicSyllabusTopic"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicSyllabusTopic_schoolId_unitId_idx" ON "AcademicSyllabusTopic"("schoolId", "unitId");

-- CreateIndex
CREATE INDEX "AcademicSyllabusTopic_schoolId_targetTermId_idx" ON "AcademicSyllabusTopic"("schoolId", "targetTermId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicCoverage_schoolId_id_key" ON "AcademicCoverage"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicCoverage_schoolId_topicId_idx" ON "AcademicCoverage"("schoolId", "topicId");

-- CreateIndex
CREATE INDEX "AcademicCoverage_schoolId_classId_idx" ON "AcademicCoverage"("schoolId", "classId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicLessonPlan_schoolId_id_key" ON "AcademicLessonPlan"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicLessonPlan_schoolId_teacherId_weekStart_idx" ON "AcademicLessonPlan"("schoolId", "teacherId", "weekStart");

-- CreateIndex
CREATE INDEX "AcademicLessonPlan_schoolId_subjectId_state_idx" ON "AcademicLessonPlan"("schoolId", "subjectId", "state");

-- CreateIndex
CREATE INDEX "AcademicLessonPlan_reviewedById_idx" ON "AcademicLessonPlan"("reviewedById");

-- CreateIndex
CREATE INDEX "AcademicLessonPlan_schoolId_copiedFromId_idx" ON "AcademicLessonPlan"("schoolId", "copiedFromId");

-- CreateIndex
CREATE INDEX "AcademicLessonPlan_removedById_idx" ON "AcademicLessonPlan"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicLessonPlanTarget_schoolId_id_key" ON "AcademicLessonPlanTarget"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicLessonPlanTarget_schoolId_planId_idx" ON "AcademicLessonPlanTarget"("schoolId", "planId");

-- CreateIndex
CREATE INDEX "AcademicLessonPlanTarget_schoolId_classId_idx" ON "AcademicLessonPlanTarget"("schoolId", "classId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicLessonPlanTopic_schoolId_id_key" ON "AcademicLessonPlanTopic"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicLessonPlanTopic_schoolId_planId_topicId_key" ON "AcademicLessonPlanTopic"("schoolId", "planId", "topicId");

-- CreateIndex
CREATE INDEX "AcademicLessonPlanTopic_schoolId_topicId_idx" ON "AcademicLessonPlanTopic"("schoolId", "topicId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicLessonPlanFile_schoolId_id_key" ON "AcademicLessonPlanFile"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicLessonPlanFile_schoolId_planId_idx" ON "AcademicLessonPlanFile"("schoolId", "planId");

-- CreateIndex
CREATE INDEX "AcademicLessonPlanFile_schoolId_fileId_idx" ON "AcademicLessonPlanFile"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "AcademicLessonPlanFile_removedById_idx" ON "AcademicLessonPlanFile"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicMaterial_schoolId_id_key" ON "AcademicMaterial"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicMaterial_schoolId_subjectId_idx" ON "AcademicMaterial"("schoolId", "subjectId");

-- CreateIndex
CREATE INDEX "AcademicMaterial_schoolId_topicId_idx" ON "AcademicMaterial"("schoolId", "topicId");

-- CreateIndex
CREATE INDEX "AcademicMaterial_schoolId_copiedFromId_idx" ON "AcademicMaterial"("schoolId", "copiedFromId");

-- CreateIndex
CREATE INDEX "AcademicMaterial_removedById_idx" ON "AcademicMaterial"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicMaterialTarget_schoolId_id_key" ON "AcademicMaterialTarget"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicMaterialTarget_schoolId_materialId_idx" ON "AcademicMaterialTarget"("schoolId", "materialId");

-- CreateIndex
CREATE INDEX "AcademicMaterialTarget_schoolId_classId_idx" ON "AcademicMaterialTarget"("schoolId", "classId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicMaterialFile_schoolId_id_key" ON "AcademicMaterialFile"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicMaterialFile_schoolId_materialId_idx" ON "AcademicMaterialFile"("schoolId", "materialId");

-- CreateIndex
CREATE INDEX "AcademicMaterialFile_schoolId_fileId_idx" ON "AcademicMaterialFile"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "AcademicMaterialFile_removedById_idx" ON "AcademicMaterialFile"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicAssignment_schoolId_id_key" ON "AcademicAssignment"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicAssignment_schoolId_subjectId_dueAt_idx" ON "AcademicAssignment"("schoolId", "subjectId", "dueAt");

-- CreateIndex
CREATE INDEX "AcademicAssignment_withdrawnById_idx" ON "AcademicAssignment"("withdrawnById");

-- CreateIndex
CREATE INDEX "AcademicAssignment_schoolId_setById_idx" ON "AcademicAssignment"("schoolId", "setById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicAssignmentTarget_schoolId_id_key" ON "AcademicAssignmentTarget"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicAssignmentTarget_schoolId_assignmentId_idx" ON "AcademicAssignmentTarget"("schoolId", "assignmentId");

-- CreateIndex
CREATE INDEX "AcademicAssignmentTarget_schoolId_classId_idx" ON "AcademicAssignmentTarget"("schoolId", "classId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicAssignmentFile_schoolId_id_key" ON "AcademicAssignmentFile"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicAssignmentFile_schoolId_assignmentId_idx" ON "AcademicAssignmentFile"("schoolId", "assignmentId");

-- CreateIndex
CREATE INDEX "AcademicAssignmentFile_schoolId_fileId_idx" ON "AcademicAssignmentFile"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "AcademicAssignmentFile_removedById_idx" ON "AcademicAssignmentFile"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicWorkGroup_schoolId_id_key" ON "AcademicWorkGroup"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicWorkGroup_schoolId_id_assignmentId_key" ON "AcademicWorkGroup"("schoolId", "id", "assignmentId");

-- CreateIndex
CREATE INDEX "AcademicWorkGroup_schoolId_assignmentId_idx" ON "AcademicWorkGroup"("schoolId", "assignmentId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicWorkGroupMember_schoolId_id_key" ON "AcademicWorkGroupMember"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicWorkGroupMember_schoolId_assignmentId_studentId_key" ON "AcademicWorkGroupMember"("schoolId", "assignmentId", "studentId");

-- CreateIndex
CREATE INDEX "AcademicWorkGroupMember_schoolId_workGroupId_assignmentId_idx" ON "AcademicWorkGroupMember"("schoolId", "workGroupId", "assignmentId");

-- CreateIndex
CREATE INDEX "AcademicWorkGroupMember_schoolId_studentId_idx" ON "AcademicWorkGroupMember"("schoolId", "studentId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicStudentWork_schoolId_id_key" ON "AcademicStudentWork"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicStudentWork_schoolId_assignmentId_idx" ON "AcademicStudentWork"("schoolId", "assignmentId");

-- CreateIndex
CREATE INDEX "AcademicStudentWork_schoolId_studentId_idx" ON "AcademicStudentWork"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "AcademicStudentWork_schoolId_workGroupId_assignmentId_idx" ON "AcademicStudentWork"("schoolId", "workGroupId", "assignmentId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicFeedbackFile_schoolId_id_key" ON "AcademicFeedbackFile"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicFeedbackFile_schoolId_workId_idx" ON "AcademicFeedbackFile"("schoolId", "workId");

-- CreateIndex
CREATE INDEX "AcademicFeedbackFile_schoolId_fileId_idx" ON "AcademicFeedbackFile"("schoolId", "fileId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicHandIn_schoolId_id_key" ON "AcademicHandIn"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicHandIn_schoolId_workId_handedInAt_idx" ON "AcademicHandIn"("schoolId", "workId", "handedInAt");

-- CreateIndex
CREATE INDEX "AcademicHandIn_handedInById_idx" ON "AcademicHandIn"("handedInById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicHandInFile_schoolId_id_key" ON "AcademicHandInFile"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicHandInFile_schoolId_handInId_idx" ON "AcademicHandInFile"("schoolId", "handInId");

-- CreateIndex
CREATE INDEX "AcademicHandInFile_schoolId_fileId_idx" ON "AcademicHandInFile"("schoolId", "fileId");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicMarkChange_schoolId_id_key" ON "AcademicMarkChange"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicMarkChange_schoolId_workId_idx" ON "AcademicMarkChange"("schoolId", "workId");

-- CreateIndex
CREATE INDEX "AcademicMarkChange_changedById_idx" ON "AcademicMarkChange"("changedById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicComment_schoolId_id_key" ON "AcademicComment"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicComment_schoolId_studentId_date_idx" ON "AcademicComment"("schoolId", "studentId", "date");

-- CreateIndex
CREATE INDEX "AcademicComment_schoolId_subjectId_idx" ON "AcademicComment"("schoolId", "subjectId");

-- CreateIndex
CREATE INDEX "AcademicComment_schoolId_writerId_idx" ON "AcademicComment"("schoolId", "writerId");

-- CreateIndex
CREATE INDEX "AcademicComment_withdrawnById_idx" ON "AcademicComment"("withdrawnById");

-- CreateIndex
CREATE UNIQUE INDEX "AcademicCommentVersion_schoolId_id_key" ON "AcademicCommentVersion"("schoolId", "id");

-- CreateIndex
CREATE INDEX "AcademicCommentVersion_schoolId_commentId_idx" ON "AcademicCommentVersion"("schoolId", "commentId");

-- CreateIndex
CREATE INDEX "AcademicCommentVersion_schoolId_subjectId_idx" ON "AcademicCommentVersion"("schoolId", "subjectId");

-- CreateIndex
CREATE INDEX "AcademicCommentVersion_changedById_idx" ON "AcademicCommentVersion"("changedById");

-- CreateIndex
CREATE UNIQUE INDEX "ActivitySettings_schoolId_id_key" ON "ActivitySettings"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "ActivitySettings_schoolId_key" ON "ActivitySettings"("schoolId");

-- CreateIndex
CREATE UNIQUE INDEX "HousePointReason_schoolId_id_key" ON "HousePointReason"("schoolId", "id");

-- CreateIndex
CREATE INDEX "HousePointReason_removedById_idx" ON "HousePointReason"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityPointsRow_schoolId_id_key" ON "ActivityPointsRow"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ActivityPointsRow_removedById_idx" ON "ActivityPointsRow"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityAwardType_schoolId_id_key" ON "ActivityAwardType"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ActivityAwardType_removedById_idx" ON "ActivityAwardType"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityPosition_schoolId_id_key" ON "ActivityPosition"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ActivityPosition_removedById_idx" ON "ActivityPosition"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityCertificateTemplate_schoolId_id_key" ON "ActivityCertificateTemplate"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityCertificateTemplate_schoolId_key" ON "ActivityCertificateTemplate"("schoolId");

-- CreateIndex
CREATE INDEX "ActivityCertificateTemplate_schoolId_logoId_idx" ON "ActivityCertificateTemplate"("schoolId", "logoId");

-- CreateIndex
CREATE UNIQUE INDEX "House_schoolId_id_key" ON "House"("schoolId", "id");

-- CreateIndex
CREATE INDEX "House_schoolId_logoId_idx" ON "House"("schoolId", "logoId");

-- CreateIndex
CREATE INDEX "House_retiredById_idx" ON "House"("retiredById");

-- CreateIndex
CREATE UNIQUE INDEX "InChargeAssignment_schoolId_id_key" ON "InChargeAssignment"("schoolId", "id");

-- CreateIndex
CREATE INDEX "InChargeAssignment_schoolId_staffMemberId_endDate_idx" ON "InChargeAssignment"("schoolId", "staffMemberId", "endDate");

-- CreateIndex
CREATE INDEX "InChargeAssignment_schoolId_houseId_idx" ON "InChargeAssignment"("schoolId", "houseId");

-- CreateIndex
CREATE INDEX "InChargeAssignment_schoolId_clubId_idx" ON "InChargeAssignment"("schoolId", "clubId");

-- CreateIndex
CREATE INDEX "InChargeAssignment_schoolId_eventId_idx" ON "InChargeAssignment"("schoolId", "eventId");

-- CreateIndex
CREATE INDEX "InChargeAssignment_schoolId_academicYearId_idx" ON "InChargeAssignment"("schoolId", "academicYearId");

-- CreateIndex
CREATE UNIQUE INDEX "HousePlacement_schoolId_id_key" ON "HousePlacement"("schoolId", "id");

-- CreateIndex
CREATE INDEX "HousePlacement_schoolId_studentId_from_idx" ON "HousePlacement"("schoolId", "studentId", "from");

-- CreateIndex
CREATE INDEX "HousePlacement_schoolId_houseId_to_idx" ON "HousePlacement"("schoolId", "houseId", "to");

-- CreateIndex
CREATE UNIQUE INDEX "HousePointEntry_reversesId_key" ON "HousePointEntry"("reversesId");

-- CreateIndex
CREATE UNIQUE INDEX "HousePointEntry_schoolId_id_key" ON "HousePointEntry"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "HousePointEntry_schoolId_reversesId_key" ON "HousePointEntry"("schoolId", "reversesId");

-- CreateIndex
CREATE INDEX "HousePointEntry_schoolId_houseId_date_idx" ON "HousePointEntry"("schoolId", "houseId", "date");

-- CreateIndex
CREATE INDEX "HousePointEntry_schoolId_studentId_date_idx" ON "HousePointEntry"("schoolId", "studentId", "date");

-- CreateIndex
CREATE INDEX "HousePointEntry_schoolId_reasonId_idx" ON "HousePointEntry"("schoolId", "reasonId");

-- CreateIndex
CREATE INDEX "HousePointEntry_schoolId_eventId_idx" ON "HousePointEntry"("schoolId", "eventId");

-- CreateIndex
CREATE INDEX "HousePointEntry_schoolId_itemId_idx" ON "HousePointEntry"("schoolId", "itemId");

-- CreateIndex
CREATE UNIQUE INDEX "Club_schoolId_id_key" ON "Club"("schoolId", "id");

-- CreateIndex
CREATE INDEX "Club_closedById_idx" ON "Club"("closedById");

-- CreateIndex
CREATE UNIQUE INDEX "ClubGrade_schoolId_id_key" ON "ClubGrade"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "ClubGrade_schoolId_clubId_gradeId_key" ON "ClubGrade"("schoolId", "clubId", "gradeId");

-- CreateIndex
CREATE INDEX "ClubGrade_schoolId_gradeId_idx" ON "ClubGrade"("schoolId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "ClubRequest_schoolId_id_key" ON "ClubRequest"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ClubRequest_schoolId_clubId_state_idx" ON "ClubRequest"("schoolId", "clubId", "state");

-- CreateIndex
CREATE INDEX "ClubRequest_schoolId_studentId_idx" ON "ClubRequest"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "ClubRequest_decidedById_idx" ON "ClubRequest"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "ClubMembership_schoolId_id_key" ON "ClubMembership"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ClubMembership_schoolId_clubId_to_idx" ON "ClubMembership"("schoolId", "clubId", "to");

-- CreateIndex
CREATE INDEX "ClubMembership_schoolId_studentId_to_idx" ON "ClubMembership"("schoolId", "studentId", "to");

-- CreateIndex
CREATE UNIQUE INDEX "ClubSession_schoolId_id_key" ON "ClubSession"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ClubSession_schoolId_clubId_date_idx" ON "ClubSession"("schoolId", "clubId", "date");

-- CreateIndex
CREATE UNIQUE INDEX "ClubSessionAttendance_schoolId_id_key" ON "ClubSessionAttendance"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "ClubSessionAttendance_schoolId_sessionId_studentId_key" ON "ClubSessionAttendance"("schoolId", "sessionId", "studentId");

-- CreateIndex
CREATE INDEX "ClubSessionAttendance_schoolId_studentId_idx" ON "ClubSessionAttendance"("schoolId", "studentId");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityPositionHolder_schoolId_id_key" ON "ActivityPositionHolder"("schoolId", "id");

-- CreateIndex
CREATE INDEX "ActivityPositionHolder_schoolId_studentId_from_idx" ON "ActivityPositionHolder"("schoolId", "studentId", "from");

-- CreateIndex
CREATE INDEX "ActivityPositionHolder_schoolId_positionId_idx" ON "ActivityPositionHolder"("schoolId", "positionId");

-- CreateIndex
CREATE INDEX "ActivityPositionHolder_schoolId_houseId_idx" ON "ActivityPositionHolder"("schoolId", "houseId");

-- CreateIndex
CREATE INDEX "ActivityPositionHolder_schoolId_clubId_idx" ON "ActivityPositionHolder"("schoolId", "clubId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEvent_calendarEntryId_key" ON "SchoolEvent"("calendarEntryId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEvent_schoolId_id_key" ON "SchoolEvent"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEvent_schoolId_calendarEntryId_key" ON "SchoolEvent"("schoolId", "calendarEntryId");

-- CreateIndex
CREATE INDEX "SchoolEvent_schoolId_state_start_idx" ON "SchoolEvent"("schoolId", "state", "start");

-- CreateIndex
CREATE INDEX "SchoolEvent_schoolId_start_idx" ON "SchoolEvent"("schoolId", "start");

-- CreateIndex
CREATE INDEX "SchoolEvent_submittedById_idx" ON "SchoolEvent"("submittedById");

-- CreateIndex
CREATE INDEX "SchoolEvent_approvedById_idx" ON "SchoolEvent"("approvedById");

-- CreateIndex
CREATE INDEX "SchoolEvent_cancelledById_idx" ON "SchoolEvent"("cancelledById");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventAudience_schoolId_id_key" ON "SchoolEventAudience"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventAudience_schoolId_eventId_sectionId_key" ON "SchoolEventAudience"("schoolId", "eventId", "sectionId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventAudience_schoolId_eventId_gradeId_key" ON "SchoolEventAudience"("schoolId", "eventId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventAudience_schoolId_eventId_classId_key" ON "SchoolEventAudience"("schoolId", "eventId", "classId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventAudience_schoolId_eventId_clubId_key" ON "SchoolEventAudience"("schoolId", "eventId", "clubId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventAudience_schoolId_eventId_houseId_key" ON "SchoolEventAudience"("schoolId", "eventId", "houseId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventAudience_schoolId_eventId_personId_key" ON "SchoolEventAudience"("schoolId", "eventId", "personId");

-- CreateIndex
CREATE INDEX "SchoolEventAudience_schoolId_sectionId_idx" ON "SchoolEventAudience"("schoolId", "sectionId");

-- CreateIndex
CREATE INDEX "SchoolEventAudience_schoolId_gradeId_idx" ON "SchoolEventAudience"("schoolId", "gradeId");

-- CreateIndex
CREATE INDEX "SchoolEventAudience_schoolId_classId_idx" ON "SchoolEventAudience"("schoolId", "classId");

-- CreateIndex
CREATE INDEX "SchoolEventAudience_schoolId_clubId_idx" ON "SchoolEventAudience"("schoolId", "clubId");

-- CreateIndex
CREATE INDEX "SchoolEventAudience_schoolId_houseId_idx" ON "SchoolEventAudience"("schoolId", "houseId");

-- CreateIndex
CREATE INDEX "SchoolEventAudience_schoolId_personId_idx" ON "SchoolEventAudience"("schoolId", "personId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventEligibility_schoolId_id_key" ON "SchoolEventEligibility"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventEligibility_schoolId_eventId_gradeId_key" ON "SchoolEventEligibility"("schoolId", "eventId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventEligibility_schoolId_eventId_houseId_key" ON "SchoolEventEligibility"("schoolId", "eventId", "houseId");

-- CreateIndex
CREATE INDEX "SchoolEventEligibility_schoolId_gradeId_idx" ON "SchoolEventEligibility"("schoolId", "gradeId");

-- CreateIndex
CREATE INDEX "SchoolEventEligibility_schoolId_houseId_idx" ON "SchoolEventEligibility"("schoolId", "houseId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventRegistration_schoolId_id_key" ON "SchoolEventRegistration"("schoolId", "id");

-- CreateIndex
CREATE INDEX "SchoolEventRegistration_schoolId_eventId_state_idx" ON "SchoolEventRegistration"("schoolId", "eventId", "state");

-- CreateIndex
CREATE INDEX "SchoolEventRegistration_schoolId_studentId_state_idx" ON "SchoolEventRegistration"("schoolId", "studentId", "state");

-- CreateIndex
CREATE INDEX "SchoolEventRegistration_registeredById_idx" ON "SchoolEventRegistration"("registeredById");

-- CreateIndex
CREATE INDEX "SchoolEventRegistration_cancelledById_idx" ON "SchoolEventRegistration"("cancelledById");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventConsent_schoolId_id_key" ON "SchoolEventConsent"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventConsent_schoolId_eventId_studentId_key" ON "SchoolEventConsent"("schoolId", "eventId", "studentId");

-- CreateIndex
CREATE INDEX "SchoolEventConsent_schoolId_studentId_idx" ON "SchoolEventConsent"("schoolId", "studentId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventItem_schoolId_id_key" ON "SchoolEventItem"("schoolId", "id");

-- CreateIndex
CREATE INDEX "SchoolEventItem_schoolId_eventId_idx" ON "SchoolEventItem"("schoolId", "eventId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventItemGrade_schoolId_id_key" ON "SchoolEventItemGrade"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventItemGrade_schoolId_itemId_gradeId_key" ON "SchoolEventItemGrade"("schoolId", "itemId", "gradeId");

-- CreateIndex
CREATE INDEX "SchoolEventItemGrade_schoolId_gradeId_idx" ON "SchoolEventItemGrade"("schoolId", "gradeId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventItemEntrant_schoolId_id_key" ON "SchoolEventItemEntrant"("schoolId", "id");

-- CreateIndex
CREATE INDEX "SchoolEventItemEntrant_schoolId_itemId_removedAt_idx" ON "SchoolEventItemEntrant"("schoolId", "itemId", "removedAt");

-- CreateIndex
CREATE INDEX "SchoolEventItemEntrant_schoolId_studentId_idx" ON "SchoolEventItemEntrant"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "SchoolEventItemEntrant_removedById_idx" ON "SchoolEventItemEntrant"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventItemResult_schoolId_id_key" ON "SchoolEventItemResult"("schoolId", "id");

-- CreateIndex
CREATE INDEX "SchoolEventItemResult_schoolId_itemId_removedAt_idx" ON "SchoolEventItemResult"("schoolId", "itemId", "removedAt");

-- CreateIndex
CREATE INDEX "SchoolEventItemResult_schoolId_studentId_idx" ON "SchoolEventItemResult"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "SchoolEventItemResult_removedById_idx" ON "SchoolEventItemResult"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventReport_eventId_key" ON "SchoolEventReport"("eventId");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventReport_schoolId_id_key" ON "SchoolEventReport"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "SchoolEventReport_schoolId_eventId_key" ON "SchoolEventReport"("schoolId", "eventId");

-- CreateIndex
CREATE INDEX "SchoolEventReport_writtenById_idx" ON "SchoolEventReport"("writtenById");

-- CreateIndex
CREATE UNIQUE INDEX "StudentAchievement_schoolId_id_key" ON "StudentAchievement"("schoolId", "id");

-- CreateIndex
CREATE INDEX "StudentAchievement_schoolId_studentId_date_idx" ON "StudentAchievement"("schoolId", "studentId", "date");

-- CreateIndex
CREATE INDEX "StudentAchievement_schoolId_level_date_idx" ON "StudentAchievement"("schoolId", "level", "date");

-- CreateIndex
CREATE INDEX "StudentAchievement_schoolId_awardTypeId_idx" ON "StudentAchievement"("schoolId", "awardTypeId");

-- CreateIndex
CREATE INDEX "StudentAchievement_schoolId_eventId_idx" ON "StudentAchievement"("schoolId", "eventId");

-- CreateIndex
CREATE UNIQUE INDEX "StudentAchievementVersion_schoolId_id_key" ON "StudentAchievementVersion"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "StudentAchievementVersion_schoolId_achievementId_version_key" ON "StudentAchievementVersion"("schoolId", "achievementId", "version");

-- CreateIndex
CREATE INDEX "StudentAchievementVersion_schoolId_studentId_idx" ON "StudentAchievementVersion"("schoolId", "studentId");

-- CreateIndex
CREATE INDEX "StudentAchievementVersion_schoolId_awardTypeId_idx" ON "StudentAchievementVersion"("schoolId", "awardTypeId");

-- CreateIndex
CREATE INDEX "StudentAchievementVersion_schoolId_eventId_idx" ON "StudentAchievementVersion"("schoolId", "eventId");

-- CreateIndex
CREATE INDEX "StudentAchievementVersion_changedById_idx" ON "StudentAchievementVersion"("changedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibrarySettings_schoolId_id_key" ON "LibrarySettings"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibrarySettings_schoolId_key" ON "LibrarySettings"("schoolId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryCategory_schoolId_id_key" ON "LibraryCategory"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryShelf_schoolId_id_key" ON "LibraryShelf"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryTitle_schoolId_id_key" ON "LibraryTitle"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryTitle_schoolId_title_idx" ON "LibraryTitle"("schoolId", "title");

-- CreateIndex
CREATE INDEX "LibraryTitle_schoolId_isbn_idx" ON "LibraryTitle"("schoolId", "isbn");

-- CreateIndex
CREATE INDEX "LibraryTitle_schoolId_categoryId_idx" ON "LibraryTitle"("schoolId", "categoryId");

-- CreateIndex
CREATE INDEX "LibraryTitle_schoolId_coverId_idx" ON "LibraryTitle"("schoolId", "coverId");

-- CreateIndex
CREATE INDEX "LibraryTitle_reviewedById_idx" ON "LibraryTitle"("reviewedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryBarcodeCounter_schoolId_id_key" ON "LibraryBarcodeCounter"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryBarcodeCounter_schoolId_key" ON "LibraryBarcodeCounter"("schoolId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryBarcode_number_key" ON "LibraryBarcode"("number");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryBarcode_schoolId_id_key" ON "LibraryBarcode"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryBarcode_issuedById_idx" ON "LibraryBarcode"("issuedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryCopy_barcodeId_key" ON "LibraryCopy"("barcodeId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryCopy_schoolId_id_key" ON "LibraryCopy"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryCopy_schoolId_barcodeId_key" ON "LibraryCopy"("schoolId", "barcodeId");

-- CreateIndex
CREATE INDEX "LibraryCopy_schoolId_titleId_status_idx" ON "LibraryCopy"("schoolId", "titleId", "status");

-- CreateIndex
CREATE INDEX "LibraryCopy_schoolId_shelfId_idx" ON "LibraryCopy"("schoolId", "shelfId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryImport_schoolId_id_key" ON "LibraryImport"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryImport_schoolId_fileId_idx" ON "LibraryImport"("schoolId", "fileId");

-- CreateIndex
CREATE INDEX "LibraryImport_confirmedById_idx" ON "LibraryImport"("confirmedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryImportRow_schoolId_id_key" ON "LibraryImportRow"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryImportRow_schoolId_importId_position_key" ON "LibraryImportRow"("schoolId", "importId", "position");

-- CreateIndex
CREATE INDEX "LibraryImportRow_schoolId_titleId_idx" ON "LibraryImportRow"("schoolId", "titleId");

-- CreateIndex
CREATE INDEX "LibraryImportRow_schoolId_copyId_idx" ON "LibraryImportRow"("schoolId", "copyId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryLoan_schoolId_id_key" ON "LibraryLoan"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryLoan_schoolId_borrowerId_status_idx" ON "LibraryLoan"("schoolId", "borrowerId", "status");

-- CreateIndex
CREATE INDEX "LibraryLoan_schoolId_status_dueDate_idx" ON "LibraryLoan"("schoolId", "status", "dueDate");

-- CreateIndex
CREATE INDEX "LibraryLoan_schoolId_copyId_createdAt_idx" ON "LibraryLoan"("schoolId", "copyId", "createdAt");

-- CreateIndex
CREATE INDEX "LibraryLoan_schoolId_issuedAt_idx" ON "LibraryLoan"("schoolId", "issuedAt");

-- CreateIndex
CREATE INDEX "LibraryLoan_issuedById_idx" ON "LibraryLoan"("issuedById");

-- CreateIndex
CREATE INDEX "LibraryLoan_returnedById_idx" ON "LibraryLoan"("returnedById");

-- CreateIndex
CREATE INDEX "LibraryLoan_undoneById_idx" ON "LibraryLoan"("undoneById");

-- CreateIndex
CREATE INDEX "LibraryLoan_schoolId_reservationId_idx" ON "LibraryLoan"("schoolId", "reservationId");

-- CreateIndex
CREATE INDEX "LibraryLoan_schoolId_displacedReservationId_idx" ON "LibraryLoan"("schoolId", "displacedReservationId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryRenewal_schoolId_id_key" ON "LibraryRenewal"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryRenewal_schoolId_loanId_idx" ON "LibraryRenewal"("schoolId", "loanId");

-- CreateIndex
CREATE INDEX "LibraryRenewal_renewedById_idx" ON "LibraryRenewal"("renewedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryExtraLoan_loanId_key" ON "LibraryExtraLoan"("loanId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryExtraLoan_schoolId_id_key" ON "LibraryExtraLoan"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryExtraLoan_schoolId_loanId_key" ON "LibraryExtraLoan"("schoolId", "loanId");

-- CreateIndex
CREATE INDEX "LibraryExtraLoan_approvedById_idx" ON "LibraryExtraLoan"("approvedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryTemporaryLimit_schoolId_id_key" ON "LibraryTemporaryLimit"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryTemporaryLimit_schoolId_borrowerId_idx" ON "LibraryTemporaryLimit"("schoolId", "borrowerId");

-- CreateIndex
CREATE INDEX "LibraryTemporaryLimit_approvedById_idx" ON "LibraryTemporaryLimit"("approvedById");

-- CreateIndex
CREATE INDEX "LibraryTemporaryLimit_endedEarlyById_idx" ON "LibraryTemporaryLimit"("endedEarlyById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryReservation_schoolId_id_key" ON "LibraryReservation"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryReservation_schoolId_titleId_status_placedAt_idx" ON "LibraryReservation"("schoolId", "titleId", "status", "placedAt");

-- CreateIndex
CREATE INDEX "LibraryReservation_schoolId_borrowerId_status_idx" ON "LibraryReservation"("schoolId", "borrowerId", "status");

-- CreateIndex
CREATE INDEX "LibraryReservation_placedById_idx" ON "LibraryReservation"("placedById");

-- CreateIndex
CREATE INDEX "LibraryReservation_schoolId_heldCopyId_idx" ON "LibraryReservation"("schoolId", "heldCopyId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryCopyEvent_schoolId_id_key" ON "LibraryCopyEvent"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryCopyEvent_schoolId_copyId_createdAt_idx" ON "LibraryCopyEvent"("schoolId", "copyId", "createdAt");

-- CreateIndex
CREATE INDEX "LibraryCopyEvent_schoolId_type_createdAt_idx" ON "LibraryCopyEvent"("schoolId", "type", "createdAt");

-- CreateIndex
CREATE INDEX "LibraryCopyEvent_schoolId_loanId_idx" ON "LibraryCopyEvent"("schoolId", "loanId");

-- CreateIndex
CREATE INDEX "LibraryCopyEvent_schoolId_replacementCopyId_idx" ON "LibraryCopyEvent"("schoolId", "replacementCopyId");

-- CreateIndex
CREATE INDEX "LibraryCopyEvent_replacementRecordedById_idx" ON "LibraryCopyEvent"("replacementRecordedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryBlock_schoolId_id_key" ON "LibraryBlock"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryBlock_schoolId_borrowerId_removedAt_idx" ON "LibraryBlock"("schoolId", "borrowerId", "removedAt");

-- CreateIndex
CREATE INDEX "LibraryBlock_schoolId_copyEventId_idx" ON "LibraryBlock"("schoolId", "copyEventId");

-- CreateIndex
CREATE INDEX "LibraryBlock_removedById_idx" ON "LibraryBlock"("removedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryFine_loanId_key" ON "LibraryFine"("loanId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryFine_schoolId_id_key" ON "LibraryFine"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryFine_schoolId_loanId_key" ON "LibraryFine"("schoolId", "loanId");

-- CreateIndex
CREATE INDEX "LibraryFine_cancelledById_idx" ON "LibraryFine"("cancelledById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryFinePeriod_schoolId_id_key" ON "LibraryFinePeriod"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryFinePayment_schoolId_id_key" ON "LibraryFinePayment"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryFinePayment_schoolId_fineId_idx" ON "LibraryFinePayment"("schoolId", "fineId");

-- CreateIndex
CREATE INDEX "LibraryFinePayment_recordedById_idx" ON "LibraryFinePayment"("recordedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryStocktake_schoolId_id_key" ON "LibraryStocktake"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryStocktake_finishedById_idx" ON "LibraryStocktake"("finishedById");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryStocktakeShelf_schoolId_id_key" ON "LibraryStocktakeShelf"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryStocktakeShelf_schoolId_stocktakeId_shelfId_key" ON "LibraryStocktakeShelf"("schoolId", "stocktakeId", "shelfId");

-- CreateIndex
CREATE INDEX "LibraryStocktakeShelf_schoolId_shelfId_idx" ON "LibraryStocktakeShelf"("schoolId", "shelfId");

-- CreateIndex
CREATE UNIQUE INDEX "LibraryStocktakeScan_schoolId_id_key" ON "LibraryStocktakeScan"("schoolId", "id");

-- CreateIndex
CREATE INDEX "LibraryStocktakeScan_schoolId_stocktakeId_barcode_idx" ON "LibraryStocktakeScan"("schoolId", "stocktakeId", "barcode");

-- CreateIndex
CREATE INDEX "LibraryStocktakeScan_schoolId_shelfId_idx" ON "LibraryStocktakeScan"("schoolId", "shelfId");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceFund_schoolId_id_key" ON "FinanceFund"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceChargeType_schoolId_id_key" ON "FinanceChargeType"("schoolId", "id");

-- CreateIndex
CREATE INDEX "FinanceChargeType_schoolId_fundId_idx" ON "FinanceChargeType"("schoolId", "fundId");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceFeeAmount_schoolId_id_key" ON "FinanceFeeAmount"("schoolId", "id");

-- CreateIndex
CREATE INDEX "FinanceFeeAmount_schoolId_chargeTypeId_yearId_idx" ON "FinanceFeeAmount"("schoolId", "chargeTypeId", "yearId");

-- CreateIndex
CREATE INDEX "FinanceFeeAmount_schoolId_yearId_idx" ON "FinanceFeeAmount"("schoolId", "yearId");

-- CreateIndex
CREATE INDEX "FinanceFeeAmount_schoolId_termId_idx" ON "FinanceFeeAmount"("schoolId", "termId");

-- CreateIndex
CREATE INDEX "FinanceFeeAmount_schoolId_gradeId_idx" ON "FinanceFeeAmount"("schoolId", "gradeId");

-- CreateIndex
CREATE INDEX "FinanceFeeAmount_schoolId_streamId_idx" ON "FinanceFeeAmount"("schoolId", "streamId");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceConcessionType_schoolId_id_key" ON "FinanceConcessionType"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceIncomeCategory_schoolId_id_key" ON "FinanceIncomeCategory"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceExpenseCategory_schoolId_id_key" ON "FinanceExpenseCategory"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceSettings_schoolId_id_key" ON "FinanceSettings"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceSettings_schoolId_key" ON "FinanceSettings"("schoolId");

-- CreateIndex
CREATE INDEX "FinanceSettings_schoolId_libraryFineFundId_idx" ON "FinanceSettings"("schoolId", "libraryFineFundId");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceCounter_schoolId_id_key" ON "FinanceCounter"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceCounter_schoolId_kind_key" ON "FinanceCounter"("schoolId", "kind");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceCharge_libraryFineId_key" ON "FinanceCharge"("libraryFineId");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceCharge_schoolId_id_key" ON "FinanceCharge"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceCharge_schoolId_libraryFineId_key" ON "FinanceCharge"("schoolId", "libraryFineId");

-- CreateIndex
CREATE INDEX "FinanceCharge_schoolId_studentId_state_idx" ON "FinanceCharge"("schoolId", "studentId", "state");

-- CreateIndex
CREATE INDEX "FinanceCharge_schoolId_state_dueDate_idx" ON "FinanceCharge"("schoolId", "state", "dueDate");

-- CreateIndex
CREATE INDEX "FinanceCharge_schoolId_chargeTypeId_idx" ON "FinanceCharge"("schoolId", "chargeTypeId");

-- CreateIndex
CREATE INDEX "FinanceCharge_schoolId_fundId_idx" ON "FinanceCharge"("schoolId", "fundId");

-- CreateIndex
CREATE INDEX "FinanceCharge_schoolId_yearId_idx" ON "FinanceCharge"("schoolId", "yearId");

-- CreateIndex
CREATE INDEX "FinanceCharge_schoolId_termId_idx" ON "FinanceCharge"("schoolId", "termId");

-- CreateIndex
CREATE INDEX "FinanceCharge_issuedById_idx" ON "FinanceCharge"("issuedById");

-- CreateIndex
CREATE INDEX "FinanceCharge_cancelledById_idx" ON "FinanceCharge"("cancelledById");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceConcession_schoolId_id_key" ON "FinanceConcession"("schoolId", "id");

-- CreateIndex
CREATE INDEX "FinanceConcession_schoolId_studentId_state_idx" ON "FinanceConcession"("schoolId", "studentId", "state");

-- CreateIndex
CREATE INDEX "FinanceConcession_schoolId_state_idx" ON "FinanceConcession"("schoolId", "state");

-- CreateIndex
CREATE INDEX "FinanceConcession_schoolId_typeId_idx" ON "FinanceConcession"("schoolId", "typeId");

-- CreateIndex
CREATE INDEX "FinanceConcession_schoolId_startsInTermId_idx" ON "FinanceConcession"("schoolId", "startsInTermId");

-- CreateIndex
CREATE INDEX "FinanceConcession_schoolId_startsInYearId_idx" ON "FinanceConcession"("schoolId", "startsInYearId");

-- CreateIndex
CREATE INDEX "FinanceConcession_proposedById_idx" ON "FinanceConcession"("proposedById");

-- CreateIndex
CREATE INDEX "FinanceConcession_decidedById_idx" ON "FinanceConcession"("decidedById");

-- CreateIndex
CREATE INDEX "FinanceConcession_endedById_idx" ON "FinanceConcession"("endedById");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceConcessionChargeType_schoolId_id_key" ON "FinanceConcessionChargeType"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceConcessionChargeType_schoolId_concessionId_chargeTyp_key" ON "FinanceConcessionChargeType"("schoolId", "concessionId", "chargeTypeId");

-- CreateIndex
CREATE INDEX "FinanceConcessionChargeType_schoolId_chargeTypeId_idx" ON "FinanceConcessionChargeType"("schoolId", "chargeTypeId");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceReceipt_schoolId_id_key" ON "FinanceReceipt"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceReceipt_schoolId_number_key" ON "FinanceReceipt"("schoolId", "number");

-- CreateIndex
CREATE UNIQUE INDEX "FinancePayment_receiptId_key" ON "FinancePayment"("receiptId");

-- CreateIndex
CREATE UNIQUE INDEX "FinancePayment_schoolId_id_key" ON "FinancePayment"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinancePayment_schoolId_receiptId_key" ON "FinancePayment"("schoolId", "receiptId");

-- CreateIndex
CREATE INDEX "FinancePayment_schoolId_date_idx" ON "FinancePayment"("schoolId", "date");

-- CreateIndex
CREATE INDEX "FinancePayment_schoolId_studentId_state_idx" ON "FinancePayment"("schoolId", "studentId", "state");

-- CreateIndex
CREATE INDEX "FinancePayment_cancelledById_idx" ON "FinancePayment"("cancelledById");

-- CreateIndex
CREATE INDEX "FinancePayment_recordedById_idx" ON "FinancePayment"("recordedById");

-- CreateIndex
CREATE UNIQUE INDEX "FinancePaymentAllocation_libraryFinePaymentId_key" ON "FinancePaymentAllocation"("libraryFinePaymentId");

-- CreateIndex
CREATE UNIQUE INDEX "FinancePaymentAllocation_schoolId_id_key" ON "FinancePaymentAllocation"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinancePaymentAllocation_schoolId_libraryFinePaymentId_key" ON "FinancePaymentAllocation"("schoolId", "libraryFinePaymentId");

-- CreateIndex
CREATE INDEX "FinancePaymentAllocation_schoolId_paymentId_idx" ON "FinancePaymentAllocation"("schoolId", "paymentId");

-- CreateIndex
CREATE INDEX "FinancePaymentAllocation_schoolId_chargeId_idx" ON "FinancePaymentAllocation"("schoolId", "chargeId");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceOtherIncome_receiptId_key" ON "FinanceOtherIncome"("receiptId");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceOtherIncome_schoolId_id_key" ON "FinanceOtherIncome"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceOtherIncome_schoolId_receiptId_key" ON "FinanceOtherIncome"("schoolId", "receiptId");

-- CreateIndex
CREATE INDEX "FinanceOtherIncome_schoolId_date_idx" ON "FinanceOtherIncome"("schoolId", "date");

-- CreateIndex
CREATE INDEX "FinanceOtherIncome_schoolId_fundId_idx" ON "FinanceOtherIncome"("schoolId", "fundId");

-- CreateIndex
CREATE INDEX "FinanceOtherIncome_schoolId_categoryId_idx" ON "FinanceOtherIncome"("schoolId", "categoryId");

-- CreateIndex
CREATE INDEX "FinanceOtherIncome_cancelledById_idx" ON "FinanceOtherIncome"("cancelledById");

-- CreateIndex
CREATE INDEX "FinanceOtherIncome_recordedById_idx" ON "FinanceOtherIncome"("recordedById");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceRefund_schoolId_id_key" ON "FinanceRefund"("schoolId", "id");

-- CreateIndex
CREATE INDEX "FinanceRefund_schoolId_state_idx" ON "FinanceRefund"("schoolId", "state");

-- CreateIndex
CREATE INDEX "FinanceRefund_schoolId_studentId_state_idx" ON "FinanceRefund"("schoolId", "studentId", "state");

-- CreateIndex
CREATE INDEX "FinanceRefund_schoolId_paymentId_idx" ON "FinanceRefund"("schoolId", "paymentId");

-- CreateIndex
CREATE INDEX "FinanceRefund_proposedById_idx" ON "FinanceRefund"("proposedById");

-- CreateIndex
CREATE INDEX "FinanceRefund_decidedById_idx" ON "FinanceRefund"("decidedById");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceExpense_schoolId_id_key" ON "FinanceExpense"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceExpense_schoolId_number_key" ON "FinanceExpense"("schoolId", "number");

-- CreateIndex
CREATE INDEX "FinanceExpense_schoolId_date_idx" ON "FinanceExpense"("schoolId", "date");

-- CreateIndex
CREATE INDEX "FinanceExpense_schoolId_state_idx" ON "FinanceExpense"("schoolId", "state");

-- CreateIndex
CREATE INDEX "FinanceExpense_schoolId_fundId_idx" ON "FinanceExpense"("schoolId", "fundId");

-- CreateIndex
CREATE INDEX "FinanceExpense_schoolId_categoryId_idx" ON "FinanceExpense"("schoolId", "categoryId");

-- CreateIndex
CREATE INDEX "FinanceExpense_schoolId_billId_idx" ON "FinanceExpense"("schoolId", "billId");

-- CreateIndex
CREATE INDEX "FinanceExpense_recordedById_idx" ON "FinanceExpense"("recordedById");

-- CreateIndex
CREATE INDEX "FinanceExpense_decidedById_idx" ON "FinanceExpense"("decidedById");

-- CreateIndex
CREATE INDEX "FinanceExpense_cancelledById_idx" ON "FinanceExpense"("cancelledById");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceBudget_schoolId_id_key" ON "FinanceBudget"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceBudget_schoolId_fundId_yearId_categoryId_key" ON "FinanceBudget"("schoolId", "fundId", "yearId", "categoryId");

-- CreateIndex
CREATE INDEX "FinanceBudget_schoolId_yearId_idx" ON "FinanceBudget"("schoolId", "yearId");

-- CreateIndex
CREATE INDEX "FinanceBudget_schoolId_categoryId_idx" ON "FinanceBudget"("schoolId", "categoryId");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceMonthClosing_schoolId_id_key" ON "FinanceMonthClosing"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "FinanceMonthClosing_schoolId_month_key" ON "FinanceMonthClosing"("schoolId", "month");

-- CreateIndex
CREATE INDEX "FinanceMonthClosing_closedById_idx" ON "FinanceMonthClosing"("closedById");

-- CreateIndex
CREATE INDEX "FinanceMonthClosing_reopenedById_idx" ON "FinanceMonthClosing"("reopenedById");

-- CreateIndex
CREATE UNIQUE INDEX "Department_schoolId_id_key" ON "Department"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "DepartmentHeadAssignment_schoolId_id_key" ON "DepartmentHeadAssignment"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Notification_schoolId_id_key" ON "Notification"("schoolId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "Announcement_schoolId_id_key" ON "Announcement"("schoolId", "id");

-- AddForeignKey
ALTER TABLE "School" ADD CONSTRAINT "School_code_fkey" FOREIGN KEY ("code") REFERENCES "SchoolCode"("code") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolDeletion" ADD CONSTRAINT "SchoolDeletion_exportId_fkey" FOREIGN KEY ("exportId") REFERENCES "SchoolExport"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolDeletion" ADD CONSTRAINT "SchoolDeletion_scheduledById_fkey" FOREIGN KEY ("scheduledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolDeletion" ADD CONSTRAINT "SchoolDeletion_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolDeletion" ADD CONSTRAINT "SchoolDeletion_deletedById_fkey" FOREIGN KEY ("deletedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "PlatformActivityEntry" ADD CONSTRAINT "PlatformActivityEntry_platformAdminId_fkey" FOREIGN KEY ("platformAdminId") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "PlatformNotice" ADD CONSTRAINT "PlatformNotice_postedById_fkey" FOREIGN KEY ("postedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "PlatformNotice" ADD CONSTRAINT "PlatformNotice_withdrawnById_fkey" FOREIGN KEY ("withdrawnById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "PlatformNoticeSchool" ADD CONSTRAINT "PlatformNoticeSchool_noticeId_fkey" FOREIGN KEY ("noticeId") REFERENCES "PlatformNotice"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "PlatformNoticeSchool" ADD CONSTRAINT "PlatformNoticeSchool_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Account" ADD CONSTRAINT "Account_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Account" ADD CONSTRAINT "Account_schoolId_personId_fkey" FOREIGN KEY ("schoolId", "personId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "EmailLink" ADD CONSTRAINT "EmailLink_accountId_fkey" FOREIGN KEY ("accountId") REFERENCES "Account"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Session" ADD CONSTRAINT "Session_accountId_fkey" FOREIGN KEY ("accountId") REFERENCES "Account"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SignInChallenge" ADD CONSTRAINT "SignInChallenge_accountId_fkey" FOREIGN KEY ("accountId") REFERENCES "Account"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "KnownDevice" ADD CONSTRAINT "KnownDevice_accountId_fkey" FOREIGN KEY ("accountId") REFERENCES "Account"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "IdempotencyKey" ADD CONSTRAINT "IdempotencyKey_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "IdempotencyKey" ADD CONSTRAINT "IdempotencyKey_accountId_fkey" FOREIGN KEY ("accountId") REFERENCES "Account"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicYear" ADD CONSTRAINT "AcademicYear_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Term" ADD CONSTRAINT "Term_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Term" ADD CONSTRAINT "Term_schoolId_academicYearId_fkey" FOREIGN KEY ("schoolId", "academicYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grade" ADD CONSTRAINT "Grade_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Stream" ADD CONSTRAINT "Stream_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Section" ADD CONSTRAINT "Section_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SectionGrade" ADD CONSTRAINT "SectionGrade_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SectionGrade" ADD CONSTRAINT "SectionGrade_schoolId_sectionId_fkey" FOREIGN KEY ("schoolId", "sectionId") REFERENCES "Section"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SectionGrade" ADD CONSTRAINT "SectionGrade_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SectionStream" ADD CONSTRAINT "SectionStream_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SectionStream" ADD CONSTRAINT "SectionStream_schoolId_sectionId_fkey" FOREIGN KEY ("schoolId", "sectionId") REFERENCES "Section"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SectionStream" ADD CONSTRAINT "SectionStream_schoolId_streamId_fkey" FOREIGN KEY ("schoolId", "streamId") REFERENCES "Stream"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolClass" ADD CONSTRAINT "SchoolClass_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolClass" ADD CONSTRAINT "SchoolClass_schoolId_academicYearId_fkey" FOREIGN KEY ("schoolId", "academicYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolClass" ADD CONSTRAINT "SchoolClass_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolClass" ADD CONSTRAINT "SchoolClass_schoolId_streamId_fkey" FOREIGN KEY ("schoolId", "streamId") REFERENCES "Stream"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Subject" ADD CONSTRAINT "Subject_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SubjectGrade" ADD CONSTRAINT "SubjectGrade_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SubjectGrade" ADD CONSTRAINT "SubjectGrade_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SubjectGrade" ADD CONSTRAINT "SubjectGrade_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Room" ADD CONSTRAINT "Room_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Preset" ADD CONSTRAINT "Preset_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Preset" ADD CONSTRAINT "Preset_schoolId_copiedFromId_fkey" FOREIGN KEY ("schoolId", "copiedFromId") REFERENCES "Preset"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "PresetItem" ADD CONSTRAINT "PresetItem_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "PresetItem" ADD CONSTRAINT "PresetItem_schoolId_presetId_fkey" FOREIGN KEY ("schoolId", "presetId") REFERENCES "Preset"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AssignmentPreset" ADD CONSTRAINT "AssignmentPreset_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AssignmentPreset" ADD CONSTRAINT "AssignmentPreset_schoolId_presetId_fkey" FOREIGN KEY ("schoolId", "presetId") REFERENCES "Preset"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_personId_fkey" FOREIGN KEY ("schoolId", "personId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_streamId_fkey" FOREIGN KEY ("schoolId", "streamId") REFERENCES "Stream"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_sectionId_fkey" FOREIGN KEY ("schoolId", "sectionId") REFERENCES "Section"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_houseId_fkey" FOREIGN KEY ("schoolId", "houseId") REFERENCES "House"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_clubId_fkey" FOREIGN KEY ("schoolId", "clubId") REFERENCES "Club"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_departmentId_fkey" FOREIGN KEY ("schoolId", "departmentId") REFERENCES "Department"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_scopeSubjectId_fkey" FOREIGN KEY ("schoolId", "scopeSubjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_presetId_fkey" FOREIGN KEY ("schoolId", "presetId") REFERENCES "Preset"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_classTeacherAssignmentId_fkey" FOREIGN KEY ("schoolId", "classTeacherAssignmentId") REFERENCES "ClassTeacherAssignment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_subjectAssignmentId_fkey" FOREIGN KEY ("schoolId", "subjectAssignmentId") REFERENCES "SubjectAssignment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_sectionHeadAssignmentId_fkey" FOREIGN KEY ("schoolId", "sectionHeadAssignmentId") REFERENCES "SectionHeadAssignment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_coordinatorAssignmentId_fkey" FOREIGN KEY ("schoolId", "coordinatorAssignmentId") REFERENCES "CoordinatorAssignment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_departmentHeadAssignmentId_fkey" FOREIGN KEY ("schoolId", "departmentHeadAssignmentId") REFERENCES "DepartmentHeadAssignment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_inChargeAssignmentId_fkey" FOREIGN KEY ("schoolId", "inChargeAssignmentId") REFERENCES "InChargeAssignment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_schoolId_registerReliefAssignmentId_fkey" FOREIGN KEY ("schoolId", "registerReliefAssignmentId") REFERENCES "RegisterReliefAssignment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "GrantScopeGrade" ADD CONSTRAINT "GrantScopeGrade_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "GrantScopeGrade" ADD CONSTRAINT "GrantScopeGrade_schoolId_grantId_fkey" FOREIGN KEY ("schoolId", "grantId") REFERENCES "Grant"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "GrantScopeGrade" ADD CONSTRAINT "GrantScopeGrade_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StoredFile" ADD CONSTRAINT "StoredFile_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityEntry" ADD CONSTRAINT "ActivityEntry_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityEntry" ADD CONSTRAINT "ActivityEntry_actorId_fkey" FOREIGN KEY ("actorId") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Person" ADD CONSTRAINT "Person_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Person" ADD CONSTRAINT "Person_schoolId_photoId_fkey" FOREIGN KEY ("schoolId", "photoId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "PaideonIdCounter" ADD CONSTRAINT "PaideonIdCounter_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "RetiredPaideonId" ADD CONSTRAINT "RetiredPaideonId_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Student" ADD CONSTRAINT "Student_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Student" ADD CONSTRAINT "Student_schoolId_personId_fkey" FOREIGN KEY ("schoolId", "personId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Student" ADD CONSTRAINT "Student_schoolId_gradeAtAdmissionId_fkey" FOREIGN KEY ("schoolId", "gradeAtAdmissionId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAdmissionNumber" ADD CONSTRAINT "StudentAdmissionNumber_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAdmissionNumber" ADD CONSTRAINT "StudentAdmissionNumber_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Guardian" ADD CONSTRAINT "Guardian_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Guardian" ADD CONSTRAINT "Guardian_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClassMembership" ADD CONSTRAINT "ClassMembership_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClassMembership" ADD CONSTRAINT "ClassMembership_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClassMembership" ADD CONSTRAINT "ClassMembership_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocumentType" ADD CONSTRAINT "StudentDocumentType_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocument" ADD CONSTRAINT "StudentDocument_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocument" ADD CONSTRAINT "StudentDocument_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocument" ADD CONSTRAINT "StudentDocument_schoolId_typeId_fkey" FOREIGN KEY ("schoolId", "typeId") REFERENCES "StudentDocumentType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocument" ADD CONSTRAINT "StudentDocument_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocument" ADD CONSTRAINT "StudentDocument_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocumentDeletion" ADD CONSTRAINT "StudentDocumentDeletion_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocumentDeletion" ADD CONSTRAINT "StudentDocumentDeletion_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocumentDeletion" ADD CONSTRAINT "StudentDocumentDeletion_schoolId_typeId_fkey" FOREIGN KEY ("schoolId", "typeId") REFERENCES "StudentDocumentType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentDocumentDeletion" ADD CONSTRAINT "StudentDocumentDeletion_deletedById_fkey" FOREIGN KEY ("deletedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentSubmission" ADD CONSTRAINT "StudentSubmission_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentSubmission" ADD CONSTRAINT "StudentSubmission_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentSubmission" ADD CONSTRAINT "StudentSubmission_submittedById_fkey" FOREIGN KEY ("submittedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentSubmission" ADD CONSTRAINT "StudentSubmission_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentEditor" ADD CONSTRAINT "StudentEditor_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentEditor" ADD CONSTRAINT "StudentEditor_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentEditor" ADD CONSTRAINT "StudentEditor_accountId_fkey" FOREIGN KEY ("accountId") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentChangeRequest" ADD CONSTRAINT "StudentChangeRequest_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentChangeRequest" ADD CONSTRAINT "StudentChangeRequest_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentChangeRequest" ADD CONSTRAINT "StudentChangeRequest_requestedById_fkey" FOREIGN KEY ("requestedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentChangeRequest" ADD CONSTRAINT "StudentChangeRequest_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentImport" ADD CONSTRAINT "StudentImport_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentImport" ADD CONSTRAINT "StudentImport_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentImport" ADD CONSTRAINT "StudentImport_confirmedById_fkey" FOREIGN KEY ("confirmedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentImportItem" ADD CONSTRAINT "StudentImportItem_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentImportItem" ADD CONSTRAINT "StudentImportItem_schoolId_importId_fkey" FOREIGN KEY ("schoolId", "importId") REFERENCES "StudentImport"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentImportItem" ADD CONSTRAINT "StudentImportItem_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotion" ADD CONSTRAINT "StudentPromotion_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotion" ADD CONSTRAINT "StudentPromotion_schoolId_fromYearId_fkey" FOREIGN KEY ("schoolId", "fromYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotion" ADD CONSTRAINT "StudentPromotion_schoolId_toYearId_fkey" FOREIGN KEY ("schoolId", "toYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotion" ADD CONSTRAINT "StudentPromotion_approvedById_fkey" FOREIGN KEY ("approvedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotion" ADD CONSTRAINT "StudentPromotion_undoneById_fkey" FOREIGN KEY ("undoneById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotionItem" ADD CONSTRAINT "StudentPromotionItem_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotionItem" ADD CONSTRAINT "StudentPromotionItem_schoolId_promotionId_fkey" FOREIGN KEY ("schoolId", "promotionId") REFERENCES "StudentPromotion"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotionItem" ADD CONSTRAINT "StudentPromotionItem_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotionItem" ADD CONSTRAINT "StudentPromotionItem_schoolId_fromClassId_fkey" FOREIGN KEY ("schoolId", "fromClassId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotionItem" ADD CONSTRAINT "StudentPromotionItem_schoolId_toClassId_fkey" FOREIGN KEY ("schoolId", "toClassId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotionItem" ADD CONSTRAINT "StudentPromotionItem_schoolId_endedMembershipId_fkey" FOREIGN KEY ("schoolId", "endedMembershipId") REFERENCES "ClassMembership"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentPromotionItem" ADD CONSTRAINT "StudentPromotionItem_schoolId_startedMembershipId_fkey" FOREIGN KEY ("schoolId", "startedMembershipId") REFERENCES "ClassMembership"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentLeaving" ADD CONSTRAINT "StudentLeaving_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentLeaving" ADD CONSTRAINT "StudentLeaving_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentLeaving" ADD CONSTRAINT "StudentLeaving_schoolId_promotionId_fkey" FOREIGN KEY ("schoolId", "promotionId") REFERENCES "StudentPromotion"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentLeaving" ADD CONSTRAINT "StudentLeaving_schoolId_membershipId_fkey" FOREIGN KEY ("schoolId", "membershipId") REFERENCES "ClassMembership"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentLeaving" ADD CONSTRAINT "StudentLeaving_undoneById_fkey" FOREIGN KEY ("undoneById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentReturn" ADD CONSTRAINT "StudentReturn_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentReturn" ADD CONSTRAINT "StudentReturn_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentReturn" ADD CONSTRAINT "StudentReturn_endedById_fkey" FOREIGN KEY ("endedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentSettings" ADD CONSTRAINT "StudentSettings_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentSettings" ADD CONSTRAINT "StudentSettings_schoolId_firstEmailGradeId_fkey" FOREIGN KEY ("schoolId", "firstEmailGradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffEmploymentType" ADD CONSTRAINT "StaffEmploymentType_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffMember" ADD CONSTRAINT "StaffMember_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffMember" ADD CONSTRAINT "StaffMember_schoolId_personId_fkey" FOREIGN KEY ("schoolId", "personId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffMember" ADD CONSTRAINT "StaffMember_schoolId_employmentTypeId_fkey" FOREIGN KEY ("schoolId", "employmentTypeId") REFERENCES "StaffEmploymentType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffEmployeeIdHistory" ADD CONSTRAINT "StaffEmployeeIdHistory_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffEmployeeIdHistory" ADD CONSTRAINT "StaffEmployeeIdHistory_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffTypeChange" ADD CONSTRAINT "StaffTypeChange_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffTypeChange" ADD CONSTRAINT "StaffTypeChange_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffQualification" ADD CONSTRAINT "StaffQualification_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffQualification" ADD CONSTRAINT "StaffQualification_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffQualification" ADD CONSTRAINT "StaffQualification_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffQualification" ADD CONSTRAINT "StaffQualification_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocumentType" ADD CONSTRAINT "StaffDocumentType_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocument" ADD CONSTRAINT "StaffDocument_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocument" ADD CONSTRAINT "StaffDocument_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocument" ADD CONSTRAINT "StaffDocument_schoolId_typeId_fkey" FOREIGN KEY ("schoolId", "typeId") REFERENCES "StaffDocumentType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocument" ADD CONSTRAINT "StaffDocument_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocument" ADD CONSTRAINT "StaffDocument_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocumentDeletion" ADD CONSTRAINT "StaffDocumentDeletion_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocumentDeletion" ADD CONSTRAINT "StaffDocumentDeletion_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocumentDeletion" ADD CONSTRAINT "StaffDocumentDeletion_schoolId_typeId_fkey" FOREIGN KEY ("schoolId", "typeId") REFERENCES "StaffDocumentType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffDocumentDeletion" ADD CONSTRAINT "StaffDocumentDeletion_deletedById_fkey" FOREIGN KEY ("deletedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffSubmission" ADD CONSTRAINT "StaffSubmission_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffSubmission" ADD CONSTRAINT "StaffSubmission_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffSubmission" ADD CONSTRAINT "StaffSubmission_submittedById_fkey" FOREIGN KEY ("submittedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffSubmission" ADD CONSTRAINT "StaffSubmission_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffEditor" ADD CONSTRAINT "StaffEditor_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffEditor" ADD CONSTRAINT "StaffEditor_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffEditor" ADD CONSTRAINT "StaffEditor_accountId_fkey" FOREIGN KEY ("accountId") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffChangeRequest" ADD CONSTRAINT "StaffChangeRequest_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffChangeRequest" ADD CONSTRAINT "StaffChangeRequest_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffChangeRequest" ADD CONSTRAINT "StaffChangeRequest_requestedById_fkey" FOREIGN KEY ("requestedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffChangeRequest" ADD CONSTRAINT "StaffChangeRequest_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffImport" ADD CONSTRAINT "StaffImport_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffImport" ADD CONSTRAINT "StaffImport_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffImport" ADD CONSTRAINT "StaffImport_confirmedById_fkey" FOREIGN KEY ("confirmedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffImportItem" ADD CONSTRAINT "StaffImportItem_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffImportItem" ADD CONSTRAINT "StaffImportItem_schoolId_importId_fkey" FOREIGN KEY ("schoolId", "importId") REFERENCES "StaffImport"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffImportItem" ADD CONSTRAINT "StaffImportItem_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClassTeacherAssignment" ADD CONSTRAINT "ClassTeacherAssignment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClassTeacherAssignment" ADD CONSTRAINT "ClassTeacherAssignment_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClassTeacherAssignment" ADD CONSTRAINT "ClassTeacherAssignment_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SubjectAssignment" ADD CONSTRAINT "SubjectAssignment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SubjectAssignment" ADD CONSTRAINT "SubjectAssignment_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SubjectAssignment" ADD CONSTRAINT "SubjectAssignment_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SubjectAssignment" ADD CONSTRAINT "SubjectAssignment_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SectionHeadAssignment" ADD CONSTRAINT "SectionHeadAssignment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SectionHeadAssignment" ADD CONSTRAINT "SectionHeadAssignment_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SectionHeadAssignment" ADD CONSTRAINT "SectionHeadAssignment_schoolId_sectionId_fkey" FOREIGN KEY ("schoolId", "sectionId") REFERENCES "Section"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CoordinatorAssignment" ADD CONSTRAINT "CoordinatorAssignment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CoordinatorAssignment" ADD CONSTRAINT "CoordinatorAssignment_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CoordinatorAssignment" ADD CONSTRAINT "CoordinatorAssignment_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CoordinatorAssignmentGrade" ADD CONSTRAINT "CoordinatorAssignmentGrade_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CoordinatorAssignmentGrade" ADD CONSTRAINT "CoordinatorAssignmentGrade_schoolId_assignmentId_fkey" FOREIGN KEY ("schoolId", "assignmentId") REFERENCES "CoordinatorAssignment"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CoordinatorAssignmentGrade" ADD CONSTRAINT "CoordinatorAssignmentGrade_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffAttendanceDay" ADD CONSTRAINT "StaffAttendanceDay_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffAttendanceDay" ADD CONSTRAINT "StaffAttendanceDay_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaveType" ADD CONSTRAINT "StaffLeaveType_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaveRequest" ADD CONSTRAINT "StaffLeaveRequest_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaveRequest" ADD CONSTRAINT "StaffLeaveRequest_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaveRequest" ADD CONSTRAINT "StaffLeaveRequest_schoolId_typeId_fkey" FOREIGN KEY ("schoolId", "typeId") REFERENCES "StaffLeaveType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaveRequest" ADD CONSTRAINT "StaffLeaveRequest_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaveChange" ADD CONSTRAINT "StaffLeaveChange_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaveChange" ADD CONSTRAINT "StaffLeaveChange_schoolId_requestId_fkey" FOREIGN KEY ("schoolId", "requestId") REFERENCES "StaffLeaveRequest"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaveChange" ADD CONSTRAINT "StaffLeaveChange_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaving" ADD CONSTRAINT "StaffLeaving_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaving" ADD CONSTRAINT "StaffLeaving_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffLeaving" ADD CONSTRAINT "StaffLeaving_undoneById_fkey" FOREIGN KEY ("undoneById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffReturn" ADD CONSTRAINT "StaffReturn_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffReturn" ADD CONSTRAINT "StaffReturn_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffReturn" ADD CONSTRAINT "StaffReturn_endedById_fkey" FOREIGN KEY ("endedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffPerformanceNote" ADD CONSTRAINT "StaffPerformanceNote_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffPerformanceNote" ADD CONSTRAINT "StaffPerformanceNote_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffPerformanceNote" ADD CONSTRAINT "StaffPerformanceNote_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffPerformanceNoteVersion" ADD CONSTRAINT "StaffPerformanceNoteVersion_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffPerformanceNoteVersion" ADD CONSTRAINT "StaffPerformanceNoteVersion_schoolId_noteId_fkey" FOREIGN KEY ("schoolId", "noteId") REFERENCES "StaffPerformanceNote"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffPerformanceNoteVersion" ADD CONSTRAINT "StaffPerformanceNoteVersion_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffPerformanceNoteVersion" ADD CONSTRAINT "StaffPerformanceNoteVersion_writtenById_fkey" FOREIGN KEY ("writtenById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StaffSettings" ADD CONSTRAINT "StaffSettings_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarSettings" ADD CONSTRAINT "CalendarSettings_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarDate" ADD CONSTRAINT "CalendarDate_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarDate" ADD CONSTRAINT "CalendarDate_nationalHolidayId_fkey" FOREIGN KEY ("nationalHolidayId") REFERENCES "NationalHoliday"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarDate" ADD CONSTRAINT "CalendarDate_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarDateGrade" ADD CONSTRAINT "CalendarDateGrade_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarDateGrade" ADD CONSTRAINT "CalendarDateGrade_schoolId_calendarDateId_fkey" FOREIGN KEY ("schoolId", "calendarDateId") REFERENCES "CalendarDate"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarDateGrade" ADD CONSTRAINT "CalendarDateGrade_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarDateClass" ADD CONSTRAINT "CalendarDateClass_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarDateClass" ADD CONSTRAINT "CalendarDateClass_schoolId_calendarDateId_fkey" FOREIGN KEY ("schoolId", "calendarDateId") REFERENCES "CalendarDate"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarDateClass" ADD CONSTRAINT "CalendarDateClass_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarNationalHolidayDecision" ADD CONSTRAINT "CalendarNationalHolidayDecision_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarNationalHolidayDecision" ADD CONSTRAINT "CalendarNationalHolidayDecision_nationalHolidayId_fkey" FOREIGN KEY ("nationalHolidayId") REFERENCES "NationalHoliday"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarNationalHolidayDecision" ADD CONSTRAINT "CalendarNationalHolidayDecision_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarCategory" ADD CONSTRAINT "CalendarCategory_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_schoolId_categoryId_fkey" FOREIGN KEY ("schoolId", "categoryId") REFERENCES "CalendarCategory"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_schoolId_roomId_fkey" FOREIGN KEY ("schoolId", "roomId") REFERENCES "Room"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_schoolId_organiserPersonId_fkey" FOREIGN KEY ("schoolId", "organiserPersonId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_schoolId_continuesEntryId_fkey" FOREIGN KEY ("schoolId", "continuesEntryId") REFERENCES "CalendarEntry"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_submittedById_fkey" FOREIGN KEY ("submittedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_publishedById_fkey" FOREIGN KEY ("publishedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryAudience" ADD CONSTRAINT "CalendarEntryAudience_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryAudience" ADD CONSTRAINT "CalendarEntryAudience_schoolId_entryId_fkey" FOREIGN KEY ("schoolId", "entryId") REFERENCES "CalendarEntry"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryAudience" ADD CONSTRAINT "CalendarEntryAudience_schoolId_sectionId_fkey" FOREIGN KEY ("schoolId", "sectionId") REFERENCES "Section"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryAudience" ADD CONSTRAINT "CalendarEntryAudience_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryAudience" ADD CONSTRAINT "CalendarEntryAudience_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryAudience" ADD CONSTRAINT "CalendarEntryAudience_schoolId_clubId_fkey" FOREIGN KEY ("schoolId", "clubId") REFERENCES "Club"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryAudience" ADD CONSTRAINT "CalendarEntryAudience_schoolId_houseId_fkey" FOREIGN KEY ("schoolId", "houseId") REFERENCES "House"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryAudience" ADD CONSTRAINT "CalendarEntryAudience_schoolId_personId_fkey" FOREIGN KEY ("schoolId", "personId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryFile" ADD CONSTRAINT "CalendarEntryFile_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryFile" ADD CONSTRAINT "CalendarEntryFile_schoolId_entryId_fkey" FOREIGN KEY ("schoolId", "entryId") REFERENCES "CalendarEntry"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryFile" ADD CONSTRAINT "CalendarEntryFile_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryFile" ADD CONSTRAINT "CalendarEntryFile_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryReminder" ADD CONSTRAINT "CalendarEntryReminder_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarEntryReminder" ADD CONSTRAINT "CalendarEntryReminder_schoolId_entryId_fkey" FOREIGN KEY ("schoolId", "entryId") REFERENCES "CalendarEntry"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarOccurrenceChange" ADD CONSTRAINT "CalendarOccurrenceChange_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarOccurrenceChange" ADD CONSTRAINT "CalendarOccurrenceChange_schoolId_entryId_fkey" FOREIGN KEY ("schoolId", "entryId") REFERENCES "CalendarEntry"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarOccurrenceChange" ADD CONSTRAINT "CalendarOccurrenceChange_schoolId_roomId_fkey" FOREIGN KEY ("schoolId", "roomId") REFERENCES "Room"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarLink" ADD CONSTRAINT "CalendarLink_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "CalendarLink" ADD CONSTRAINT "CalendarLink_schoolId_personId_fkey" FOREIGN KEY ("schoolId", "personId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePattern" ADD CONSTRAINT "TimetablePattern_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePatternDay" ADD CONSTRAINT "TimetablePatternDay_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePatternDay" ADD CONSTRAINT "TimetablePatternDay_schoolId_patternId_fkey" FOREIGN KEY ("schoolId", "patternId") REFERENCES "TimetablePattern"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSlot" ADD CONSTRAINT "TimetableSlot_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSlot" ADD CONSTRAINT "TimetableSlot_schoolId_patternDayId_fkey" FOREIGN KEY ("schoolId", "patternDayId") REFERENCES "TimetablePatternDay"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableClassSetup" ADD CONSTRAINT "TimetableClassSetup_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableClassSetup" ADD CONSTRAINT "TimetableClassSetup_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableClassSetup" ADD CONSTRAINT "TimetableClassSetup_schoolId_patternId_fkey" FOREIGN KEY ("schoolId", "patternId") REFERENCES "TimetablePattern"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableClassSetup" ADD CONSTRAINT "TimetableClassSetup_schoolId_homeRoomId_fkey" FOREIGN KEY ("schoolId", "homeRoomId") REFERENCES "Room"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSubjectPeriods" ADD CONSTRAINT "TimetableSubjectPeriods_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSubjectPeriods" ADD CONSTRAINT "TimetableSubjectPeriods_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSubjectPeriods" ADD CONSTRAINT "TimetableSubjectPeriods_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSubjectPeriods" ADD CONSTRAINT "TimetableSubjectPeriods_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableUnavailability" ADD CONSTRAINT "TimetableUnavailability_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableUnavailability" ADD CONSTRAINT "TimetableUnavailability_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSettings" ADD CONSTRAINT "TimetableSettings_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersion" ADD CONSTRAINT "TimetableVersion_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersion" ADD CONSTRAINT "TimetableVersion_schoolId_sectionId_fkey" FOREIGN KEY ("schoolId", "sectionId") REFERENCES "Section"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersion" ADD CONSTRAINT "TimetableVersion_schoolId_academicYearId_fkey" FOREIGN KEY ("schoolId", "academicYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersion" ADD CONSTRAINT "TimetableVersion_schoolId_copiedFromId_fkey" FOREIGN KEY ("schoolId", "copiedFromId") REFERENCES "TimetableVersion"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersion" ADD CONSTRAINT "TimetableVersion_reviewedById_fkey" FOREIGN KEY ("reviewedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersion" ADD CONSTRAINT "TimetableVersion_publishedById_fkey" FOREIGN KEY ("publishedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersion" ADD CONSTRAINT "TimetableVersion_schoolId_replacedById_fkey" FOREIGN KEY ("schoolId", "replacedById") REFERENCES "TimetableVersion"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersionClass" ADD CONSTRAINT "TimetableVersionClass_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersionClass" ADD CONSTRAINT "TimetableVersionClass_schoolId_versionId_fkey" FOREIGN KEY ("schoolId", "versionId") REFERENCES "TimetableVersion"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersionClass" ADD CONSTRAINT "TimetableVersionClass_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersionClass" ADD CONSTRAINT "TimetableVersionClass_schoolId_patternId_fkey" FOREIGN KEY ("schoolId", "patternId") REFERENCES "TimetablePattern"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersionPeriod" ADD CONSTRAINT "TimetableVersionPeriod_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersionPeriod" ADD CONSTRAINT "TimetableVersionPeriod_schoolId_versionId_fkey" FOREIGN KEY ("schoolId", "versionId") REFERENCES "TimetableVersion"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersionPeriod" ADD CONSTRAINT "TimetableVersionPeriod_schoolId_patternId_fkey" FOREIGN KEY ("schoolId", "patternId") REFERENCES "TimetablePattern"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableVersionPeriod" ADD CONSTRAINT "TimetableVersionPeriod_schoolId_slotId_fkey" FOREIGN KEY ("schoolId", "slotId") REFERENCES "TimetableSlot"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableEntry" ADD CONSTRAINT "TimetableEntry_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableEntry" ADD CONSTRAINT "TimetableEntry_schoolId_versionId_fkey" FOREIGN KEY ("schoolId", "versionId") REFERENCES "TimetableVersion"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableEntry" ADD CONSTRAINT "TimetableEntry_schoolId_slotId_fkey" FOREIGN KEY ("schoolId", "slotId") REFERENCES "TimetableSlot"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePart" ADD CONSTRAINT "TimetablePart_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePart" ADD CONSTRAINT "TimetablePart_schoolId_entryId_fkey" FOREIGN KEY ("schoolId", "entryId") REFERENCES "TimetableEntry"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePart" ADD CONSTRAINT "TimetablePart_schoolId_specialEntryId_fkey" FOREIGN KEY ("schoolId", "specialEntryId") REFERENCES "TimetableSpecialEntry"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePart" ADD CONSTRAINT "TimetablePart_schoolId_changeId_fkey" FOREIGN KEY ("schoolId", "changeId") REFERENCES "TimetableChange"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePart" ADD CONSTRAINT "TimetablePart_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePart" ADD CONSTRAINT "TimetablePart_schoolId_roomId_fkey" FOREIGN KEY ("schoolId", "roomId") REFERENCES "Room"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePartClass" ADD CONSTRAINT "TimetablePartClass_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePartClass" ADD CONSTRAINT "TimetablePartClass_schoolId_partId_fkey" FOREIGN KEY ("schoolId", "partId") REFERENCES "TimetablePart"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePartClass" ADD CONSTRAINT "TimetablePartClass_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePartTeacher" ADD CONSTRAINT "TimetablePartTeacher_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePartTeacher" ADD CONSTRAINT "TimetablePartTeacher_schoolId_partId_fkey" FOREIGN KEY ("schoolId", "partId") REFERENCES "TimetablePart"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetablePartTeacher" ADD CONSTRAINT "TimetablePartTeacher_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSpecialDay" ADD CONSTRAINT "TimetableSpecialDay_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSpecialDay" ADD CONSTRAINT "TimetableSpecialDay_publishedById_fkey" FOREIGN KEY ("publishedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSpecialDay" ADD CONSTRAINT "TimetableSpecialDay_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSpecialDayClass" ADD CONSTRAINT "TimetableSpecialDayClass_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSpecialDayClass" ADD CONSTRAINT "TimetableSpecialDayClass_schoolId_specialDayId_fkey" FOREIGN KEY ("schoolId", "specialDayId") REFERENCES "TimetableSpecialDay"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSpecialDayClass" ADD CONSTRAINT "TimetableSpecialDayClass_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSpecialEntry" ADD CONSTRAINT "TimetableSpecialEntry_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableSpecialEntry" ADD CONSTRAINT "TimetableSpecialEntry_schoolId_specialDayId_fkey" FOREIGN KEY ("schoolId", "specialDayId") REFERENCES "TimetableSpecialDay"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableExtraDayChoice" ADD CONSTRAINT "TimetableExtraDayChoice_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableExtraDayChoice" ADD CONSTRAINT "TimetableExtraDayChoice_schoolId_calendarDateId_fkey" FOREIGN KEY ("schoolId", "calendarDateId") REFERENCES "CalendarDate"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableExtraDayChoice" ADD CONSTRAINT "TimetableExtraDayChoice_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableExtraDayChoice" ADD CONSTRAINT "TimetableExtraDayChoice_schoolId_specialDayId_fkey" FOREIGN KEY ("schoolId", "specialDayId") REFERENCES "TimetableSpecialDay"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_schoolId_entryId_fkey" FOREIGN KEY ("schoolId", "entryId") REFERENCES "TimetableEntry"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_schoolId_specialEntryId_fkey" FOREIGN KEY ("schoolId", "specialEntryId") REFERENCES "TimetableSpecialEntry"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_schoolId_otherEntryId_fkey" FOREIGN KEY ("schoolId", "otherEntryId") REFERENCES "TimetableEntry"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_schoolId_otherSpecialEntryId_fkey" FOREIGN KEY ("schoolId", "otherSpecialEntryId") REFERENCES "TimetableSpecialEntry"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_schoolId_newSlotId_fkey" FOREIGN KEY ("schoolId", "newSlotId") REFERENCES "TimetableSlot"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_schoolId_newRoomId_fkey" FOREIGN KEY ("schoolId", "newRoomId") REFERENCES "Room"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableCoverNeed" ADD CONSTRAINT "TimetableCoverNeed_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableCoverNeed" ADD CONSTRAINT "TimetableCoverNeed_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableCoverNeed" ADD CONSTRAINT "TimetableCoverNeed_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableCoverArrangement" ADD CONSTRAINT "TimetableCoverArrangement_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableCoverArrangement" ADD CONSTRAINT "TimetableCoverArrangement_schoolId_partId_fkey" FOREIGN KEY ("schoolId", "partId") REFERENCES "TimetablePart"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableCoverArrangement" ADD CONSTRAINT "TimetableCoverArrangement_schoolId_awayStaffId_fkey" FOREIGN KEY ("schoolId", "awayStaffId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableCoverArrangement" ADD CONSTRAINT "TimetableCoverArrangement_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableCoverArrangement" ADD CONSTRAINT "TimetableCoverArrangement_schoolId_joinedPartId_fkey" FOREIGN KEY ("schoolId", "joinedPartId") REFERENCES "TimetablePart"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "TimetableCoverArrangement" ADD CONSTRAINT "TimetableCoverArrangement_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceRegister" ADD CONSTRAINT "AttendanceRegister_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceRegister" ADD CONSTRAINT "AttendanceRegister_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceMark" ADD CONSTRAINT "AttendanceMark_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceMark" ADD CONSTRAINT "AttendanceMark_schoolId_registerId_fkey" FOREIGN KEY ("schoolId", "registerId") REFERENCES "AttendanceRegister"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceMark" ADD CONSTRAINT "AttendanceMark_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceMarkChange" ADD CONSTRAINT "AttendanceMarkChange_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceMarkChange" ADD CONSTRAINT "AttendanceMarkChange_schoolId_markId_fkey" FOREIGN KEY ("schoolId", "markId") REFERENCES "AttendanceMark"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceMarkChange" ADD CONSTRAINT "AttendanceMarkChange_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceMarkChange" ADD CONSTRAINT "AttendanceMarkChange_schoolId_requestId_fkey" FOREIGN KEY ("schoolId", "requestId") REFERENCES "AttendanceCorrectionRequest"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceCorrectionRequest" ADD CONSTRAINT "AttendanceCorrectionRequest_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceCorrectionRequest" ADD CONSTRAINT "AttendanceCorrectionRequest_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceCorrectionRequest" ADD CONSTRAINT "AttendanceCorrectionRequest_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceCorrectionRequest" ADD CONSTRAINT "AttendanceCorrectionRequest_requestedById_fkey" FOREIGN KEY ("requestedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceCorrectionRequest" ADD CONSTRAINT "AttendanceCorrectionRequest_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendancePlannedExcuse" ADD CONSTRAINT "AttendancePlannedExcuse_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendancePlannedExcuse" ADD CONSTRAINT "AttendancePlannedExcuse_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendancePlannedExcuse" ADD CONSTRAINT "AttendancePlannedExcuse_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "RegisterReliefAssignment" ADD CONSTRAINT "RegisterReliefAssignment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "RegisterReliefAssignment" ADD CONSTRAINT "RegisterReliefAssignment_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "RegisterReliefAssignment" ADD CONSTRAINT "RegisterReliefAssignment_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AttendanceSettings" ADD CONSTRAINT "AttendanceSettings_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSettings" ADD CONSTRAINT "AcademicSettings_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectList" ADD CONSTRAINT "AcademicSubjectList_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectList" ADD CONSTRAINT "AcademicSubjectList_schoolId_academicYearId_fkey" FOREIGN KEY ("schoolId", "academicYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectList" ADD CONSTRAINT "AcademicSubjectList_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectList" ADD CONSTRAINT "AcademicSubjectList_schoolId_streamId_fkey" FOREIGN KEY ("schoolId", "streamId") REFERENCES "Stream"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoiceGroup" ADD CONSTRAINT "AcademicChoiceGroup_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoiceGroup" ADD CONSTRAINT "AcademicChoiceGroup_schoolId_listId_fkey" FOREIGN KEY ("schoolId", "listId") REFERENCES "AcademicSubjectList"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectListEntry" ADD CONSTRAINT "AcademicSubjectListEntry_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectListEntry" ADD CONSTRAINT "AcademicSubjectListEntry_schoolId_listId_fkey" FOREIGN KEY ("schoolId", "listId") REFERENCES "AcademicSubjectList"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectListEntry" ADD CONSTRAINT "AcademicSubjectListEntry_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectListEntry" ADD CONSTRAINT "AcademicSubjectListEntry_schoolId_choiceGroupId_listId_fkey" FOREIGN KEY ("schoolId", "choiceGroupId", "listId") REFERENCES "AcademicChoiceGroup"("schoolId", "id", "listId") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicBlockedPair" ADD CONSTRAINT "AcademicBlockedPair_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicBlockedPair" ADD CONSTRAINT "AcademicBlockedPair_schoolId_listId_fkey" FOREIGN KEY ("schoolId", "listId") REFERENCES "AcademicSubjectList"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicBlockedPair" ADD CONSTRAINT "AcademicBlockedPair_schoolId_subjectAId_fkey" FOREIGN KEY ("schoolId", "subjectAId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicBlockedPair" ADD CONSTRAINT "AcademicBlockedPair_schoolId_subjectBId_fkey" FOREIGN KEY ("schoolId", "subjectBId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_schoolId_academicYearId_fkey" FOREIGN KEY ("schoolId", "academicYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_recordedById_fkey" FOREIGN KEY ("recordedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_schoolId_submissionId_studentId_fkey" FOREIGN KEY ("schoolId", "submissionId", "studentId") REFERENCES "AcademicChoiceSubmission"("schoolId", "id", "studentId") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoicePeriod" ADD CONSTRAINT "AcademicChoicePeriod_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoicePeriod" ADD CONSTRAINT "AcademicChoicePeriod_schoolId_academicYearId_fkey" FOREIGN KEY ("schoolId", "academicYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoicePeriod" ADD CONSTRAINT "AcademicChoicePeriod_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoicePeriod" ADD CONSTRAINT "AcademicChoicePeriod_schoolId_streamId_fkey" FOREIGN KEY ("schoolId", "streamId") REFERENCES "Stream"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoicePeriod" ADD CONSTRAINT "AcademicChoicePeriod_closedById_fkey" FOREIGN KEY ("closedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoiceSubmission" ADD CONSTRAINT "AcademicChoiceSubmission_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoiceSubmission" ADD CONSTRAINT "AcademicChoiceSubmission_schoolId_periodId_fkey" FOREIGN KEY ("schoolId", "periodId") REFERENCES "AcademicChoicePeriod"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoiceSubmission" ADD CONSTRAINT "AcademicChoiceSubmission_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoiceSubmission" ADD CONSTRAINT "AcademicChoiceSubmission_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoiceSubmissionSubject" ADD CONSTRAINT "AcademicChoiceSubmissionSubject_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoiceSubmissionSubject" ADD CONSTRAINT "AcademicChoiceSubmissionSubject_schoolId_submissionId_fkey" FOREIGN KEY ("schoolId", "submissionId") REFERENCES "AcademicChoiceSubmission"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicChoiceSubmissionSubject" ADD CONSTRAINT "AcademicChoiceSubmissionSubject_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicGroupPlacement" ADD CONSTRAINT "AcademicGroupPlacement_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicGroupPlacement" ADD CONSTRAINT "AcademicGroupPlacement_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicGroupPlacement" ADD CONSTRAINT "AcademicGroupPlacement_placedById_fkey" FOREIGN KEY ("placedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabus" ADD CONSTRAINT "AcademicSyllabus_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabus" ADD CONSTRAINT "AcademicSyllabus_schoolId_academicYearId_fkey" FOREIGN KEY ("schoolId", "academicYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabus" ADD CONSTRAINT "AcademicSyllabus_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabus" ADD CONSTRAINT "AcademicSyllabus_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabus" ADD CONSTRAINT "AcademicSyllabus_schoolId_copiedFromId_fkey" FOREIGN KEY ("schoolId", "copiedFromId") REFERENCES "AcademicSyllabus"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabusUnit" ADD CONSTRAINT "AcademicSyllabusUnit_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabusUnit" ADD CONSTRAINT "AcademicSyllabusUnit_schoolId_syllabusId_fkey" FOREIGN KEY ("schoolId", "syllabusId") REFERENCES "AcademicSyllabus"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabusTopic" ADD CONSTRAINT "AcademicSyllabusTopic_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabusTopic" ADD CONSTRAINT "AcademicSyllabusTopic_schoolId_unitId_fkey" FOREIGN KEY ("schoolId", "unitId") REFERENCES "AcademicSyllabusUnit"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicSyllabusTopic" ADD CONSTRAINT "AcademicSyllabusTopic_schoolId_targetTermId_fkey" FOREIGN KEY ("schoolId", "targetTermId") REFERENCES "Term"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicCoverage" ADD CONSTRAINT "AcademicCoverage_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicCoverage" ADD CONSTRAINT "AcademicCoverage_schoolId_topicId_fkey" FOREIGN KEY ("schoolId", "topicId") REFERENCES "AcademicSyllabusTopic"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicCoverage" ADD CONSTRAINT "AcademicCoverage_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_schoolId_teacherId_fkey" FOREIGN KEY ("schoolId", "teacherId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_reviewedById_fkey" FOREIGN KEY ("reviewedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_schoolId_copiedFromId_fkey" FOREIGN KEY ("schoolId", "copiedFromId") REFERENCES "AcademicLessonPlan"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanTarget" ADD CONSTRAINT "AcademicLessonPlanTarget_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanTarget" ADD CONSTRAINT "AcademicLessonPlanTarget_schoolId_planId_fkey" FOREIGN KEY ("schoolId", "planId") REFERENCES "AcademicLessonPlan"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanTarget" ADD CONSTRAINT "AcademicLessonPlanTarget_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanTopic" ADD CONSTRAINT "AcademicLessonPlanTopic_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanTopic" ADD CONSTRAINT "AcademicLessonPlanTopic_schoolId_planId_fkey" FOREIGN KEY ("schoolId", "planId") REFERENCES "AcademicLessonPlan"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanTopic" ADD CONSTRAINT "AcademicLessonPlanTopic_schoolId_topicId_fkey" FOREIGN KEY ("schoolId", "topicId") REFERENCES "AcademicSyllabusTopic"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanFile" ADD CONSTRAINT "AcademicLessonPlanFile_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanFile" ADD CONSTRAINT "AcademicLessonPlanFile_schoolId_planId_fkey" FOREIGN KEY ("schoolId", "planId") REFERENCES "AcademicLessonPlan"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanFile" ADD CONSTRAINT "AcademicLessonPlanFile_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicLessonPlanFile" ADD CONSTRAINT "AcademicLessonPlanFile_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterial" ADD CONSTRAINT "AcademicMaterial_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterial" ADD CONSTRAINT "AcademicMaterial_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterial" ADD CONSTRAINT "AcademicMaterial_schoolId_topicId_fkey" FOREIGN KEY ("schoolId", "topicId") REFERENCES "AcademicSyllabusTopic"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterial" ADD CONSTRAINT "AcademicMaterial_schoolId_copiedFromId_fkey" FOREIGN KEY ("schoolId", "copiedFromId") REFERENCES "AcademicMaterial"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterial" ADD CONSTRAINT "AcademicMaterial_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterialTarget" ADD CONSTRAINT "AcademicMaterialTarget_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterialTarget" ADD CONSTRAINT "AcademicMaterialTarget_schoolId_materialId_fkey" FOREIGN KEY ("schoolId", "materialId") REFERENCES "AcademicMaterial"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterialTarget" ADD CONSTRAINT "AcademicMaterialTarget_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterialFile" ADD CONSTRAINT "AcademicMaterialFile_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterialFile" ADD CONSTRAINT "AcademicMaterialFile_schoolId_materialId_fkey" FOREIGN KEY ("schoolId", "materialId") REFERENCES "AcademicMaterial"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterialFile" ADD CONSTRAINT "AcademicMaterialFile_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMaterialFile" ADD CONSTRAINT "AcademicMaterialFile_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignment" ADD CONSTRAINT "AcademicAssignment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignment" ADD CONSTRAINT "AcademicAssignment_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignment" ADD CONSTRAINT "AcademicAssignment_withdrawnById_fkey" FOREIGN KEY ("withdrawnById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignment" ADD CONSTRAINT "AcademicAssignment_schoolId_setById_fkey" FOREIGN KEY ("schoolId", "setById") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignmentTarget" ADD CONSTRAINT "AcademicAssignmentTarget_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignmentTarget" ADD CONSTRAINT "AcademicAssignmentTarget_schoolId_assignmentId_fkey" FOREIGN KEY ("schoolId", "assignmentId") REFERENCES "AcademicAssignment"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignmentTarget" ADD CONSTRAINT "AcademicAssignmentTarget_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignmentFile" ADD CONSTRAINT "AcademicAssignmentFile_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignmentFile" ADD CONSTRAINT "AcademicAssignmentFile_schoolId_assignmentId_fkey" FOREIGN KEY ("schoolId", "assignmentId") REFERENCES "AcademicAssignment"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignmentFile" ADD CONSTRAINT "AcademicAssignmentFile_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicAssignmentFile" ADD CONSTRAINT "AcademicAssignmentFile_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicWorkGroup" ADD CONSTRAINT "AcademicWorkGroup_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicWorkGroup" ADD CONSTRAINT "AcademicWorkGroup_schoolId_assignmentId_fkey" FOREIGN KEY ("schoolId", "assignmentId") REFERENCES "AcademicAssignment"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicWorkGroupMember" ADD CONSTRAINT "AcademicWorkGroupMember_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicWorkGroupMember" ADD CONSTRAINT "AcademicWorkGroupMember_schoolId_workGroupId_assignmentId_fkey" FOREIGN KEY ("schoolId", "workGroupId", "assignmentId") REFERENCES "AcademicWorkGroup"("schoolId", "id", "assignmentId") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicWorkGroupMember" ADD CONSTRAINT "AcademicWorkGroupMember_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicStudentWork" ADD CONSTRAINT "AcademicStudentWork_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicStudentWork" ADD CONSTRAINT "AcademicStudentWork_schoolId_assignmentId_fkey" FOREIGN KEY ("schoolId", "assignmentId") REFERENCES "AcademicAssignment"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicStudentWork" ADD CONSTRAINT "AcademicStudentWork_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicStudentWork" ADD CONSTRAINT "AcademicStudentWork_schoolId_workGroupId_assignmentId_fkey" FOREIGN KEY ("schoolId", "workGroupId", "assignmentId") REFERENCES "AcademicWorkGroup"("schoolId", "id", "assignmentId") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicFeedbackFile" ADD CONSTRAINT "AcademicFeedbackFile_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicFeedbackFile" ADD CONSTRAINT "AcademicFeedbackFile_schoolId_workId_fkey" FOREIGN KEY ("schoolId", "workId") REFERENCES "AcademicStudentWork"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicFeedbackFile" ADD CONSTRAINT "AcademicFeedbackFile_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicHandIn" ADD CONSTRAINT "AcademicHandIn_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicHandIn" ADD CONSTRAINT "AcademicHandIn_schoolId_workId_fkey" FOREIGN KEY ("schoolId", "workId") REFERENCES "AcademicStudentWork"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicHandIn" ADD CONSTRAINT "AcademicHandIn_handedInById_fkey" FOREIGN KEY ("handedInById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicHandInFile" ADD CONSTRAINT "AcademicHandInFile_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicHandInFile" ADD CONSTRAINT "AcademicHandInFile_schoolId_handInId_fkey" FOREIGN KEY ("schoolId", "handInId") REFERENCES "AcademicHandIn"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicHandInFile" ADD CONSTRAINT "AcademicHandInFile_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMarkChange" ADD CONSTRAINT "AcademicMarkChange_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMarkChange" ADD CONSTRAINT "AcademicMarkChange_schoolId_workId_fkey" FOREIGN KEY ("schoolId", "workId") REFERENCES "AcademicStudentWork"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicMarkChange" ADD CONSTRAINT "AcademicMarkChange_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicComment" ADD CONSTRAINT "AcademicComment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicComment" ADD CONSTRAINT "AcademicComment_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicComment" ADD CONSTRAINT "AcademicComment_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicComment" ADD CONSTRAINT "AcademicComment_schoolId_writerId_fkey" FOREIGN KEY ("schoolId", "writerId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicComment" ADD CONSTRAINT "AcademicComment_withdrawnById_fkey" FOREIGN KEY ("withdrawnById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicCommentVersion" ADD CONSTRAINT "AcademicCommentVersion_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicCommentVersion" ADD CONSTRAINT "AcademicCommentVersion_schoolId_commentId_fkey" FOREIGN KEY ("schoolId", "commentId") REFERENCES "AcademicComment"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicCommentVersion" ADD CONSTRAINT "AcademicCommentVersion_schoolId_subjectId_fkey" FOREIGN KEY ("schoolId", "subjectId") REFERENCES "Subject"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "AcademicCommentVersion" ADD CONSTRAINT "AcademicCommentVersion_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivitySettings" ADD CONSTRAINT "ActivitySettings_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePointReason" ADD CONSTRAINT "HousePointReason_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePointReason" ADD CONSTRAINT "HousePointReason_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityPointsRow" ADD CONSTRAINT "ActivityPointsRow_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityPointsRow" ADD CONSTRAINT "ActivityPointsRow_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityAwardType" ADD CONSTRAINT "ActivityAwardType_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityAwardType" ADD CONSTRAINT "ActivityAwardType_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityPosition" ADD CONSTRAINT "ActivityPosition_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityPosition" ADD CONSTRAINT "ActivityPosition_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityCertificateTemplate" ADD CONSTRAINT "ActivityCertificateTemplate_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityCertificateTemplate" ADD CONSTRAINT "ActivityCertificateTemplate_schoolId_logoId_fkey" FOREIGN KEY ("schoolId", "logoId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "House" ADD CONSTRAINT "House_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "House" ADD CONSTRAINT "House_schoolId_logoId_fkey" FOREIGN KEY ("schoolId", "logoId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "House" ADD CONSTRAINT "House_retiredById_fkey" FOREIGN KEY ("retiredById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "InChargeAssignment" ADD CONSTRAINT "InChargeAssignment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "InChargeAssignment" ADD CONSTRAINT "InChargeAssignment_schoolId_houseId_fkey" FOREIGN KEY ("schoolId", "houseId") REFERENCES "House"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "InChargeAssignment" ADD CONSTRAINT "InChargeAssignment_schoolId_clubId_fkey" FOREIGN KEY ("schoolId", "clubId") REFERENCES "Club"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "InChargeAssignment" ADD CONSTRAINT "InChargeAssignment_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "InChargeAssignment" ADD CONSTRAINT "InChargeAssignment_schoolId_staffMemberId_fkey" FOREIGN KEY ("schoolId", "staffMemberId") REFERENCES "StaffMember"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "InChargeAssignment" ADD CONSTRAINT "InChargeAssignment_schoolId_academicYearId_fkey" FOREIGN KEY ("schoolId", "academicYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePlacement" ADD CONSTRAINT "HousePlacement_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePlacement" ADD CONSTRAINT "HousePlacement_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePlacement" ADD CONSTRAINT "HousePlacement_schoolId_houseId_fkey" FOREIGN KEY ("schoolId", "houseId") REFERENCES "House"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_schoolId_houseId_fkey" FOREIGN KEY ("schoolId", "houseId") REFERENCES "House"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_schoolId_reasonId_fkey" FOREIGN KEY ("schoolId", "reasonId") REFERENCES "HousePointReason"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_schoolId_itemId_fkey" FOREIGN KEY ("schoolId", "itemId") REFERENCES "SchoolEventItem"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_schoolId_reversesId_fkey" FOREIGN KEY ("schoolId", "reversesId") REFERENCES "HousePointEntry"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Club" ADD CONSTRAINT "Club_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Club" ADD CONSTRAINT "Club_closedById_fkey" FOREIGN KEY ("closedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubGrade" ADD CONSTRAINT "ClubGrade_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubGrade" ADD CONSTRAINT "ClubGrade_schoolId_clubId_fkey" FOREIGN KEY ("schoolId", "clubId") REFERENCES "Club"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubGrade" ADD CONSTRAINT "ClubGrade_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubRequest" ADD CONSTRAINT "ClubRequest_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubRequest" ADD CONSTRAINT "ClubRequest_schoolId_clubId_fkey" FOREIGN KEY ("schoolId", "clubId") REFERENCES "Club"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubRequest" ADD CONSTRAINT "ClubRequest_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubRequest" ADD CONSTRAINT "ClubRequest_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubMembership" ADD CONSTRAINT "ClubMembership_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubMembership" ADD CONSTRAINT "ClubMembership_schoolId_clubId_fkey" FOREIGN KEY ("schoolId", "clubId") REFERENCES "Club"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubMembership" ADD CONSTRAINT "ClubMembership_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubSession" ADD CONSTRAINT "ClubSession_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubSession" ADD CONSTRAINT "ClubSession_schoolId_clubId_fkey" FOREIGN KEY ("schoolId", "clubId") REFERENCES "Club"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubSessionAttendance" ADD CONSTRAINT "ClubSessionAttendance_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubSessionAttendance" ADD CONSTRAINT "ClubSessionAttendance_schoolId_sessionId_fkey" FOREIGN KEY ("schoolId", "sessionId") REFERENCES "ClubSession"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ClubSessionAttendance" ADD CONSTRAINT "ClubSessionAttendance_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityPositionHolder" ADD CONSTRAINT "ActivityPositionHolder_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityPositionHolder" ADD CONSTRAINT "ActivityPositionHolder_schoolId_positionId_fkey" FOREIGN KEY ("schoolId", "positionId") REFERENCES "ActivityPosition"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityPositionHolder" ADD CONSTRAINT "ActivityPositionHolder_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityPositionHolder" ADD CONSTRAINT "ActivityPositionHolder_schoolId_houseId_fkey" FOREIGN KEY ("schoolId", "houseId") REFERENCES "House"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "ActivityPositionHolder" ADD CONSTRAINT "ActivityPositionHolder_schoolId_clubId_fkey" FOREIGN KEY ("schoolId", "clubId") REFERENCES "Club"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_submittedById_fkey" FOREIGN KEY ("submittedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_approvedById_fkey" FOREIGN KEY ("approvedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_schoolId_calendarEntryId_fkey" FOREIGN KEY ("schoolId", "calendarEntryId") REFERENCES "CalendarEntry"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventAudience" ADD CONSTRAINT "SchoolEventAudience_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventAudience" ADD CONSTRAINT "SchoolEventAudience_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventAudience" ADD CONSTRAINT "SchoolEventAudience_schoolId_sectionId_fkey" FOREIGN KEY ("schoolId", "sectionId") REFERENCES "Section"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventAudience" ADD CONSTRAINT "SchoolEventAudience_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventAudience" ADD CONSTRAINT "SchoolEventAudience_schoolId_classId_fkey" FOREIGN KEY ("schoolId", "classId") REFERENCES "SchoolClass"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventAudience" ADD CONSTRAINT "SchoolEventAudience_schoolId_clubId_fkey" FOREIGN KEY ("schoolId", "clubId") REFERENCES "Club"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventAudience" ADD CONSTRAINT "SchoolEventAudience_schoolId_houseId_fkey" FOREIGN KEY ("schoolId", "houseId") REFERENCES "House"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventAudience" ADD CONSTRAINT "SchoolEventAudience_schoolId_personId_fkey" FOREIGN KEY ("schoolId", "personId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventEligibility" ADD CONSTRAINT "SchoolEventEligibility_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventEligibility" ADD CONSTRAINT "SchoolEventEligibility_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventEligibility" ADD CONSTRAINT "SchoolEventEligibility_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventEligibility" ADD CONSTRAINT "SchoolEventEligibility_schoolId_houseId_fkey" FOREIGN KEY ("schoolId", "houseId") REFERENCES "House"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventRegistration" ADD CONSTRAINT "SchoolEventRegistration_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventRegistration" ADD CONSTRAINT "SchoolEventRegistration_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventRegistration" ADD CONSTRAINT "SchoolEventRegistration_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventRegistration" ADD CONSTRAINT "SchoolEventRegistration_registeredById_fkey" FOREIGN KEY ("registeredById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventRegistration" ADD CONSTRAINT "SchoolEventRegistration_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventConsent" ADD CONSTRAINT "SchoolEventConsent_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventConsent" ADD CONSTRAINT "SchoolEventConsent_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventConsent" ADD CONSTRAINT "SchoolEventConsent_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItem" ADD CONSTRAINT "SchoolEventItem_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItem" ADD CONSTRAINT "SchoolEventItem_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemGrade" ADD CONSTRAINT "SchoolEventItemGrade_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemGrade" ADD CONSTRAINT "SchoolEventItemGrade_schoolId_itemId_fkey" FOREIGN KEY ("schoolId", "itemId") REFERENCES "SchoolEventItem"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemGrade" ADD CONSTRAINT "SchoolEventItemGrade_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemEntrant" ADD CONSTRAINT "SchoolEventItemEntrant_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemEntrant" ADD CONSTRAINT "SchoolEventItemEntrant_schoolId_itemId_fkey" FOREIGN KEY ("schoolId", "itemId") REFERENCES "SchoolEventItem"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemEntrant" ADD CONSTRAINT "SchoolEventItemEntrant_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemEntrant" ADD CONSTRAINT "SchoolEventItemEntrant_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemResult" ADD CONSTRAINT "SchoolEventItemResult_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemResult" ADD CONSTRAINT "SchoolEventItemResult_schoolId_itemId_fkey" FOREIGN KEY ("schoolId", "itemId") REFERENCES "SchoolEventItem"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemResult" ADD CONSTRAINT "SchoolEventItemResult_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventItemResult" ADD CONSTRAINT "SchoolEventItemResult_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventReport" ADD CONSTRAINT "SchoolEventReport_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventReport" ADD CONSTRAINT "SchoolEventReport_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "SchoolEventReport" ADD CONSTRAINT "SchoolEventReport_writtenById_fkey" FOREIGN KEY ("writtenById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievement" ADD CONSTRAINT "StudentAchievement_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievement" ADD CONSTRAINT "StudentAchievement_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievement" ADD CONSTRAINT "StudentAchievement_schoolId_awardTypeId_fkey" FOREIGN KEY ("schoolId", "awardTypeId") REFERENCES "ActivityAwardType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievement" ADD CONSTRAINT "StudentAchievement_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievementVersion" ADD CONSTRAINT "StudentAchievementVersion_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievementVersion" ADD CONSTRAINT "StudentAchievementVersion_schoolId_achievementId_fkey" FOREIGN KEY ("schoolId", "achievementId") REFERENCES "StudentAchievement"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievementVersion" ADD CONSTRAINT "StudentAchievementVersion_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievementVersion" ADD CONSTRAINT "StudentAchievementVersion_schoolId_awardTypeId_fkey" FOREIGN KEY ("schoolId", "awardTypeId") REFERENCES "ActivityAwardType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievementVersion" ADD CONSTRAINT "StudentAchievementVersion_schoolId_eventId_fkey" FOREIGN KEY ("schoolId", "eventId") REFERENCES "SchoolEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "StudentAchievementVersion" ADD CONSTRAINT "StudentAchievementVersion_changedById_fkey" FOREIGN KEY ("changedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibrarySettings" ADD CONSTRAINT "LibrarySettings_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCategory" ADD CONSTRAINT "LibraryCategory_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryShelf" ADD CONSTRAINT "LibraryShelf_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryTitle" ADD CONSTRAINT "LibraryTitle_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryTitle" ADD CONSTRAINT "LibraryTitle_schoolId_categoryId_fkey" FOREIGN KEY ("schoolId", "categoryId") REFERENCES "LibraryCategory"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryTitle" ADD CONSTRAINT "LibraryTitle_schoolId_coverId_fkey" FOREIGN KEY ("schoolId", "coverId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryTitle" ADD CONSTRAINT "LibraryTitle_reviewedById_fkey" FOREIGN KEY ("reviewedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryBarcodeCounter" ADD CONSTRAINT "LibraryBarcodeCounter_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryBarcode" ADD CONSTRAINT "LibraryBarcode_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryBarcode" ADD CONSTRAINT "LibraryBarcode_issuedById_fkey" FOREIGN KEY ("issuedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCopy" ADD CONSTRAINT "LibraryCopy_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCopy" ADD CONSTRAINT "LibraryCopy_schoolId_titleId_fkey" FOREIGN KEY ("schoolId", "titleId") REFERENCES "LibraryTitle"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCopy" ADD CONSTRAINT "LibraryCopy_schoolId_barcodeId_fkey" FOREIGN KEY ("schoolId", "barcodeId") REFERENCES "LibraryBarcode"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCopy" ADD CONSTRAINT "LibraryCopy_schoolId_shelfId_fkey" FOREIGN KEY ("schoolId", "shelfId") REFERENCES "LibraryShelf"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryImport" ADD CONSTRAINT "LibraryImport_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryImport" ADD CONSTRAINT "LibraryImport_schoolId_fileId_fkey" FOREIGN KEY ("schoolId", "fileId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryImport" ADD CONSTRAINT "LibraryImport_confirmedById_fkey" FOREIGN KEY ("confirmedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryImportRow" ADD CONSTRAINT "LibraryImportRow_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryImportRow" ADD CONSTRAINT "LibraryImportRow_schoolId_importId_fkey" FOREIGN KEY ("schoolId", "importId") REFERENCES "LibraryImport"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryImportRow" ADD CONSTRAINT "LibraryImportRow_schoolId_titleId_fkey" FOREIGN KEY ("schoolId", "titleId") REFERENCES "LibraryTitle"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryImportRow" ADD CONSTRAINT "LibraryImportRow_schoolId_copyId_fkey" FOREIGN KEY ("schoolId", "copyId") REFERENCES "LibraryCopy"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_schoolId_copyId_fkey" FOREIGN KEY ("schoolId", "copyId") REFERENCES "LibraryCopy"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_schoolId_borrowerId_fkey" FOREIGN KEY ("schoolId", "borrowerId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_issuedById_fkey" FOREIGN KEY ("issuedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_returnedById_fkey" FOREIGN KEY ("returnedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_undoneById_fkey" FOREIGN KEY ("undoneById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_schoolId_reservationId_fkey" FOREIGN KEY ("schoolId", "reservationId") REFERENCES "LibraryReservation"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_schoolId_displacedReservationId_fkey" FOREIGN KEY ("schoolId", "displacedReservationId") REFERENCES "LibraryReservation"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryRenewal" ADD CONSTRAINT "LibraryRenewal_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryRenewal" ADD CONSTRAINT "LibraryRenewal_schoolId_loanId_fkey" FOREIGN KEY ("schoolId", "loanId") REFERENCES "LibraryLoan"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryRenewal" ADD CONSTRAINT "LibraryRenewal_renewedById_fkey" FOREIGN KEY ("renewedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryExtraLoan" ADD CONSTRAINT "LibraryExtraLoan_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryExtraLoan" ADD CONSTRAINT "LibraryExtraLoan_schoolId_loanId_fkey" FOREIGN KEY ("schoolId", "loanId") REFERENCES "LibraryLoan"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryExtraLoan" ADD CONSTRAINT "LibraryExtraLoan_approvedById_fkey" FOREIGN KEY ("approvedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryTemporaryLimit" ADD CONSTRAINT "LibraryTemporaryLimit_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryTemporaryLimit" ADD CONSTRAINT "LibraryTemporaryLimit_schoolId_borrowerId_fkey" FOREIGN KEY ("schoolId", "borrowerId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryTemporaryLimit" ADD CONSTRAINT "LibraryTemporaryLimit_approvedById_fkey" FOREIGN KEY ("approvedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryTemporaryLimit" ADD CONSTRAINT "LibraryTemporaryLimit_endedEarlyById_fkey" FOREIGN KEY ("endedEarlyById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryReservation" ADD CONSTRAINT "LibraryReservation_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryReservation" ADD CONSTRAINT "LibraryReservation_schoolId_titleId_fkey" FOREIGN KEY ("schoolId", "titleId") REFERENCES "LibraryTitle"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryReservation" ADD CONSTRAINT "LibraryReservation_schoolId_borrowerId_fkey" FOREIGN KEY ("schoolId", "borrowerId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryReservation" ADD CONSTRAINT "LibraryReservation_placedById_fkey" FOREIGN KEY ("placedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryReservation" ADD CONSTRAINT "LibraryReservation_schoolId_heldCopyId_fkey" FOREIGN KEY ("schoolId", "heldCopyId") REFERENCES "LibraryCopy"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCopyEvent" ADD CONSTRAINT "LibraryCopyEvent_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCopyEvent" ADD CONSTRAINT "LibraryCopyEvent_schoolId_copyId_fkey" FOREIGN KEY ("schoolId", "copyId") REFERENCES "LibraryCopy"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCopyEvent" ADD CONSTRAINT "LibraryCopyEvent_schoolId_loanId_fkey" FOREIGN KEY ("schoolId", "loanId") REFERENCES "LibraryLoan"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCopyEvent" ADD CONSTRAINT "LibraryCopyEvent_schoolId_replacementCopyId_fkey" FOREIGN KEY ("schoolId", "replacementCopyId") REFERENCES "LibraryCopy"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryCopyEvent" ADD CONSTRAINT "LibraryCopyEvent_replacementRecordedById_fkey" FOREIGN KEY ("replacementRecordedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryBlock" ADD CONSTRAINT "LibraryBlock_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryBlock" ADD CONSTRAINT "LibraryBlock_schoolId_borrowerId_fkey" FOREIGN KEY ("schoolId", "borrowerId") REFERENCES "Person"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryBlock" ADD CONSTRAINT "LibraryBlock_schoolId_copyEventId_fkey" FOREIGN KEY ("schoolId", "copyEventId") REFERENCES "LibraryCopyEvent"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryBlock" ADD CONSTRAINT "LibraryBlock_removedById_fkey" FOREIGN KEY ("removedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryFine" ADD CONSTRAINT "LibraryFine_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryFine" ADD CONSTRAINT "LibraryFine_schoolId_loanId_fkey" FOREIGN KEY ("schoolId", "loanId") REFERENCES "LibraryLoan"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryFine" ADD CONSTRAINT "LibraryFine_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryFinePeriod" ADD CONSTRAINT "LibraryFinePeriod_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryFinePayment" ADD CONSTRAINT "LibraryFinePayment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryFinePayment" ADD CONSTRAINT "LibraryFinePayment_schoolId_fineId_fkey" FOREIGN KEY ("schoolId", "fineId") REFERENCES "LibraryFine"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryFinePayment" ADD CONSTRAINT "LibraryFinePayment_recordedById_fkey" FOREIGN KEY ("recordedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryStocktake" ADD CONSTRAINT "LibraryStocktake_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryStocktake" ADD CONSTRAINT "LibraryStocktake_finishedById_fkey" FOREIGN KEY ("finishedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryStocktakeShelf" ADD CONSTRAINT "LibraryStocktakeShelf_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryStocktakeShelf" ADD CONSTRAINT "LibraryStocktakeShelf_schoolId_stocktakeId_fkey" FOREIGN KEY ("schoolId", "stocktakeId") REFERENCES "LibraryStocktake"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryStocktakeShelf" ADD CONSTRAINT "LibraryStocktakeShelf_schoolId_shelfId_fkey" FOREIGN KEY ("schoolId", "shelfId") REFERENCES "LibraryShelf"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryStocktakeScan" ADD CONSTRAINT "LibraryStocktakeScan_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryStocktakeScan" ADD CONSTRAINT "LibraryStocktakeScan_schoolId_stocktakeId_fkey" FOREIGN KEY ("schoolId", "stocktakeId") REFERENCES "LibraryStocktake"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "LibraryStocktakeScan" ADD CONSTRAINT "LibraryStocktakeScan_schoolId_shelfId_fkey" FOREIGN KEY ("schoolId", "shelfId") REFERENCES "LibraryShelf"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceFund" ADD CONSTRAINT "FinanceFund_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceChargeType" ADD CONSTRAINT "FinanceChargeType_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceChargeType" ADD CONSTRAINT "FinanceChargeType_schoolId_fundId_fkey" FOREIGN KEY ("schoolId", "fundId") REFERENCES "FinanceFund"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceFeeAmount" ADD CONSTRAINT "FinanceFeeAmount_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceFeeAmount" ADD CONSTRAINT "FinanceFeeAmount_schoolId_chargeTypeId_fkey" FOREIGN KEY ("schoolId", "chargeTypeId") REFERENCES "FinanceChargeType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceFeeAmount" ADD CONSTRAINT "FinanceFeeAmount_schoolId_yearId_fkey" FOREIGN KEY ("schoolId", "yearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceFeeAmount" ADD CONSTRAINT "FinanceFeeAmount_schoolId_termId_fkey" FOREIGN KEY ("schoolId", "termId") REFERENCES "Term"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceFeeAmount" ADD CONSTRAINT "FinanceFeeAmount_schoolId_gradeId_fkey" FOREIGN KEY ("schoolId", "gradeId") REFERENCES "Grade"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceFeeAmount" ADD CONSTRAINT "FinanceFeeAmount_schoolId_streamId_fkey" FOREIGN KEY ("schoolId", "streamId") REFERENCES "Stream"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcessionType" ADD CONSTRAINT "FinanceConcessionType_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceIncomeCategory" ADD CONSTRAINT "FinanceIncomeCategory_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceExpenseCategory" ADD CONSTRAINT "FinanceExpenseCategory_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceSettings" ADD CONSTRAINT "FinanceSettings_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceSettings" ADD CONSTRAINT "FinanceSettings_schoolId_libraryFineFundId_fkey" FOREIGN KEY ("schoolId", "libraryFineFundId") REFERENCES "FinanceFund"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCounter" ADD CONSTRAINT "FinanceCounter_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_schoolId_chargeTypeId_fkey" FOREIGN KEY ("schoolId", "chargeTypeId") REFERENCES "FinanceChargeType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_schoolId_fundId_fkey" FOREIGN KEY ("schoolId", "fundId") REFERENCES "FinanceFund"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_schoolId_yearId_fkey" FOREIGN KEY ("schoolId", "yearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_schoolId_termId_fkey" FOREIGN KEY ("schoolId", "termId") REFERENCES "Term"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_schoolId_libraryFineId_fkey" FOREIGN KEY ("schoolId", "libraryFineId") REFERENCES "LibraryFine"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_issuedById_fkey" FOREIGN KEY ("issuedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_schoolId_typeId_fkey" FOREIGN KEY ("schoolId", "typeId") REFERENCES "FinanceConcessionType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_schoolId_startsInTermId_fkey" FOREIGN KEY ("schoolId", "startsInTermId") REFERENCES "Term"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_schoolId_startsInYearId_fkey" FOREIGN KEY ("schoolId", "startsInYearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_proposedById_fkey" FOREIGN KEY ("proposedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_endedById_fkey" FOREIGN KEY ("endedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcessionChargeType" ADD CONSTRAINT "FinanceConcessionChargeType_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcessionChargeType" ADD CONSTRAINT "FinanceConcessionChargeType_schoolId_concessionId_fkey" FOREIGN KEY ("schoolId", "concessionId") REFERENCES "FinanceConcession"("schoolId", "id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceConcessionChargeType" ADD CONSTRAINT "FinanceConcessionChargeType_schoolId_chargeTypeId_fkey" FOREIGN KEY ("schoolId", "chargeTypeId") REFERENCES "FinanceChargeType"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceReceipt" ADD CONSTRAINT "FinanceReceipt_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinancePayment" ADD CONSTRAINT "FinancePayment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinancePayment" ADD CONSTRAINT "FinancePayment_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinancePayment" ADD CONSTRAINT "FinancePayment_schoolId_receiptId_fkey" FOREIGN KEY ("schoolId", "receiptId") REFERENCES "FinanceReceipt"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinancePayment" ADD CONSTRAINT "FinancePayment_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinancePayment" ADD CONSTRAINT "FinancePayment_recordedById_fkey" FOREIGN KEY ("recordedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinancePaymentAllocation" ADD CONSTRAINT "FinancePaymentAllocation_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinancePaymentAllocation" ADD CONSTRAINT "FinancePaymentAllocation_schoolId_paymentId_fkey" FOREIGN KEY ("schoolId", "paymentId") REFERENCES "FinancePayment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinancePaymentAllocation" ADD CONSTRAINT "FinancePaymentAllocation_schoolId_chargeId_fkey" FOREIGN KEY ("schoolId", "chargeId") REFERENCES "FinanceCharge"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinancePaymentAllocation" ADD CONSTRAINT "FinancePaymentAllocation_schoolId_libraryFinePaymentId_fkey" FOREIGN KEY ("schoolId", "libraryFinePaymentId") REFERENCES "LibraryFinePayment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceOtherIncome" ADD CONSTRAINT "FinanceOtherIncome_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceOtherIncome" ADD CONSTRAINT "FinanceOtherIncome_schoolId_fundId_fkey" FOREIGN KEY ("schoolId", "fundId") REFERENCES "FinanceFund"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceOtherIncome" ADD CONSTRAINT "FinanceOtherIncome_schoolId_categoryId_fkey" FOREIGN KEY ("schoolId", "categoryId") REFERENCES "FinanceIncomeCategory"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceOtherIncome" ADD CONSTRAINT "FinanceOtherIncome_schoolId_receiptId_fkey" FOREIGN KEY ("schoolId", "receiptId") REFERENCES "FinanceReceipt"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceOtherIncome" ADD CONSTRAINT "FinanceOtherIncome_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceOtherIncome" ADD CONSTRAINT "FinanceOtherIncome_recordedById_fkey" FOREIGN KEY ("recordedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceRefund" ADD CONSTRAINT "FinanceRefund_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceRefund" ADD CONSTRAINT "FinanceRefund_schoolId_studentId_fkey" FOREIGN KEY ("schoolId", "studentId") REFERENCES "Student"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceRefund" ADD CONSTRAINT "FinanceRefund_schoolId_paymentId_fkey" FOREIGN KEY ("schoolId", "paymentId") REFERENCES "FinancePayment"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceRefund" ADD CONSTRAINT "FinanceRefund_proposedById_fkey" FOREIGN KEY ("proposedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceRefund" ADD CONSTRAINT "FinanceRefund_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_schoolId_fundId_fkey" FOREIGN KEY ("schoolId", "fundId") REFERENCES "FinanceFund"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_schoolId_categoryId_fkey" FOREIGN KEY ("schoolId", "categoryId") REFERENCES "FinanceExpenseCategory"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_schoolId_billId_fkey" FOREIGN KEY ("schoolId", "billId") REFERENCES "StoredFile"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_recordedById_fkey" FOREIGN KEY ("recordedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_decidedById_fkey" FOREIGN KEY ("decidedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_cancelledById_fkey" FOREIGN KEY ("cancelledById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceBudget" ADD CONSTRAINT "FinanceBudget_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceBudget" ADD CONSTRAINT "FinanceBudget_schoolId_fundId_fkey" FOREIGN KEY ("schoolId", "fundId") REFERENCES "FinanceFund"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceBudget" ADD CONSTRAINT "FinanceBudget_schoolId_yearId_fkey" FOREIGN KEY ("schoolId", "yearId") REFERENCES "AcademicYear"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceBudget" ADD CONSTRAINT "FinanceBudget_schoolId_categoryId_fkey" FOREIGN KEY ("schoolId", "categoryId") REFERENCES "FinanceExpenseCategory"("schoolId", "id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceMonthClosing" ADD CONSTRAINT "FinanceMonthClosing_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceMonthClosing" ADD CONSTRAINT "FinanceMonthClosing_closedById_fkey" FOREIGN KEY ("closedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "FinanceMonthClosing" ADD CONSTRAINT "FinanceMonthClosing_reopenedById_fkey" FOREIGN KEY ("reopenedById") REFERENCES "Account"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Department" ADD CONSTRAINT "Department_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "DepartmentHeadAssignment" ADD CONSTRAINT "DepartmentHeadAssignment_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Notification" ADD CONSTRAINT "Notification_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Announcement" ADD CONSTRAINT "Announcement_schoolId_fkey" FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE NO ACTION;


-- ===== Integrity rules: administration =====
-- School codes: 3 to 8 English letters, kept in capitals, never changed (ADM-03).
ALTER TABLE "SchoolCode" ADD CONSTRAINT "SchoolCode_format" CHECK ("code" ~ '^[A-Z]{3,8}$');
ALTER TABLE "School" ADD CONSTRAINT "School_suspension" CHECK (("status" = 'SUSPENDED') = ("suspensionReason" IS NOT NULL));
ALTER TABLE "School" ADD CONSTRAINT "School_local_name" CHECK ("localName" IS NULL OR "localNameLanguage" IS NOT NULL);
ALTER TABLE "School" ADD CONSTRAINT "School_storage_limit" CHECK ("storageLimitGb" > 0);

-- A column that never changes once written.
CREATE FUNCTION paideon_immutable_column() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF to_jsonb(NEW) -> TG_ARGV[0] IS DISTINCT FROM to_jsonb(OLD) -> TG_ARGV[0] THEN
    RAISE EXCEPTION '%.% cannot be changed', TG_TABLE_NAME, TG_ARGV[0] USING ERRCODE = 'check_violation';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "School_code_fixed" BEFORE UPDATE ON "School" FOR EACH ROW EXECUTE FUNCTION paideon_immutable_column('code');

-- Used codes are never removed or renamed.
CREATE FUNCTION paideon_no_change() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION '% rows cannot be changed or deleted', TG_TABLE_NAME USING ERRCODE = 'check_violation';
END $$;
CREATE TRIGGER "SchoolCode_kept" BEFORE UPDATE OR DELETE ON "SchoolCode" FOR EACH ROW EXECUTE FUNCTION paideon_no_change();
CREATE TRIGGER "PlatformActivityEntry_kept" BEFORE UPDATE OR DELETE ON "PlatformActivityEntry" FOR EACH ROW EXECUTE FUNCTION paideon_no_change();

-- The school's logo must be a file of that school.
CREATE FUNCTION paideon_school_logo() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."logoFileId" IS NOT NULL AND NOT EXISTS
     (SELECT 1 FROM "StoredFile" f WHERE f."id" = NEW."logoFileId" AND f."schoolId" = NEW."id") THEN
    RAISE EXCEPTION 'The logo must be a file of this school' USING ERRCODE = 'foreign_key_violation';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "School_logo" BEFORE INSERT OR UPDATE OF "logoFileId" ON "School" FOR EACH ROW EXECUTE FUNCTION paideon_school_logo();

ALTER TABLE "SchoolExport" ADD CONSTRAINT "SchoolExport_ready" CHECK ("status" <> 'READY' OR "readyAt" IS NOT NULL);
CREATE UNIQUE INDEX "SchoolDeletion_one_waiting" ON "SchoolDeletion"("schoolId") WHERE "status" = 'WAITING';
ALTER TABLE "SchoolDeletion" ADD CONSTRAINT "SchoolDeletion_done" CHECK (("status" = 'DONE') = ("deletedById" IS NOT NULL AND "deletedAt" IS NOT NULL));
-- Not sooner than 30 days after it was scheduled (ADM-33).
ALTER TABLE "SchoolDeletion" ADD CONSTRAINT "SchoolDeletion_wait" CHECK ("deletedAt" IS NULL OR "deletedAt" >= "scheduledAt" + interval '30 days');

ALTER TABLE "NationalHoliday" ADD CONSTRAINT "NationalHoliday_in_year" CHECK (EXTRACT(YEAR FROM "date") = "year");
ALTER TABLE "NationalHoliday" ADD CONSTRAINT "NationalHoliday_published" CHECK (("publishedDate" IS NULL) = ("publishedName" IS NULL));
ALTER TABLE "PlatformNotice" ADD CONSTRAINT "PlatformNotice_period" CHECK ("endsAt" > "startsAt");

-- ───── Accounts ─────
ALTER TABLE "Account" ADD CONSTRAINT "Account_kind" CHECK (
  ("kind" = 'SCHOOL' AND "schoolId" IS NOT NULL AND "personId" IS NOT NULL AND "name" IS NULL AND "deactivatedAt" IS NULL)
  OR ("kind" = 'PLATFORM' AND "schoolId" IS NULL AND "personId" IS NULL AND "name" IS NOT NULL AND "signInEmail" IS NOT NULL));
ALTER TABLE "Account" ADD CONSTRAINT "Account_suspension" CHECK (("adminSuspendedAt" IS NULL) = ("adminSuspensionReason" IS NULL));
ALTER TABLE "Account" ADD CONSTRAINT "Account_attempts" CHECK ("failedAttempts" >= 0);
CREATE UNIQUE INDEX "Account_school_email" ON "Account"("schoolId", lower("signInEmail")) WHERE "schoolId" IS NOT NULL;
CREATE UNIQUE INDEX "Account_platform_email" ON "Account"(lower("signInEmail")) WHERE "schoolId" IS NULL;
-- One live link of each purpose (a new one cancels earlier ones).
CREATE UNIQUE INDEX "EmailLink_one_live" ON "EmailLink"("accountId", "purpose") WHERE "usedAt" IS NULL AND "cancelledAt" IS NULL;

-- ───── Structure ─────
ALTER TABLE "AcademicYear" ADD CONSTRAINT "AcademicYear_dates" CHECK ("endDate" >= "startDate");
ALTER TABLE "AcademicYear" ADD CONSTRAINT "AcademicYear_no_overlap" EXCLUDE USING gist
  ("schoolId" WITH =, daterange("startDate", "endDate", '[]') WITH &&) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "Term" ADD CONSTRAINT "Term_dates" CHECK ("endDate" >= "startDate");
ALTER TABLE "Term" ADD CONSTRAINT "Term_no_overlap" EXCLUDE USING gist
  ("academicYearId" WITH =, daterange("startDate", "endDate", '[]') WITH &&) DEFERRABLE INITIALLY IMMEDIATE;

-- Terms stay inside their year (ADM-12), whichever side changes.
CREATE FUNCTION paideon_term_in_year() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM "Term" t JOIN "AcademicYear" y ON y."id" = t."academicYearId"
             WHERE y."schoolId" = NEW."schoolId" AND (t."startDate" < y."startDate" OR t."endDate" > y."endDate")) THEN
    RAISE EXCEPTION 'A term is outside its year' USING ERRCODE = 'check_violation', CONSTRAINT = 'Term_in_year';
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "Term_in_year" AFTER INSERT OR UPDATE ON "Term" DEFERRABLE INITIALLY IMMEDIATE FOR EACH ROW EXECUTE FUNCTION paideon_term_in_year();
CREATE CONSTRAINT TRIGGER "AcademicYear_holds_terms" AFTER UPDATE ON "AcademicYear" DEFERRABLE INITIALLY IMMEDIATE FOR EACH ROW EXECUTE FUNCTION paideon_term_in_year();

ALTER TABLE "Room" ADD CONSTRAINT "Room_capacity" CHECK ("capacity" IS NULL OR "capacity" > 0);

-- A class belongs to at most one section (ADM-13): the section that covers its
-- grade or its stream.
CREATE FUNCTION paideon_one_section() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM "SchoolClass" c
    JOIN "Section" s ON s."schoolId" = c."schoolId" AND NOT s."archived"
    WHERE c."schoolId" = NEW."schoolId" AND NOT c."archived" AND (
      EXISTS (SELECT 1 FROM "SectionGrade" g WHERE g."sectionId" = s."id" AND g."gradeId" = c."gradeId")
      OR EXISTS (SELECT 1 FROM "SectionStream" t WHERE t."sectionId" = s."id" AND t."streamId" = c."streamId"))
    GROUP BY c."id" HAVING count(*) > 1) THEN
    RAISE EXCEPTION 'A class would belong to two sections' USING ERRCODE = 'check_violation', CONSTRAINT = 'SchoolClass_one_section';
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "SchoolClass_one_section" AFTER INSERT OR UPDATE ON "SchoolClass" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_one_section();
CREATE CONSTRAINT TRIGGER "SectionGrade_one_section" AFTER INSERT OR UPDATE ON "SectionGrade" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_one_section();
CREATE CONSTRAINT TRIGGER "SectionStream_one_section" AFTER INSERT OR UPDATE ON "SectionStream" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_one_section();
CREATE CONSTRAINT TRIGGER "Section_one_section" AFTER UPDATE ON "Section" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_one_section();

-- ───── Access ─────
ALTER TABLE "Preset" ADD CONSTRAINT "Preset_provided_key" CHECK ("providedByPaideon" = ("key" IS NOT NULL));
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_scope_target" CHECK (
  num_nonnulls("classId", "gradeId", "streamId", "sectionId", "subjectId", "houseId", "clubId", "eventId", "departmentId")
    = CASE WHEN "scopeKind" IN ('OWN_RECORD', 'SCHOOL') THEN 0 ELSE 1 END
  AND ("scopeKind" <> 'CLASS' OR "classId" IS NOT NULL)
  AND ("scopeKind" <> 'GRADE' OR "gradeId" IS NOT NULL)
  AND ("scopeKind" <> 'STREAM' OR "streamId" IS NOT NULL)
  AND ("scopeKind" <> 'SECTION' OR "sectionId" IS NOT NULL)
  AND ("scopeKind" <> 'SUBJECT' OR "subjectId" IS NOT NULL)
  AND ("scopeKind" <> 'HOUSE' OR "houseId" IS NOT NULL)
  AND ("scopeKind" <> 'CLUB' OR "clubId" IS NOT NULL)
  AND ("scopeKind" <> 'EVENT' OR "eventId" IS NOT NULL)
  AND ("scopeKind" <> 'DEPARTMENT' OR "departmentId" IS NOT NULL));
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_scope_subject" CHECK ("scopeSubjectId" IS NULL OR "scopeKind" = 'CLASS');
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_source" CHECK (
  num_nonnulls("classTeacherAssignmentId", "subjectAssignmentId", "sectionHeadAssignmentId", "coordinatorAssignmentId",
               "departmentHeadAssignmentId", "inChargeAssignmentId", "registerReliefAssignmentId")
    = CASE WHEN "source" = 'ASSIGNMENT' THEN 1 ELSE 0 END
  AND ("source" = 'SINGLE') = ("presetId" IS NULL));
ALTER TABLE "Grant" ADD CONSTRAINT "Grant_removed" CHECK (("removedAt" IS NULL) OR "removedById" IS NOT NULL OR "source" = 'ASSIGNMENT');

-- ───── Files ─────
ALTER TABLE "StoredFile" ADD CONSTRAINT "StoredFile_size" CHECK ("sizeBytes" >= 0);

-- ───── Activity log ─────
CREATE FUNCTION paideon_activity_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    -- Old sign-in entries (ADM-31), or the whole school being deleted (ADM-33):
    -- the school row is already gone when its entries cascade.
    IF (OLD."action" IN ('auth.sign_in', 'auth.sign_in_failed') AND OLD."time" < now() - interval '1 year')
       OR NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN
      RETURN OLD;
    END IF;
  END IF;
  RAISE EXCEPTION 'The activity log cannot be changed' USING ERRCODE = 'check_violation';
END $$;
CREATE TRIGGER "ActivityEntry_kept" BEFORE UPDATE OR DELETE ON "ActivityEntry" FOR EACH ROW EXECUTE FUNCTION paideon_activity_kept();


-- ===== Integrity rules: students =====
-- Orders of work the application must follow inside one transaction, because the
-- triggers below read the present state of a row:
--   * proposed change: mark the request APPROVED first, then apply it;
--   * cancelling a return of a WAITING record: set the state to LEFT first, then
--     restore the details;
--   * discard: delete the Student, then the Person;
--   * undoing a leaving: mark the leaving undone while the record is still Left,
--     then set the state back; if that leaving ended a return, reopen the return.

-- "Today" in the school's local time (API conventions).
CREATE FUNCTION paideon_students_today() RETURNS date LANGUAGE sql STABLE AS
  $$ SELECT (now() AT TIME ZONE 'Asia/Colombo')::date $$;

-- ───── Paideon ID (STU-09, STU-10) ─────
CREATE FUNCTION paideon_students_type_code(p_type "PersonType") RETURNS text LANGUAGE sql IMMUTABLE AS
  $$ SELECT CASE p_type WHEN 'STUDENT' THEN 'STU' WHEN 'TEACHER' THEN 'TCH' ELSE 'STF' END $$;

-- Takes the next number and returns the ID. Call it in the transaction that
-- inserts the Person.
CREATE FUNCTION paideon_students_next_paideon_id(p_school uuid, p_type "PersonType") RETURNS text LANGUAGE plpgsql AS $$
DECLARE n integer; school_code text;
BEGIN
  INSERT INTO "PaideonIdCounter" ("id", "schoolId", "personType", "lastNumber")
  VALUES (gen_random_uuid(), p_school, p_type, 1)
  ON CONFLICT ("schoolId", "personType")
  DO UPDATE SET "lastNumber" = "PaideonIdCounter"."lastNumber" + 1, "updatedAt" = now()
  RETURNING "lastNumber" INTO n;
  SELECT "code" INTO school_code FROM "School" WHERE "id" = p_school;
  RETURN school_code || '-' || paideon_students_type_code(p_type) || '-' || lpad(n::text, 5, '0');
END $$;

ALTER TABLE "PaideonIdCounter" ADD CONSTRAINT "PaideonIdCounter_range" CHECK ("lastNumber" BETWEEN 0 AND 99999);

-- Numbers only go up. Rows leave only with the whole school.
CREATE FUNCTION paideon_students_counter_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN RETURN OLD; END IF;
  ELSIF NEW."lastNumber" >= OLD."lastNumber" AND NEW."personType" = OLD."personType" AND NEW."schoolId" = OLD."schoolId" THEN
    RETURN NEW;
  END IF;
  RAISE EXCEPTION 'Paideon ID numbers are never reused' USING ERRCODE = 'check_violation', CONSTRAINT = 'PaideonIdCounter_kept';
END $$;
CREATE TRIGGER "PaideonIdCounter_kept" BEFORE UPDATE OR DELETE ON "PaideonIdCounter" FOR EACH ROW EXECUTE FUNCTION paideon_students_counter_kept();

CREATE FUNCTION paideon_students_retired_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' AND NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN RETURN OLD; END IF;
  RAISE EXCEPTION 'A retired Paideon ID stays retired' USING ERRCODE = 'check_violation', CONSTRAINT = 'RetiredPaideonId_kept';
END $$;
CREATE TRIGGER "RetiredPaideonId_kept" BEFORE UPDATE OR DELETE ON "RetiredPaideonId" FOR EACH ROW EXECUTE FUNCTION paideon_students_retired_kept();

-- ───── Person ─────
ALTER TABLE "Person" ADD CONSTRAINT "Person_paideon_id" CHECK ("paideonId" ~ '^[A-Z]{3,8}-(STU|TCH|STF)-[0-9]{5}$');
ALTER TABLE "Person" ADD CONSTRAINT "Person_local_name" CHECK ("localName" IS NULL OR "localNameLanguage" IS NOT NULL);
ALTER TABLE "Person" ADD CONSTRAINT "Person_birth" CHECK ("dateOfBirth" IS NULL OR "dateOfBirth" <= (now() AT TIME ZONE 'Asia/Colombo')::date);
ALTER TABLE "Person" ADD CONSTRAINT "Person_names" CHECK (
  btrim("fullName") <> '' AND ("nameWithInitials" IS NULL OR btrim("nameWithInitials") <> '')
  AND ("schoolEmail" IS NULL OR btrim("schoolEmail") <> ''));
CREATE UNIQUE INDEX "Person_school_email" ON "Person"("schoolId", lower("schoolEmail")) WHERE "schoolEmail" IS NOT NULL;
CREATE TRIGGER "Person_paideon_id_fixed" BEFORE UPDATE ON "Person" FOR EACH ROW EXECUTE FUNCTION paideon_immutable_column('paideonId');
CREATE TRIGGER "Person_school_fixed" BEFORE UPDATE ON "Person" FOR EACH ROW EXECUTE FUNCTION paideon_immutable_column('schoolId');

-- A new ID has the school's code, the code of the type and a number already taken
-- from the counter; a discarded ID is never given again. (The type code is only
-- checked when the ID is given: it stays when a teacher becomes staff, STA-02.)
CREATE FUNCTION paideon_students_new_person() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE n integer; prefix text;
BEGIN
  SELECT s."code" || '-' || paideon_students_type_code(NEW."personType") || '-' INTO prefix FROM "School" s WHERE s."id" = NEW."schoolId";
  n := substring(NEW."paideonId" FROM '[0-9]+$')::integer;
  IF NEW."paideonId" IS DISTINCT FROM prefix || lpad(n::text, 5, '0')
     OR n < 1
     OR NOT EXISTS (SELECT 1 FROM "PaideonIdCounter" c WHERE c."schoolId" = NEW."schoolId" AND c."personType" = NEW."personType" AND c."lastNumber" >= n)
     OR EXISTS (SELECT 1 FROM "RetiredPaideonId" r WHERE r."paideonId" = NEW."paideonId") THEN
    RAISE EXCEPTION 'Paideon ID % was not issued for this record', NEW."paideonId" USING ERRCODE = 'check_violation', CONSTRAINT = 'Person_paideon_id_issued';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Person_paideon_id_issued" BEFORE INSERT ON "Person" FOR EACH ROW EXECUTE FUNCTION paideon_students_new_person();

-- A student never becomes a teacher or staff member, or the reverse (STA-64).
CREATE FUNCTION paideon_students_person_type() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF (OLD."personType" = 'STUDENT') <> (NEW."personType" = 'STUDENT') THEN
    RAISE EXCEPTION 'A student record and a staff record are never the same person' USING ERRCODE = 'check_violation', CONSTRAINT = 'Person_type';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Person_type" BEFORE UPDATE OF "personType" ON "Person" FOR EACH ROW EXECUTE FUNCTION paideon_students_person_type();

CREATE FUNCTION paideon_students_retire_id() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN
    INSERT INTO "RetiredPaideonId" ("id", "schoolId", "paideonId") VALUES (gen_random_uuid(), OLD."schoolId", OLD."paideonId");
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "Person_retire_id" AFTER DELETE ON "Person" FOR EACH ROW EXECUTE FUNCTION paideon_students_retire_id();

-- STU-23.
CREATE FUNCTION paideon_students_photo() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."photoId" IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "StoredFile" f WHERE f."id" = NEW."photoId" AND f."schoolId" = NEW."schoolId"
       AND f."contentType" IN ('image/jpeg', 'image/png') AND f."sizeBytes" <= 5242880) THEN
    RAISE EXCEPTION 'A photo is a JPG or PNG of up to 5 MB' USING ERRCODE = 'check_violation', CONSTRAINT = 'Person_photo';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Person_photo" BEFORE INSERT OR UPDATE OF "photoId" ON "Person" FOR EACH ROW EXECUTE FUNCTION paideon_students_photo();

-- ───── Student ─────
ALTER TABLE "Student" ADD CONSTRAINT "Student_short_record" CHECK ("state" IS NOT NULL OR ("beganAsShortRecord" AND NOT "everApproved"));
ALTER TABLE "Student" ADD CONSTRAINT "Student_active_approved" CHECK ("state" IS DISTINCT FROM 'ACTIVE' OR "everApproved");
ALTER TABLE "Student" ADD CONSTRAINT "Student_admission_number" CHECK ("admissionNumber" <> '' AND "admissionNumber" = btrim("admissionNumber"));
ALTER TABLE "Student" ADD CONSTRAINT "Student_version" CHECK ("version" >= 1);

-- Record states (STU-11), and: a waiting record changes only by approval,
-- rejection or cancelling a return.
CREATE FUNCTION paideon_students_state() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE before_state text; after_state text;
  ignored text[] := ARRAY['state', 'everApproved', 'version', 'updatedAt', 'updatedById'];
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "Person" p WHERE p."id" = NEW."personId" AND p."personType" = 'STUDENT') THEN
    RAISE EXCEPTION 'A student record belongs to a person of type student' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_person_type';
  END IF;
  IF TG_OP = 'INSERT' THEN
    IF COALESCE(NEW."state"::text, 'DRAFT') <> 'DRAFT' OR NEW."everApproved" THEN
      RAISE EXCEPTION 'A new student record is a draft or a short borrower record' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_new_state';
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."personId" <> OLD."personId" OR NEW."schoolId" <> OLD."schoolId" OR NEW."beganAsShortRecord" <> OLD."beganAsShortRecord"
     OR (OLD."everApproved" AND NOT NEW."everApproved") THEN
    RAISE EXCEPTION 'The person and the history flags of a record do not change' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_fixed';
  END IF;
  before_state := COALESCE(OLD."state"::text, 'SHORT');
  after_state := COALESCE(NEW."state"::text, 'SHORT');
  IF before_state <> after_state AND (before_state, after_state) NOT IN (
       ('SHORT', 'DRAFT'), ('SHORT', 'LEFT'),
       ('DRAFT', 'WAITING_FOR_APPROVAL'), ('DRAFT', 'LEFT'),
       ('WAITING_FOR_APPROVAL', 'DRAFT'), ('WAITING_FOR_APPROVAL', 'ACTIVE'), ('WAITING_FOR_APPROVAL', 'LEFT'),
       ('ACTIVE', 'LEFT'),
       ('LEFT', 'ACTIVE'), ('LEFT', 'DRAFT'), ('LEFT', 'SHORT')) THEN
    RAISE EXCEPTION 'A record cannot go from % to %', before_state, after_state USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_transition';
  END IF;
  IF before_state = 'WAITING_FOR_APPROVAL' AND after_state = 'ACTIVE' THEN
    NEW."everApproved" := true;
  ELSIF NEW."everApproved" AND NOT OLD."everApproved" THEN
    RAISE EXCEPTION 'Only approval approves a record' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_fixed';
  END IF;
  IF before_state = 'WAITING_FOR_APPROVAL' AND after_state <> 'LEFT' AND (to_jsonb(NEW) - ignored) <> (to_jsonb(OLD) - ignored) THEN
    RAISE EXCEPTION 'A record waiting for approval cannot be edited' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_waiting_locked';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Student_state" BEFORE INSERT OR UPDATE ON "Student" FOR EACH ROW EXECUTE FUNCTION paideon_students_state();

-- STU-21, STU-22: only a draft that was never approved is discarded. STU-43 is
-- kept by the NoAction foreign keys of other modules.
CREATE FUNCTION paideon_students_discard() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId")
     OR (OLD."state" = 'DRAFT' AND NOT OLD."everApproved" AND NOT OLD."beganAsShortRecord") THEN
    RETURN OLD;
  END IF;
  RAISE EXCEPTION 'This record cannot be discarded' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_discard';
END $$;
CREATE TRIGGER "Student_discard" BEFORE DELETE ON "Student" FOR EACH ROW EXECUTE FUNCTION paideon_students_discard();

-- ───── Waiting records are locked, details included ─────
CREATE FUNCTION paideon_students_person_locked() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF (to_jsonb(NEW) - ARRAY['updatedAt', 'updatedById']) <> (to_jsonb(OLD) - ARRAY['updatedAt', 'updatedById'])
     AND EXISTS (SELECT 1 FROM "Student" s WHERE s."personId" = OLD."id" AND s."state" = 'WAITING_FOR_APPROVAL') THEN
    RAISE EXCEPTION 'A record waiting for approval cannot be edited' USING ERRCODE = 'check_violation', CONSTRAINT = 'Person_waiting_locked';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Person_student_waiting" BEFORE UPDATE ON "Person" FOR EACH ROW EXECUTE FUNCTION paideon_students_person_locked();

CREATE FUNCTION paideon_students_detail_locked() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb := CASE WHEN TG_OP = 'DELETE' THEN to_jsonb(OLD) ELSE to_jsonb(NEW) END;
BEGIN
  IF EXISTS (SELECT 1 FROM "School" WHERE "id" = (r ->> 'schoolId')::uuid)
     AND EXISTS (SELECT 1 FROM "Student" s WHERE s."id" = (r ->> 'studentId')::uuid AND s."state" = 'WAITING_FOR_APPROVAL') THEN
    RAISE EXCEPTION 'A record waiting for approval cannot be edited' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_waiting_locked';
  END IF;
  IF TG_OP = 'DELETE' THEN RETURN OLD; END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Guardian_waiting" BEFORE INSERT OR UPDATE OR DELETE ON "Guardian" FOR EACH ROW EXECUTE FUNCTION paideon_students_detail_locked();
CREATE TRIGGER "ClassMembership_waiting" BEFORE INSERT OR UPDATE OR DELETE ON "ClassMembership" FOR EACH ROW EXECUTE FUNCTION paideon_students_detail_locked();
CREATE TRIGGER "StudentAdmissionNumber_waiting" BEFORE INSERT OR UPDATE OR DELETE ON "StudentAdmissionNumber" FOR EACH ROW EXECUTE FUNCTION paideon_students_detail_locked();

-- ───── Required details (STU-01, STU-03) ─────
-- STU-03: from the school's first email grade, Grade 6 unless changed.
CREATE FUNCTION paideon_students_email_needed(p_student uuid) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT COALESCE((
    SELECT g."order" >= COALESCE((SELECT f."order" FROM "StudentSettings" st JOIN "Grade" f ON f."id" = st."firstEmailGradeId"
                                  WHERE st."schoolId" = m."schoolId"), 6)
    FROM "ClassMembership" m JOIN "SchoolClass" c ON c."id" = m."classId" JOIN "Grade" g ON g."id" = c."gradeId"
    WHERE m."studentId" = p_student AND m."endDate" IS NULL), false)
$$;

-- Full name, admission number and class are always there.
CREATE FUNCTION paideon_students_missing(p_student uuid) RETURNS text LANGUAGE sql STABLE AS $$
  SELECT concat_ws(', ',
    CASE WHEN p."nameWithInitials" IS NULL THEN 'nameWithInitials' END,
    CASE WHEN p."dateOfBirth" IS NULL THEN 'dateOfBirth' END,
    CASE WHEN p."gender" IS NULL THEN 'gender' END,
    CASE WHEN p."photoId" IS NULL THEN 'photo' END,
    CASE WHEN s."admissionDate" IS NULL THEN 'admissionDate' END,
    CASE WHEN s."medium" IS NULL THEN 'medium' END,
    CASE WHEN NOT EXISTS (SELECT 1 FROM "Guardian" g WHERE g."studentId" = s."id") THEN 'guardians' END)
  FROM "Student" s JOIN "Person" p ON p."id" = s."personId" WHERE s."id" = p_student
$$;

-- Everything that must hold between a student and its records at the end of a
-- transaction.
CREATE FUNCTION paideon_students_check(p_student uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE s "Student"%ROWTYPE; current_classes integer; missing text;
BEGIN
  SELECT * INTO s FROM "Student" WHERE "id" = p_student;
  IF NOT FOUND THEN RETURN; END IF;

  SELECT count(*) INTO current_classes FROM "ClassMembership" WHERE "studentId" = s."id" AND "endDate" IS NULL;
  IF current_classes <> (CASE WHEN s."state" = 'LEFT' THEN 0 ELSE 1 END) THEN
    RAISE EXCEPTION 'A student has one current class, and none after leaving' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_current_class';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM "StudentAdmissionNumber" n WHERE n."studentId" = s."id" AND n."to" IS NULL
                 AND lower(n."number") = lower(s."admissionNumber")) THEN
    RAISE EXCEPTION 'The present admission number is not in the number history' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_number_history';
  END IF;
  IF (s."state" IS NOT DISTINCT FROM 'WAITING_FOR_APPROVAL')
     <> EXISTS (SELECT 1 FROM "StudentSubmission" u WHERE u."studentId" = s."id" AND u."decision" = 'WAITING') THEN
    RAISE EXCEPTION 'A record waits for approval exactly while it has a waiting submission' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_submission';
  END IF;
  IF s."state" = 'LEFT' AND NOT EXISTS (SELECT 1 FROM "StudentLeaving" l WHERE l."studentId" = s."id" AND l."undoneAt" IS NULL) THEN
    RAISE EXCEPTION 'A Left record has a leaving' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_leaving';
  END IF;
  IF COALESCE(s."state"::text, '') NOT IN ('DRAFT', 'WAITING_FOR_APPROVAL')
     AND EXISTS (SELECT 1 FROM "StudentReturn" r WHERE r."studentId" = s."id" AND r."outcome" = 'OPEN') THEN
    RAISE EXCEPTION 'An open return belongs to a draft or waiting record' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_return';
  END IF;
  IF s."state" IN ('WAITING_FOR_APPROVAL', 'ACTIVE') THEN
    missing := paideon_students_missing(s."id");
    IF missing <> '' THEN
      RAISE EXCEPTION 'Required details are missing: %', missing USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_required_details';
    END IF;
  END IF;
END $$;

CREATE FUNCTION paideon_students_check_student() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE s "Student"%ROWTYPE;
BEGIN
  SELECT * INTO s FROM "Student" WHERE "id" = NEW."id";
  IF NOT FOUND THEN RETURN NULL; END IF;
  PERFORM paideon_students_check(s."id");

  -- STU-12: a school email is needed to send and to approve. Later it may be
  -- missing through a promotion or a setting change (STU-30).
  IF (s."state" = 'WAITING_FOR_APPROVAL'
      OR (TG_OP = 'UPDATE' AND OLD."state" = 'WAITING_FOR_APPROVAL' AND s."state" = 'ACTIVE'))
     AND (SELECT "schoolEmail" FROM "Person" WHERE "id" = s."personId") IS NULL
     AND paideon_students_email_needed(s."id") THEN
    RAISE EXCEPTION 'Required details are missing: schoolEmail' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_required_details';
  END IF;
  IF TG_OP <> 'UPDATE' OR OLD."state" IS NOT DISTINCT FROM s."state" THEN RETURN NULL; END IF;

  IF OLD."state" = 'WAITING_FOR_APPROVAL' AND s."state" IN ('ACTIVE', 'DRAFT')
     AND (SELECT u."decision"::text FROM "StudentSubmission" u WHERE u."studentId" = s."id" ORDER BY u."createdAt" DESC, u."id" DESC LIMIT 1)
         IS DISTINCT FROM (CASE s."state" WHEN 'ACTIVE' THEN 'APPROVED' ELSE 'REJECTED' END) THEN
    RAISE EXCEPTION 'The record changes state only with the decision on it' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_decision';
  END IF;
  IF OLD."state" = 'WAITING_FOR_APPROVAL' AND s."state" = 'LEFT'
     AND (SELECT r."outcome"::text FROM "StudentReturn" r WHERE r."studentId" = s."id" ORDER BY r."createdAt" DESC, r."id" DESC LIMIT 1)
         IS DISTINCT FROM 'CANCELLED' THEN
    RAISE EXCEPTION 'A waiting record leaves only by cancelling its return (STU-51)' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_decision';
  END IF;
  -- Out of Left: a return, or an undo (STU-45, STU-46). Without a return, every
  -- leaving must be undone or be one the student already came back from.
  IF OLD."state" = 'LEFT'
     AND NOT (COALESCE(s."state"::text, '') IN ('DRAFT', 'WAITING_FOR_APPROVAL')
              AND EXISTS (SELECT 1 FROM "StudentReturn" r WHERE r."studentId" = s."id" AND r."outcome" = 'OPEN'))
     AND EXISTS (SELECT 1 FROM "StudentLeaving" l WHERE l."studentId" = s."id" AND l."undoneAt" IS NULL
                 AND NOT EXISTS (SELECT 1 FROM "StudentSubmission" u WHERE u."studentId" = s."id"
                                 AND u."decision" = 'APPROVED' AND u."createdAt" > l."createdAt")) THEN
    RAISE EXCEPTION 'A Left record changes only by an undo or a return' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_leaving';
  END IF;
  -- STU-33, STU-45, STU-46: the suspension caused by leaving.
  IF s."state" IN ('LEFT', 'ACTIVE') AND EXISTS (SELECT 1 FROM "Account" a WHERE a."schoolId" = s."schoolId" AND a."personId" = s."personId"
                 AND a."leavingSuspended" <> (s."state" = 'LEFT')) THEN
    RAISE EXCEPTION 'The account is suspended on leaving and restored when the record is Active' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_account_suspension';
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "Student_consistent" AFTER INSERT OR UPDATE ON "Student" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_check_student();

CREATE FUNCTION paideon_students_check_child() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN PERFORM paideon_students_check(OLD."studentId");
  ELSE PERFORM paideon_students_check(NEW."studentId");
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "Guardian_student" AFTER INSERT OR UPDATE OR DELETE ON "Guardian" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_check_child();
CREATE CONSTRAINT TRIGGER "ClassMembership_student" AFTER INSERT OR UPDATE OR DELETE ON "ClassMembership" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_check_child();
CREATE CONSTRAINT TRIGGER "StudentAdmissionNumber_student" AFTER INSERT OR UPDATE OR DELETE ON "StudentAdmissionNumber" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_check_child();
CREATE CONSTRAINT TRIGGER "StudentSubmission_student" AFTER INSERT OR UPDATE ON "StudentSubmission" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_check_child();
CREATE CONSTRAINT TRIGGER "StudentLeaving_student" AFTER INSERT OR UPDATE ON "StudentLeaving" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_check_child();
CREATE CONSTRAINT TRIGGER "StudentReturn_student" AFTER INSERT OR UPDATE ON "StudentReturn" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_check_child();

CREATE FUNCTION paideon_students_check_person() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  PERFORM paideon_students_check(s."id") FROM "Student" s WHERE s."personId" = NEW."id";
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "Person_student_complete" AFTER UPDATE ON "Person" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_check_person();

-- A school email that is required is not removed (STUDENT_REQUIRED_DETAIL_REMOVED).
CREATE FUNCTION paideon_students_email_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."schoolEmail" IS NOT NULL AND NEW."schoolEmail" IS NULL
     AND EXISTS (SELECT 1 FROM "Student" s WHERE s."personId" = OLD."id" AND s."state" = 'ACTIVE' AND paideon_students_email_needed(s."id")) THEN
    RAISE EXCEPTION 'This student needs a school email' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_required_details';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Person_student_email" BEFORE UPDATE OF "schoolEmail" ON "Person" FOR EACH ROW EXECUTE FUNCTION paideon_students_email_kept();

-- ───── Admission numbers (STU-07) ─────
ALTER TABLE "StudentAdmissionNumber" ADD CONSTRAINT "StudentAdmissionNumber_number" CHECK ("number" <> '' AND "number" = btrim("number"));
ALTER TABLE "StudentAdmissionNumber" ADD CONSTRAINT "StudentAdmissionNumber_dates" CHECK ("to" IS NULL OR "to" >= "from");
-- Never given to another student, present or earlier. (The same student may take
-- an own earlier number back.)
ALTER TABLE "StudentAdmissionNumber" ADD CONSTRAINT "StudentAdmissionNumber_one_student" EXCLUDE USING gist
  ("schoolId" WITH =, lower("number") WITH =, "studentId" WITH <>);
CREATE UNIQUE INDEX "StudentAdmissionNumber_one_present" ON "StudentAdmissionNumber"("studentId") WHERE "to" IS NULL;

-- ───── Guardians (STU-06) ─────
ALTER TABLE "Guardian" ADD CONSTRAINT "Guardian_details" CHECK (btrim("name") <> '' AND btrim("phone") <> '' AND btrim("relationship") <> '');

-- At most three, and exactly one main contact when there is any. Checked at the
-- end of the transaction, so the main contact can be moved in any order.
CREATE FUNCTION paideon_students_guardians() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE student uuid; total integer; mains integer;
BEGIN
  student := CASE WHEN TG_OP = 'DELETE' THEN OLD."studentId" ELSE NEW."studentId" END;
  PERFORM 1 FROM "Student" WHERE "id" = student FOR NO KEY UPDATE;
  IF NOT FOUND THEN RETURN NULL; END IF;
  SELECT count(*), count(*) FILTER (WHERE "isMainContact") INTO total, mains FROM "Guardian" WHERE "studentId" = student;
  IF total > 3 OR (total > 0 AND mains <> 1) THEN
    RAISE EXCEPTION 'A student has at most three guardians and one main contact' USING ERRCODE = 'check_violation', CONSTRAINT = 'Guardian_count';
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "Guardian_count" AFTER INSERT OR UPDATE OR DELETE ON "Guardian" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_guardians();

-- ───── Class membership (STU-26) ─────
ALTER TABLE "ClassMembership" ADD CONSTRAINT "ClassMembership_dates" CHECK ("endDate" IS NULL OR "endDate" >= "startDate" - 1);
CREATE UNIQUE INDEX "ClassMembership_one_open" ON "ClassMembership"("studentId") WHERE "endDate" IS NULL;
ALTER TABLE "ClassMembership" ADD CONSTRAINT "ClassMembership_no_overlap" EXCLUDE USING gist
  ("studentId" WITH =, daterange("startDate", "endDate" + 1) WITH &&);

-- ───── Documents (STU-24, STU-49) ─────
ALTER TABLE "StudentDocumentType" ADD CONSTRAINT "StudentDocumentType_name_set" CHECK (btrim("name") <> '');
CREATE UNIQUE INDEX "StudentDocumentType_name" ON "StudentDocumentType"("schoolId", lower("name"));
ALTER TABLE "StudentDocument" ADD CONSTRAINT "StudentDocument_removed" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));

CREATE FUNCTION paideon_students_document() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF OLD."removedAt" IS NOT NULL OR NEW."studentId" <> OLD."studentId" OR NEW."fileId" <> OLD."fileId" THEN
      RAISE EXCEPTION 'A document is only hidden or deleted' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentDocument_fixed';
    END IF;
  ELSE
    IF NOT EXISTS (SELECT 1 FROM "StoredFile" f WHERE f."id" = NEW."fileId" AND f."schoolId" = NEW."schoolId"
         AND f."contentType" IN ('application/pdf', 'image/jpeg', 'image/png') AND f."sizeBytes" <= 10485760) THEN
      RAISE EXCEPTION 'A document is a PDF or image of up to 10 MB' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentDocument_file';
    END IF;
  END IF;
  IF (TG_OP = 'INSERT' OR NEW."typeId" <> OLD."typeId")
     AND EXISTS (SELECT 1 FROM "StudentDocumentType" t WHERE t."id" = NEW."typeId" AND t."archived") THEN
    RAISE EXCEPTION 'An archived document type cannot be chosen' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentDocument_type';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StudentDocument_rules" BEFORE INSERT OR UPDATE ON "StudentDocument" FOR EACH ROW EXECUTE FUNCTION paideon_students_document();

-- Rows that leave only with a discarded record or a deleted school.
CREATE FUNCTION paideon_students_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' AND (
       NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId")
       OR NOT EXISTS (SELECT 1 FROM "Student" WHERE "id" = OLD."studentId")) THEN
    RETURN OLD;
  END IF;
  RAISE EXCEPTION '% rows are kept', TG_TABLE_NAME USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_history_kept';
END $$;
CREATE TRIGGER "StudentDocumentDeletion_kept" BEFORE UPDATE OR DELETE ON "StudentDocumentDeletion" FOR EACH ROW EXECUTE FUNCTION paideon_students_kept();
CREATE TRIGGER "StudentSubmission_kept" BEFORE DELETE ON "StudentSubmission" FOR EACH ROW EXECUTE FUNCTION paideon_students_kept();
CREATE TRIGGER "StudentChangeRequest_kept" BEFORE DELETE ON "StudentChangeRequest" FOR EACH ROW EXECUTE FUNCTION paideon_students_kept();
CREATE TRIGGER "StudentLeaving_kept" BEFORE DELETE ON "StudentLeaving" FOR EACH ROW EXECUTE FUNCTION paideon_students_kept();
CREATE TRIGGER "StudentReturn_kept" BEFORE DELETE ON "StudentReturn" FOR EACH ROW EXECUTE FUNCTION paideon_students_kept();

-- ───── Submissions (STU-13, STU-14) ─────
ALTER TABLE "StudentSubmission" ADD CONSTRAINT "StudentSubmission_decided" CHECK (
  ("decision" = 'WAITING') = ("decidedById" IS NULL) AND ("decidedById" IS NULL) = ("decidedAt" IS NULL));
ALTER TABLE "StudentSubmission" ADD CONSTRAINT "StudentSubmission_reason" CHECK ("decision" <> 'REJECTED' OR COALESCE(btrim("reason"), '') <> '');
CREATE UNIQUE INDEX "StudentSubmission_one_waiting" ON "StudentSubmission"("studentId") WHERE "decision" = 'WAITING';

-- Nobody approves a record they created or edited.
CREATE FUNCTION paideon_students_submission() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW."decision" <> 'WAITING' THEN
      RAISE EXCEPTION 'A submission starts waiting' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentSubmission_fixed';
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."decision" <> 'WAITING' OR NEW."studentId" <> OLD."studentId" OR NEW."submittedById" <> OLD."submittedById" THEN
    RAISE EXCEPTION 'A decided submission cannot be changed' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentSubmission_fixed';
  END IF;
  IF NEW."decision" = 'APPROVED' THEN
    IF EXISTS (SELECT 1 FROM "StudentEditor" e WHERE e."studentId" = NEW."studentId" AND e."accountId" = NEW."decidedById")
       OR EXISTS (SELECT 1 FROM "Student" s WHERE s."id" = NEW."studentId" AND s."createdById" = NEW."decidedById"
            AND NOT EXISTS (SELECT 1 FROM "StudentSubmission" u WHERE u."studentId" = s."id" AND u."decision" = 'APPROVED' AND u."id" <> NEW."id")) THEN
      RAISE EXCEPTION 'Nobody approves a record they entered' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentSubmission_own_approval';
    END IF;
    DELETE FROM "StudentEditor" WHERE "studentId" = NEW."studentId";
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StudentSubmission_rules" BEFORE INSERT OR UPDATE ON "StudentSubmission" FOR EACH ROW EXECUTE FUNCTION paideon_students_submission();

-- ───── Change requests (STU-16) ─────
ALTER TABLE "StudentChangeRequest" ADD CONSTRAINT "StudentChangeRequest_changes" CHECK (jsonb_typeof("changes") = 'object' AND "changes" <> '{}'::jsonb);
ALTER TABLE "StudentChangeRequest" ADD CONSTRAINT "StudentChangeRequest_decided" CHECK (
  ("status" IN ('APPROVED', 'REJECTED')) = ("decidedById" IS NOT NULL) AND ("decidedById" IS NULL) = ("decidedAt" IS NULL));
ALTER TABLE "StudentChangeRequest" ADD CONSTRAINT "StudentChangeRequest_reason" CHECK ("status" <> 'REJECTED' OR COALESCE(btrim("reason"), '') <> '');

CREATE FUNCTION paideon_students_change_request() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW."status" <> 'WAITING' OR NOT EXISTS (SELECT 1 FROM "Student" s WHERE s."id" = NEW."studentId"
         AND s."everApproved" AND s."state" IN ('ACTIVE', 'LEFT') AND s."version" = NEW."baseVersion") THEN
      RAISE EXCEPTION 'A change is proposed for an approved record, as it is now' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentChangeRequest_base';
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."status" <> 'WAITING' OR NEW."studentId" <> OLD."studentId" OR NEW."changes" <> OLD."changes"
     OR NEW."baseVersion" <> OLD."baseVersion" OR NEW."requestedById" <> OLD."requestedById" THEN
    RAISE EXCEPTION 'A change request is only decided' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentChangeRequest_fixed';
  END IF;
  IF NEW."status" = 'APPROVED' THEN
    IF NEW."decidedById" = NEW."requestedById" THEN
      RAISE EXCEPTION 'Nobody approves their own change' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentChangeRequest_own_approval';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM "Student" s WHERE s."id" = NEW."studentId" AND s."version" = NEW."baseVersion") THEN
      RAISE EXCEPTION 'The record has changed since the change was proposed' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentChangeRequest_out_of_date';
    END IF;
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StudentChangeRequest_rules" BEFORE INSERT OR UPDATE ON "StudentChangeRequest" FOR EACH ROW EXECUTE FUNCTION paideon_students_change_request();

-- ───── Imports ─────
ALTER TABLE "StudentImport" ADD CONSTRAINT "StudentImport_confirmed" CHECK (
  ("status" = 'CONFIRMED') = ("confirmedById" IS NOT NULL) AND ("confirmedById" IS NULL) = ("confirmedAt" IS NULL));
ALTER TABLE "StudentImportItem" ADD CONSTRAINT "StudentImportItem_position" CHECK ("position" >= 1);

-- ───── Promotion (STU-28, STU-48) ─────
ALTER TABLE "StudentPromotion" ADD CONSTRAINT "StudentPromotion_years" CHECK ("fromYearId" <> "toYearId");
ALTER TABLE "StudentPromotion" ADD CONSTRAINT "StudentPromotion_approved" CHECK (
  ("status" = 'PREPARED') = ("approvedById" IS NULL) AND ("approvedById" IS NULL) = ("approvedAt" IS NULL));
ALTER TABLE "StudentPromotion" ADD CONSTRAINT "StudentPromotion_undone" CHECK (
  ("status" = 'UNDONE') = ("undoneById" IS NOT NULL) AND ("undoneById" IS NULL) = ("undoneAt" IS NULL));

CREATE FUNCTION paideon_students_promotion() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF OLD."status" = 'PREPARED' OR NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN RETURN OLD; END IF;
    RAISE EXCEPTION 'An approved promotion is kept' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotion_kept';
  END IF;
  IF NOT EXISTS (SELECT 1 FROM "AcademicYear" f, "AcademicYear" t WHERE f."id" = NEW."fromYearId" AND t."id" = NEW."toYearId"
                 AND t."startDate" > f."startDate") THEN
    RAISE EXCEPTION 'Students are promoted into a later year' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotion_year_order';
  END IF;
  IF TG_OP = 'INSERT' THEN
    IF NEW."status" <> 'PREPARED' THEN
      RAISE EXCEPTION 'A promotion is prepared first' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotion_transition';
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."fromYearId" <> OLD."fromYearId" OR NEW."toYearId" <> OLD."toYearId"
     OR (NEW."status" <> OLD."status" AND (OLD."status"::text, NEW."status"::text) NOT IN (('PREPARED', 'APPROVED'), ('APPROVED', 'UNDONE'))) THEN
    RAISE EXCEPTION 'A promotion goes from prepared to approved to undone' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotion_transition';
  END IF;
  IF OLD."status" = 'PREPARED' AND NEW."status" = 'APPROVED' THEN
    IF EXISTS (SELECT 1 FROM "StudentPromotionItem" i WHERE i."promotionId" = NEW."id" AND (i."outcome" IS NULL
         OR (i."outcome" IN ('PROMOTE', 'REPEAT') AND i."toClassId" IS NULL)
         OR (i."outcome" = 'LEAVE' AND (i."leaveKind" IS NULL OR COALESCE(btrim(i."leaveReason"), '') = '')))) THEN
      RAISE EXCEPTION 'A student lacks an outcome or a class' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotion_complete';
    END IF;
    IF EXISTS (SELECT 1 FROM "StudentPromotionItem" i JOIN "Student" s ON s."id" = i."studentId"
               WHERE i."promotionId" = NEW."id" AND s."state" = 'WAITING_FOR_APPROVAL') THEN
      RAISE EXCEPTION 'A record in the promotion is waiting for approval' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotion_record_waiting';
    END IF;
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StudentPromotion_rules" BEFORE INSERT OR UPDATE OR DELETE ON "StudentPromotion" FOR EACH ROW EXECUTE FUNCTION paideon_students_promotion();

ALTER TABLE "StudentPromotionItem" ADD CONSTRAINT "StudentPromotionItem_class" CHECK (
  COALESCE("outcome"::text, '') IN ('PROMOTE', 'REPEAT') OR "toClassId" IS NULL);
ALTER TABLE "StudentPromotionItem" ADD CONSTRAINT "StudentPromotionItem_leave" CHECK (
  COALESCE("outcome"::text, '') = 'LEAVE' OR ("leaveKind" IS NULL AND "leaveReason" IS NULL AND "destinationSchool" IS NULL));

CREATE FUNCTION paideon_students_promotion_item() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE p "StudentPromotion"%ROWTYPE;
  fixed text[] := ARRAY['promotionId', 'studentId', 'studentVersion', 'fromClassId', 'outcome', 'toClassId', 'leaveKind', 'leaveReason', 'destinationSchool'];
  k text;
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId")
       OR NOT EXISTS (SELECT 1 FROM "Student" WHERE "id" = OLD."studentId")
       OR NOT EXISTS (SELECT 1 FROM "StudentPromotion" WHERE "id" = OLD."promotionId" AND "status" <> 'PREPARED') THEN
      RETURN OLD;
    END IF;
    RAISE EXCEPTION 'An approved promotion is kept' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotion_kept';
  END IF;
  SELECT * INTO p FROM "StudentPromotion" WHERE "id" = NEW."promotionId";
  IF p."status" <> 'PREPARED' THEN
    IF TG_OP = 'INSERT' THEN
      RAISE EXCEPTION 'An approved promotion is kept' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotion_kept';
    END IF;
    FOREACH k IN ARRAY fixed LOOP
      IF to_jsonb(NEW) -> k IS DISTINCT FROM to_jsonb(OLD) -> k THEN
        RAISE EXCEPTION 'An approved promotion is kept' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotion_kept';
      END IF;
    END LOOP;
    RETURN NEW;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM "SchoolClass" WHERE "id" = NEW."fromClassId" AND "academicYearId" = p."fromYearId")
     OR (NEW."toClassId" IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "SchoolClass" WHERE "id" = NEW."toClassId" AND "academicYearId" = p."toYearId")) THEN
    RAISE EXCEPTION 'The classes belong to the two years of the promotion' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentPromotionItem_years';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StudentPromotionItem_rules" BEFORE INSERT OR UPDATE OR DELETE ON "StudentPromotionItem" FOR EACH ROW EXECUTE FUNCTION paideon_students_promotion_item();

-- ───── Leaving and returning ─────
ALTER TABLE "StudentLeaving" ADD CONSTRAINT "StudentLeaving_reason" CHECK (btrim("reason") <> '');
ALTER TABLE "StudentLeaving" ADD CONSTRAINT "StudentLeaving_undone" CHECK (
  ("undoneAt" IS NULL) = ("undoneById" IS NULL)
  AND ("undoneAt" IS NOT NULL OR "undoReason" IS NULL)
  -- A reason is not needed when a whole promotion is undone.
  AND ("undoneAt" IS NULL OR "promotionId" IS NOT NULL OR COALESCE(btrim("undoReason"), '') <> ''));

CREATE FUNCTION paideon_students_leaving() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE ignored text[] := ARRAY['undoneAt', 'undoneById', 'undoReason', 'updatedAt', 'updatedById'];
BEGIN
  IF OLD."undoneAt" IS NOT NULL OR (to_jsonb(NEW) - ignored) <> (to_jsonb(OLD) - ignored) THEN
    RAISE EXCEPTION 'A leaving stays in the history; it is only marked undone, once' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentLeaving_fixed';
  END IF;
  -- The latest leaving of a Left record. A promotion is undone whole, also for a
  -- student who has come back since.
  IF NEW."undoneAt" IS NOT NULL AND OLD."promotionId" IS NULL AND (
       NOT EXISTS (SELECT 1 FROM "Student" s WHERE s."id" = OLD."studentId" AND s."state" = 'LEFT')
       OR EXISTS (SELECT 1 FROM "StudentLeaving" l WHERE l."studentId" = OLD."studentId" AND l."undoneAt" IS NULL AND l."createdAt" > OLD."createdAt")) THEN
    RAISE EXCEPTION 'Only the leaving that made the record Left is undone' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_leaving_undo';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StudentLeaving_fixed" BEFORE UPDATE ON "StudentLeaving" FOR EACH ROW EXECUTE FUNCTION paideon_students_leaving();

-- STU-45: the record returns to what it was before the leaving.
CREATE FUNCTION paideon_students_undone() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."undoneAt" IS NULL AND NEW."undoneAt" IS NOT NULL
     AND NOT EXISTS (SELECT 1 FROM "StudentSubmission" u WHERE u."studentId" = NEW."studentId" AND u."decision" = 'APPROVED' AND u."createdAt" > NEW."createdAt")
     AND NOT EXISTS (SELECT 1 FROM "StudentReturn" r WHERE r."studentId" = NEW."studentId" AND r."outcome" <> 'CANCELLED' AND r."createdAt" > NEW."createdAt")
     AND EXISTS (SELECT 1 FROM "Student" s WHERE s."id" = NEW."studentId"
                 AND s."state"::text IS DISTINCT FROM NULLIF(NEW."fromState"::text, 'SHORT_BORROWER_RECORD')) THEN
    RAISE EXCEPTION 'Undoing a leaving returns the record to what it was before' USING ERRCODE = 'check_violation', CONSTRAINT = 'Student_leaving_undo';
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "StudentLeaving_undo" AFTER UPDATE ON "StudentLeaving" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_students_undone();

ALTER TABLE "StudentReturn" ADD CONSTRAINT "StudentReturn_ended" CHECK (
  ("outcome" = 'OPEN') = ("endedAt" IS NULL) AND ("endedAt" IS NULL) = ("endedById" IS NULL));
CREATE UNIQUE INDEX "StudentReturn_one_open" ON "StudentReturn"("studentId") WHERE "outcome" = 'OPEN';

CREATE FUNCTION paideon_students_return() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  -- A return ended by a leaving opens again when that leaving is undone.
  IF (OLD."outcome" <> 'OPEN' AND NOT (OLD."outcome" = 'ENDED_BY_LEAVING' AND NEW."outcome" = 'OPEN'))
     OR NEW."studentId" <> OLD."studentId" OR NEW."before" <> OLD."before"
     OR NEW."newAdmissionNumber" IS DISTINCT FROM OLD."newAdmissionNumber" THEN
    RAISE EXCEPTION 'A return is only closed, once' USING ERRCODE = 'check_violation', CONSTRAINT = 'StudentReturn_fixed';
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StudentReturn_fixed" BEFORE UPDATE ON "StudentReturn" FOR EACH ROW EXECUTE FUNCTION paideon_students_return();


-- ===== Integrity rules: staff =====
-- Orders of work inside one transaction: mark a change request APPROVED before
-- applying it; when cancelling a return of a WAITING record, set the state to
-- LEFT before restoring details; end assignments, grants and future leave with
-- the leaving (remove grants, not just end them today); give the Person a school
-- email before a grant; when cancelling the return of a WAITING record, mark its
-- submission REJECTED in the same transaction.
-- "Own record" rules compare createdById / updatedById with the account of the
-- person, so both must be set on every write.

CREATE FUNCTION paideon_staff_today() RETURNS date LANGUAGE sql STABLE AS
  $$ SELECT (now() AT TIME ZONE 'Asia/Colombo')::date $$;

CREATE FUNCTION paideon_staff_is_own(p_account uuid, p_staff uuid) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT EXISTS (SELECT 1 FROM "Account" a JOIN "StaffMember" m ON m."personId" = a."personId" AND m."schoolId" = a."schoolId"
                 WHERE a."id" = p_account AND m."id" = p_staff)
$$;

CREATE FUNCTION paideon_staff_refuse(p_constraint text, p_message text) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION '%', p_message USING ERRCODE = 'check_violation', CONSTRAINT = p_constraint;
END $$;

-- ───── Staff member ─────
ALTER TABLE "StaffMember" ADD CONSTRAINT "StaffMember_short_record" CHECK ("state" IS NOT NULL OR ("beganAsShortRecord" AND NOT "everApproved"));
ALTER TABLE "StaffMember" ADD CONSTRAINT "StaffMember_active_approved" CHECK ("state" IS DISTINCT FROM 'ACTIVE' OR "everApproved");
ALTER TABLE "StaffMember" ADD CONSTRAINT "StaffMember_details" CHECK (
  "employeeId" <> '' AND "employeeId" = btrim("employeeId") AND btrim("jobTitle") <> ''
  AND ("phone" IS NULL OR btrim("phone") <> '') AND "version" >= 1);
-- STA-04: a contact has a name, phone number and relationship.
ALTER TABLE "StaffMember" ADD CONSTRAINT "StaffMember_emergency_contact" CHECK (
  num_nonnulls("emergencyContactName", "emergencyContactPhone", "emergencyContactRelationship") IN (0, 3));

CREATE FUNCTION paideon_staff_state() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE before_state text; after_state text;
  ignored text[] := ARRAY['state', 'everApproved', 'version', 'updatedAt', 'updatedById'];
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "Person" p WHERE p."id" = NEW."personId" AND p."personType" IN ('TEACHER', 'STAFF')) THEN
    PERFORM paideon_staff_refuse('StaffMember_person_type', 'A staff record belongs to a teacher or staff member');
  END IF;
  IF NEW."employmentTypeId" IS NOT NULL AND (TG_OP = 'INSERT' OR NEW."employmentTypeId" IS DISTINCT FROM OLD."employmentTypeId")
     AND EXISTS (SELECT 1 FROM "StaffEmploymentType" t WHERE t."id" = NEW."employmentTypeId" AND t."archived") THEN
    PERFORM paideon_staff_refuse('StaffMember_employment_type', 'An archived employment type cannot be chosen');
  END IF;
  IF TG_OP = 'INSERT' THEN
    -- ADM-04: only the school's first two administrators start Active.
    IF NEW."state" = 'ACTIVE' AND (SELECT count(*) FROM "StaffMember" WHERE "schoolId" = NEW."schoolId") < 2 THEN
      NEW."everApproved" := true;
    ELSIF COALESCE(NEW."state"::text, 'DRAFT') <> 'DRAFT' OR NEW."everApproved" THEN
      PERFORM paideon_staff_refuse('StaffMember_new_state', 'A new staff record is a draft or a short borrower record');
    END IF;
    RETURN NEW;
  END IF;
  IF (to_jsonb(NEW) - ARRAY['updatedAt', 'updatedById']) <> (to_jsonb(OLD) - ARRAY['updatedAt', 'updatedById'])
     AND paideon_staff_is_own(NEW."updatedById", OLD."id") THEN
    PERFORM paideon_staff_refuse('StaffMember_own_record', 'Nobody changes their own staff record');
  END IF;
  IF NEW."personId" <> OLD."personId" OR NEW."schoolId" <> OLD."schoolId" OR NEW."beganAsShortRecord" <> OLD."beganAsShortRecord"
     OR (OLD."everApproved" AND NOT NEW."everApproved") THEN
    PERFORM paideon_staff_refuse('StaffMember_fixed', 'The person and the history flags of a record do not change');
  END IF;
  before_state := COALESCE(OLD."state"::text, 'SHORT');
  after_state := COALESCE(NEW."state"::text, 'SHORT');
  IF before_state <> after_state AND (before_state, after_state) NOT IN (
       ('SHORT', 'DRAFT'), ('SHORT', 'LEFT'),
       ('DRAFT', 'WAITING_FOR_APPROVAL'), ('DRAFT', 'LEFT'),
       ('WAITING_FOR_APPROVAL', 'DRAFT'), ('WAITING_FOR_APPROVAL', 'ACTIVE'), ('WAITING_FOR_APPROVAL', 'LEFT'),
       ('ACTIVE', 'LEFT'),
       ('LEFT', 'ACTIVE'), ('LEFT', 'DRAFT'), ('LEFT', 'SHORT')) THEN
    PERFORM paideon_staff_refuse('StaffMember_transition', format('A record cannot go from %s to %s', before_state, after_state));
  END IF;
  IF before_state = 'WAITING_FOR_APPROVAL' AND after_state = 'ACTIVE' THEN
    NEW."everApproved" := true;
  ELSIF NEW."everApproved" AND NOT OLD."everApproved" THEN
    PERFORM paideon_staff_refuse('StaffMember_fixed', 'Only approval approves a record');
  END IF;
  IF before_state = 'WAITING_FOR_APPROVAL' AND after_state <> 'LEFT' AND (to_jsonb(NEW) - ignored) <> (to_jsonb(OLD) - ignored) THEN
    PERFORM paideon_staff_refuse('StaffMember_waiting_locked', 'A record waiting for approval cannot be edited');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffMember_state" BEFORE INSERT OR UPDATE ON "StaffMember" FOR EACH ROW EXECUTE FUNCTION paideon_staff_state();

-- STA-22. History in another module is kept by NoAction foreign keys.
CREATE FUNCTION paideon_staff_discard() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId")
     OR (OLD."state" = 'DRAFT' AND NOT OLD."everApproved" AND NOT OLD."beganAsShortRecord") THEN
    RETURN OLD;
  END IF;
  PERFORM paideon_staff_refuse('StaffMember_discard', 'This record cannot be discarded');
  RETURN NULL;
END $$;
CREATE TRIGGER "StaffMember_discard" BEFORE DELETE ON "StaffMember" FOR EACH ROW EXECUTE FUNCTION paideon_staff_discard();

-- ───── The person of a staff record ─────
CREATE FUNCTION paideon_staff_person() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE m "StaffMember"%ROWTYPE;
BEGIN
  IF (to_jsonb(NEW) - ARRAY['updatedAt', 'updatedById']) = (to_jsonb(OLD) - ARRAY['updatedAt', 'updatedById']) THEN
    RETURN NEW;
  END IF;
  SELECT * INTO m FROM "StaffMember" WHERE "personId" = OLD."id";
  IF NOT FOUND THEN RETURN NEW; END IF;
  IF paideon_staff_is_own(NEW."updatedById", m."id") THEN
    PERFORM paideon_staff_refuse('StaffMember_own_record', 'Nobody changes their own staff record');
  END IF;
  IF m."state" = 'WAITING_FOR_APPROVAL' THEN
    PERFORM paideon_staff_refuse('StaffMember_waiting_locked', 'A record waiting for approval cannot be edited');
  END IF;
  -- STA-42.
  IF OLD."personType" = 'TEACHER' AND NEW."personType" = 'STAFF' AND EXISTS (
       SELECT 1 FROM (
         SELECT "staffMemberId", "startDate", "effectiveEndDate" FROM "ClassTeacherAssignment"
         UNION ALL SELECT "staffMemberId", "startDate", "effectiveEndDate" FROM "SubjectAssignment"
         UNION ALL SELECT "staffMemberId", "startDate", "effectiveEndDate" FROM "CoordinatorAssignment") a
       WHERE a."staffMemberId" = m."id" AND (a."effectiveEndDate" IS NULL
         OR (a."effectiveEndDate" >= paideon_staff_today() AND a."effectiveEndDate" >= a."startDate"))) THEN
    PERFORM paideon_staff_refuse('StaffMember_teaching_assignment', 'A current teaching assignment prevents the type change');
  END IF;
  -- STA-05.
  IF OLD."personType" = 'STAFF' AND NEW."personType" = 'TEACHER' AND NEW."schoolEmail" IS NULL
     AND m."everApproved" AND m."state" IN ('ACTIVE', 'LEFT') THEN
    PERFORM paideon_staff_refuse('StaffMember_email_required', 'A teacher needs a school email');
  END IF;
  IF OLD."schoolEmail" IS NOT NULL AND NEW."schoolEmail" IS NULL AND m."state" = 'ACTIVE' AND (
       NEW."personType" = 'TEACHER' OR EXISTS (SELECT 1 FROM "Grant" g WHERE g."personId" = OLD."id" AND g."removedAt" IS NULL
         AND (g."endDate" IS NULL OR g."endDate" >= paideon_staff_today())
         AND g."scopeKind" <> 'OWN_RECORD' AND g."capability" <> 'staff.directory.view')) THEN
    PERFORM paideon_staff_refuse('StaffMember_email_required', 'This person needs a school email');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Person_staff_rules" BEFORE UPDATE ON "Person" FOR EACH ROW EXECUTE FUNCTION paideon_staff_person();

-- STA-05: no permissions beyond one's own information and the directory without
-- a school email.
CREATE FUNCTION paideon_staff_grant_email() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."removedAt" IS NULL AND NEW."scopeKind" <> 'OWN_RECORD' AND NEW."capability" <> 'staff.directory.view'
     AND EXISTS (SELECT 1 FROM "Person" p WHERE p."id" = NEW."personId" AND p."personType" <> 'STUDENT' AND p."schoolEmail" IS NULL) THEN
    PERFORM paideon_staff_refuse('Grant_staff_email', 'This person needs a school email');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Grant_staff_email" BEFORE INSERT ON "Grant" FOR EACH ROW EXECUTE FUNCTION paideon_staff_grant_email();

-- ───── Required details and consistency ─────
CREATE FUNCTION paideon_staff_missing(p_staff uuid) RETURNS text LANGUAGE sql STABLE AS $$
  SELECT concat_ws(', ',
    CASE WHEN p."nameWithInitials" IS NULL THEN 'nameWithInitials' END,
    CASE WHEN p."dateOfBirth" IS NULL THEN 'dateOfBirth' END,
    CASE WHEN p."gender" IS NULL THEN 'gender' END,
    CASE WHEN p."photoId" IS NULL THEN 'photo' END,
    CASE WHEN m."dateJoined" IS NULL THEN 'dateJoined' END,
    CASE WHEN m."employmentTypeId" IS NULL THEN 'employmentType' END,
    CASE WHEN m."phone" IS NULL THEN 'phone' END,
    CASE WHEN p."personType" = 'TEACHER' AND p."schoolEmail" IS NULL THEN 'schoolEmail' END)
  FROM "StaffMember" m JOIN "Person" p ON p."id" = m."personId" WHERE m."id" = p_staff
$$;

CREATE FUNCTION paideon_staff_check(p_staff uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE m "StaffMember"%ROWTYPE; missing text;
BEGIN
  SELECT * INTO m FROM "StaffMember" WHERE "id" = p_staff;
  IF NOT FOUND THEN RETURN; END IF;
  IF NOT EXISTS (SELECT 1 FROM "StaffEmployeeIdHistory" n WHERE n."staffMemberId" = m."id" AND n."to" IS NULL
                 AND lower(n."number") = lower(m."employeeId")) THEN
    PERFORM paideon_staff_refuse('StaffMember_number_history', 'The present employee ID is not in the ID history');
  END IF;
  IF (m."state" IS NOT DISTINCT FROM 'WAITING_FOR_APPROVAL')
     <> EXISTS (SELECT 1 FROM "StaffSubmission" u WHERE u."staffMemberId" = m."id" AND u."decision" = 'WAITING') THEN
    PERFORM paideon_staff_refuse('StaffMember_submission', 'A record waits for approval exactly while it has a waiting submission');
  END IF;
  IF m."state" = 'LEFT' AND NOT EXISTS (SELECT 1 FROM "StaffLeaving" l WHERE l."staffMemberId" = m."id" AND l."undoneAt" IS NULL) THEN
    PERFORM paideon_staff_refuse('StaffMember_leaving', 'A Left record has a leaving');
  END IF;
  IF COALESCE(m."state"::text, '') NOT IN ('DRAFT', 'WAITING_FOR_APPROVAL')
     AND EXISTS (SELECT 1 FROM "StaffReturn" r WHERE r."staffMemberId" = m."id" AND r."outcome" = 'OPEN') THEN
    PERFORM paideon_staff_refuse('StaffMember_return', 'An open return belongs to a draft or waiting record');
  END IF;
  IF m."state" IN ('WAITING_FOR_APPROVAL', 'ACTIVE') THEN
    missing := paideon_staff_missing(m."id");
    IF missing <> '' THEN
      PERFORM paideon_staff_refuse('StaffMember_required_details', 'Required details are missing: ' || missing);
    END IF;
  END IF;
END $$;

CREATE FUNCTION paideon_staff_check_member() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE m "StaffMember"%ROWTYPE; today date := paideon_staff_today();
BEGIN
  SELECT * INTO m FROM "StaffMember" WHERE "id" = NEW."id";
  IF NOT FOUND THEN RETURN NULL; END IF;
  PERFORM paideon_staff_check(m."id");
  IF TG_OP <> 'UPDATE' OR OLD."state" IS NOT DISTINCT FROM m."state" THEN RETURN NULL; END IF;

  IF OLD."state" = 'WAITING_FOR_APPROVAL' AND m."state" IN ('ACTIVE', 'DRAFT')
     AND (SELECT u."decision"::text FROM "StaffSubmission" u WHERE u."staffMemberId" = m."id" ORDER BY u."createdAt" DESC, u."id" DESC LIMIT 1)
         IS DISTINCT FROM (CASE m."state" WHEN 'ACTIVE' THEN 'APPROVED' ELSE 'REJECTED' END) THEN
    PERFORM paideon_staff_refuse('StaffMember_decision', 'The record changes state only with the decision on it');
  END IF;
  IF OLD."state" = 'WAITING_FOR_APPROVAL' AND m."state" = 'LEFT'
     AND (SELECT r."outcome"::text FROM "StaffReturn" r WHERE r."staffMemberId" = m."id" ORDER BY r."createdAt" DESC, r."id" DESC LIMIT 1)
         IS DISTINCT FROM 'CANCELLED' THEN
    PERFORM paideon_staff_refuse('StaffMember_decision', 'A waiting record leaves only by cancelling its return (STA-36)');
  END IF;
  -- Out of Left: a return, or an undo. Without a return, every leaving must be
  -- undone or be one the person already came back from.
  IF OLD."state" = 'LEFT'
     AND NOT (COALESCE(m."state"::text, '') IN ('DRAFT', 'WAITING_FOR_APPROVAL')
              AND EXISTS (SELECT 1 FROM "StaffReturn" r WHERE r."staffMemberId" = m."id" AND r."outcome" = 'OPEN'))
     AND EXISTS (SELECT 1 FROM "StaffLeaving" l WHERE l."staffMemberId" = m."id" AND l."undoneAt" IS NULL
                 AND NOT EXISTS (SELECT 1 FROM "StaffSubmission" u WHERE u."staffMemberId" = m."id"
                                 AND u."decision" = 'APPROVED' AND u."createdAt" > l."createdAt")) THEN
    PERFORM paideon_staff_refuse('StaffMember_leaving', 'A Left record changes only by an undo or a return');
  END IF;
  -- STA-34, STA-37, STA-38: the suspension caused by leaving.
  IF m."state" IN ('LEFT', 'ACTIVE') AND EXISTS (SELECT 1 FROM "Account" a WHERE a."schoolId" = m."schoolId" AND a."personId" = m."personId"
       AND a."leavingSuspended" <> (m."state" = 'LEFT')) THEN
    PERFORM paideon_staff_refuse('StaffMember_account_suspension', 'The account is suspended on leaving and restored when the record is Active');
  END IF;
  -- STA-34: assignments, permissions and leave not yet started end with the leaving.
  IF m."state" = 'LEFT' THEN
    IF EXISTS (SELECT 1 FROM (
         SELECT "staffMemberId", "startDate", "effectiveEndDate" FROM "ClassTeacherAssignment"
         UNION ALL SELECT "staffMemberId", "startDate", "effectiveEndDate" FROM "SubjectAssignment"
         UNION ALL SELECT "staffMemberId", "startDate", "effectiveEndDate" FROM "SectionHeadAssignment"
         UNION ALL SELECT "staffMemberId", "startDate", "effectiveEndDate" FROM "CoordinatorAssignment") a
       WHERE a."staffMemberId" = m."id" AND (a."effectiveEndDate" IS NULL
         OR (a."effectiveEndDate" > today AND a."effectiveEndDate" >= a."startDate"))) THEN
      PERFORM paideon_staff_refuse('StaffMember_left_assignments', 'Assignments end on leaving');
    END IF;
    IF EXISTS (SELECT 1 FROM "Grant" g WHERE g."personId" = m."personId" AND g."removedAt" IS NULL
               AND (g."endDate" IS NULL OR g."endDate" >= today)) THEN
      PERFORM paideon_staff_refuse('StaffMember_left_grants', 'Permissions end on leaving');
    END IF;
    IF EXISTS (SELECT 1 FROM "StaffLeaveRequest" q WHERE q."staffMemberId" = m."id" AND q."status" IN ('WAITING', 'APPROVED')
               AND q."firstDate" > today) THEN
      PERFORM paideon_staff_refuse('StaffMember_left_leave', 'Leave that has not started is cancelled on leaving');
    END IF;
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "StaffMember_consistent" AFTER INSERT OR UPDATE ON "StaffMember" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_staff_check_member();

CREATE FUNCTION paideon_staff_check_child() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN PERFORM paideon_staff_check(OLD."staffMemberId");
  ELSE PERFORM paideon_staff_check(NEW."staffMemberId");
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "StaffEmployeeIdHistory_member" AFTER INSERT OR UPDATE OR DELETE ON "StaffEmployeeIdHistory" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_staff_check_child();
CREATE CONSTRAINT TRIGGER "StaffSubmission_member" AFTER INSERT OR UPDATE ON "StaffSubmission" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_staff_check_child();
CREATE CONSTRAINT TRIGGER "StaffLeaving_member" AFTER INSERT OR UPDATE ON "StaffLeaving" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_staff_check_child();
CREATE CONSTRAINT TRIGGER "StaffReturn_member" AFTER INSERT OR UPDATE ON "StaffReturn" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_staff_check_child();

CREATE FUNCTION paideon_staff_check_person() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  PERFORM paideon_staff_check(m."id") FROM "StaffMember" m WHERE m."personId" = NEW."id";
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "Person_staff_complete" AFTER UPDATE ON "Person" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_staff_check_person();

-- ───── Employee IDs (STA-08) ─────
ALTER TABLE "StaffEmployeeIdHistory" ADD CONSTRAINT "StaffEmployeeIdHistory_number" CHECK ("number" <> '' AND "number" = btrim("number"));
ALTER TABLE "StaffEmployeeIdHistory" ADD CONSTRAINT "StaffEmployeeIdHistory_dates" CHECK ("to" IS NULL OR "to" >= "from");
ALTER TABLE "StaffEmployeeIdHistory" ADD CONSTRAINT "StaffEmployeeIdHistory_one_person" EXCLUDE USING gist
  ("schoolId" WITH =, lower("number") WITH =, "staffMemberId" WITH <>);
CREATE UNIQUE INDEX "StaffEmployeeIdHistory_one_present" ON "StaffEmployeeIdHistory"("staffMemberId") WHERE "to" IS NULL;

-- ───── Rows of one staff record ─────
-- Arguments: 'locked' refuses changes while the record waits for approval.
-- Own record: whoever the row says wrote it is not the person it is about.
CREATE FUNCTION paideon_staff_record_row() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb; staff uuid; writer uuid;
BEGIN
  r := CASE WHEN TG_OP = 'DELETE' THEN to_jsonb(OLD) ELSE to_jsonb(NEW) END;
  staff := (r ->> 'staffMemberId')::uuid;
  IF NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = (r ->> 'schoolId')::uuid) THEN
    IF TG_OP = 'DELETE' THEN RETURN OLD; END IF;
    RETURN NEW;
  END IF;
  IF TG_OP <> 'DELETE' THEN
    writer := (r ->> CASE WHEN TG_OP = 'INSERT' THEN 'createdById' ELSE 'updatedById' END)::uuid;
    IF paideon_staff_is_own(writer, staff) THEN
      PERFORM paideon_staff_refuse('StaffMember_own_record', 'Nobody changes their own staff record');
    END IF;
  END IF;
  IF TG_NARGS > 0 AND EXISTS (SELECT 1 FROM "StaffMember" m WHERE m."id" = staff AND m."state" = 'WAITING_FOR_APPROVAL') THEN
    PERFORM paideon_staff_refuse('StaffMember_waiting_locked', 'A record waiting for approval cannot be edited');
  END IF;
  IF TG_OP = 'DELETE' THEN RETURN OLD; END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffEmployeeIdHistory_record" BEFORE INSERT OR UPDATE OR DELETE ON "StaffEmployeeIdHistory" FOR EACH ROW EXECUTE FUNCTION paideon_staff_record_row('locked');
CREATE TRIGGER "StaffQualification_record" BEFORE INSERT OR UPDATE OR DELETE ON "StaffQualification" FOR EACH ROW EXECUTE FUNCTION paideon_staff_record_row('locked');
CREATE TRIGGER "StaffTypeChange_record" BEFORE INSERT ON "StaffTypeChange" FOR EACH ROW EXECUTE FUNCTION paideon_staff_record_row('locked');
CREATE TRIGGER "StaffDocument_record" BEFORE INSERT OR UPDATE OR DELETE ON "StaffDocument" FOR EACH ROW EXECUTE FUNCTION paideon_staff_record_row();
CREATE TRIGGER "StaffDocumentDeletion_record" BEFORE INSERT ON "StaffDocumentDeletion" FOR EACH ROW EXECUTE FUNCTION paideon_staff_record_row();

-- Rows that leave only with a discarded record or a deleted school.
CREATE FUNCTION paideon_staff_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' AND (
       NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId")
       OR NOT EXISTS (SELECT 1 FROM "StaffMember" WHERE "id" = OLD."staffMemberId")) THEN
    RETURN OLD;
  END IF;
  PERFORM paideon_staff_refuse('Staff_history_kept', TG_TABLE_NAME || ' rows are kept');
  RETURN NULL;
END $$;
CREATE TRIGGER "StaffTypeChange_kept" BEFORE UPDATE OR DELETE ON "StaffTypeChange" FOR EACH ROW EXECUTE FUNCTION paideon_staff_kept();
CREATE TRIGGER "StaffDocumentDeletion_kept" BEFORE UPDATE OR DELETE ON "StaffDocumentDeletion" FOR EACH ROW EXECUTE FUNCTION paideon_staff_kept();
CREATE TRIGGER "StaffSubmission_kept" BEFORE DELETE ON "StaffSubmission" FOR EACH ROW EXECUTE FUNCTION paideon_staff_kept();
CREATE TRIGGER "StaffChangeRequest_kept" BEFORE DELETE ON "StaffChangeRequest" FOR EACH ROW EXECUTE FUNCTION paideon_staff_kept();
CREATE TRIGGER "StaffLeaving_kept" BEFORE DELETE ON "StaffLeaving" FOR EACH ROW EXECUTE FUNCTION paideon_staff_kept();
CREATE TRIGGER "StaffReturn_kept" BEFORE DELETE ON "StaffReturn" FOR EACH ROW EXECUTE FUNCTION paideon_staff_kept();

ALTER TABLE "StaffTypeChange" ADD CONSTRAINT "StaffTypeChange_types" CHECK (
  "from" <> "to" AND "from" <> 'STUDENT' AND "to" <> 'STUDENT' AND btrim("reason") <> '');

-- ───── Qualifications, documents and lists (STA-11, STA-23, STA-25) ─────
ALTER TABLE "StaffQualification" ADD CONSTRAINT "StaffQualification_details" CHECK (
  btrim("name") <> '' AND btrim("institution") <> '' AND "year" BETWEEN 1900 AND 2200);
ALTER TABLE "StaffQualification" ADD CONSTRAINT "StaffQualification_removed" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));
ALTER TABLE "StaffDocument" ADD CONSTRAINT "StaffDocument_removed" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));

-- A qualification, document or note file is a PDF or image of up to 10 MB.
CREATE FUNCTION paideon_staff_file() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."fileId" IS NOT NULL AND (TG_OP = 'INSERT' OR NEW."fileId" IS DISTINCT FROM OLD."fileId")
     AND NOT EXISTS (SELECT 1 FROM "StoredFile" f WHERE f."id" = NEW."fileId" AND f."schoolId" = NEW."schoolId"
       AND f."contentType" IN ('application/pdf', 'image/jpeg', 'image/png') AND f."sizeBytes" <= 10485760) THEN
    PERFORM paideon_staff_refuse('Staff_file', 'A file is a PDF or image of up to 10 MB');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffQualification_file" BEFORE INSERT OR UPDATE ON "StaffQualification" FOR EACH ROW EXECUTE FUNCTION paideon_staff_file();
CREATE TRIGGER "StaffDocument_file" BEFORE INSERT OR UPDATE ON "StaffDocument" FOR EACH ROW EXECUTE FUNCTION paideon_staff_file();
CREATE TRIGGER "StaffPerformanceNote_file" BEFORE INSERT OR UPDATE ON "StaffPerformanceNote" FOR EACH ROW EXECUTE FUNCTION paideon_staff_file();

CREATE FUNCTION paideon_staff_removal() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."removedAt" IS NOT NULL OR NEW."staffMemberId" <> OLD."staffMemberId" THEN
    PERFORM paideon_staff_refuse('Staff_removed_kept', 'A removed entry stays as it is');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffQualification_removal" BEFORE UPDATE ON "StaffQualification" FOR EACH ROW EXECUTE FUNCTION paideon_staff_removal();
CREATE TRIGGER "StaffDocument_removal" BEFORE UPDATE ON "StaffDocument" FOR EACH ROW EXECUTE FUNCTION paideon_staff_removal();

CREATE FUNCTION paideon_staff_document_type() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF (TG_OP = 'INSERT' OR NEW."typeId" <> OLD."typeId")
     AND EXISTS (SELECT 1 FROM "StaffDocumentType" t WHERE t."id" = NEW."typeId" AND t."archived") THEN
    PERFORM paideon_staff_refuse('StaffDocument_type', 'An archived document type cannot be chosen');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffDocument_type" BEFORE INSERT OR UPDATE ON "StaffDocument" FOR EACH ROW EXECUTE FUNCTION paideon_staff_document_type();

ALTER TABLE "StaffEmploymentType" ADD CONSTRAINT "StaffEmploymentType_name_set" CHECK (btrim("name") <> '');
ALTER TABLE "StaffDocumentType" ADD CONSTRAINT "StaffDocumentType_name_set" CHECK (btrim("name") <> '');
CREATE UNIQUE INDEX "StaffEmploymentType_name" ON "StaffEmploymentType"("schoolId", lower("name"));
CREATE UNIQUE INDEX "StaffDocumentType_name" ON "StaffDocumentType"("schoolId", lower("name"));

-- ───── Submissions and change requests (STA-15, STA-18) ─────
ALTER TABLE "StaffSubmission" ADD CONSTRAINT "StaffSubmission_decided" CHECK (
  ("decision" = 'WAITING') = ("decidedById" IS NULL) AND ("decidedById" IS NULL) = ("decidedAt" IS NULL));
ALTER TABLE "StaffSubmission" ADD CONSTRAINT "StaffSubmission_reason" CHECK ("decision" <> 'REJECTED' OR COALESCE(btrim("reason"), '') <> '');
CREATE UNIQUE INDEX "StaffSubmission_one_waiting" ON "StaffSubmission"("staffMemberId") WHERE "decision" = 'WAITING';

CREATE FUNCTION paideon_staff_submission() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW."decision" <> 'WAITING' THEN
      PERFORM paideon_staff_refuse('StaffSubmission_fixed', 'A submission starts waiting');
    END IF;
    IF paideon_staff_is_own(NEW."submittedById", NEW."staffMemberId") THEN
      PERFORM paideon_staff_refuse('StaffMember_own_record', 'Nobody changes their own staff record');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."decision" <> 'WAITING' OR NEW."staffMemberId" <> OLD."staffMemberId" OR NEW."submittedById" <> OLD."submittedById" THEN
    PERFORM paideon_staff_refuse('StaffSubmission_fixed', 'A decided submission cannot be changed');
  END IF;
  IF NEW."decidedById" IS NOT NULL AND paideon_staff_is_own(NEW."decidedById", NEW."staffMemberId") THEN
    PERFORM paideon_staff_refuse('StaffMember_own_record', 'Nobody decides on their own record');
  END IF;
  IF NEW."decision" = 'APPROVED' THEN
    IF EXISTS (SELECT 1 FROM "StaffEditor" e WHERE e."staffMemberId" = NEW."staffMemberId" AND e."accountId" = NEW."decidedById")
       OR EXISTS (SELECT 1 FROM "StaffMember" m WHERE m."id" = NEW."staffMemberId" AND m."createdById" = NEW."decidedById"
            AND NOT EXISTS (SELECT 1 FROM "StaffSubmission" u WHERE u."staffMemberId" = m."id" AND u."decision" = 'APPROVED' AND u."id" <> NEW."id")) THEN
      PERFORM paideon_staff_refuse('StaffSubmission_own_approval', 'Nobody approves a record they entered');
    END IF;
    DELETE FROM "StaffEditor" WHERE "staffMemberId" = NEW."staffMemberId";
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffSubmission_rules" BEFORE INSERT OR UPDATE ON "StaffSubmission" FOR EACH ROW EXECUTE FUNCTION paideon_staff_submission();

ALTER TABLE "StaffChangeRequest" ADD CONSTRAINT "StaffChangeRequest_changes" CHECK (jsonb_typeof("changes") = 'object' AND "changes" <> '{}'::jsonb);
ALTER TABLE "StaffChangeRequest" ADD CONSTRAINT "StaffChangeRequest_decided" CHECK (
  ("status" IN ('APPROVED', 'REJECTED')) = ("decidedById" IS NOT NULL) AND ("decidedById" IS NULL) = ("decidedAt" IS NULL));
ALTER TABLE "StaffChangeRequest" ADD CONSTRAINT "StaffChangeRequest_reason" CHECK ("status" <> 'REJECTED' OR COALESCE(btrim("reason"), '') <> '');

CREATE FUNCTION paideon_staff_change_request() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW."status" <> 'WAITING' OR NOT EXISTS (SELECT 1 FROM "StaffMember" m WHERE m."id" = NEW."staffMemberId"
         AND m."everApproved" AND m."state" IN ('ACTIVE', 'LEFT') AND m."version" = NEW."baseVersion") THEN
      PERFORM paideon_staff_refuse('StaffChangeRequest_base', 'A change is proposed for an approved record, as it is now');
    END IF;
    IF paideon_staff_is_own(NEW."requestedById", NEW."staffMemberId") THEN
      PERFORM paideon_staff_refuse('StaffMember_own_record', 'Nobody changes their own staff record');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."status" <> 'WAITING' OR NEW."staffMemberId" <> OLD."staffMemberId" OR NEW."changes" <> OLD."changes"
     OR NEW."baseVersion" <> OLD."baseVersion" OR NEW."requestedById" <> OLD."requestedById" THEN
    PERFORM paideon_staff_refuse('StaffChangeRequest_fixed', 'A change request is only decided');
  END IF;
  IF NEW."decidedById" IS NOT NULL AND paideon_staff_is_own(NEW."decidedById", NEW."staffMemberId") THEN
    PERFORM paideon_staff_refuse('StaffMember_own_record', 'Nobody decides on their own record');
  END IF;
  IF NEW."status" = 'APPROVED' THEN
    IF NEW."decidedById" = NEW."requestedById" THEN
      PERFORM paideon_staff_refuse('StaffChangeRequest_own_approval', 'Nobody approves their own change');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM "StaffMember" m WHERE m."id" = NEW."staffMemberId" AND m."version" = NEW."baseVersion") THEN
      PERFORM paideon_staff_refuse('StaffChangeRequest_out_of_date', 'The record has changed since the change was proposed');
    END IF;
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffChangeRequest_rules" BEFORE INSERT OR UPDATE ON "StaffChangeRequest" FOR EACH ROW EXECUTE FUNCTION paideon_staff_change_request();

ALTER TABLE "StaffImport" ADD CONSTRAINT "StaffImport_confirmed" CHECK (
  ("status" = 'CONFIRMED') = ("confirmedById" IS NOT NULL) AND ("confirmedById" IS NULL) = ("confirmedAt" IS NULL));
ALTER TABLE "StaffImportItem" ADD CONSTRAINT "StaffImportItem_position" CHECK ("position" >= 1);

-- ───── Assignments (STA-40 to STA-46, STA-68) ─────
CREATE FUNCTION paideon_staff_assignment() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE year_end date; class_id uuid; k text;
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN RETURN OLD; END IF;
    PERFORM paideon_staff_refuse('Staff_assignment_kept', 'An assignment is ended, not deleted');
  END IF;
  IF TG_OP = 'INSERT' THEN
    IF NOT EXISTS (SELECT 1 FROM "StaffMember" m WHERE m."id" = NEW."staffMemberId" AND m."state" = 'ACTIVE') THEN
      PERFORM paideon_staff_refuse('Staff_assignment_active', 'Only an Active person is assigned');
    END IF;
    IF TG_TABLE_NAME = 'SectionHeadAssignment' THEN
      IF NOT EXISTS (SELECT 1 FROM "StaffMember" m JOIN "Person" p ON p."id" = m."personId"
                     WHERE m."id" = NEW."staffMemberId" AND p."schoolEmail" IS NOT NULL) THEN
        PERFORM paideon_staff_refuse('Staff_assignment_email', 'A section head needs a school email');
      END IF;
    ELSIF NOT EXISTS (SELECT 1 FROM "StaffMember" m JOIN "Person" p ON p."id" = m."personId"
                      WHERE m."id" = NEW."staffMemberId" AND p."personType" = 'TEACHER') THEN
      PERFORM paideon_staff_refuse('Staff_assignment_teacher', 'Only a teacher can hold this assignment');
    END IF;
    IF paideon_staff_is_own(NEW."createdById", NEW."staffMemberId") THEN
      PERFORM paideon_staff_refuse('Staff_assignment_own', 'Nobody gives themselves an assignment');
    END IF;
  ELSE
    FOREACH k IN ARRAY ARRAY['staffMemberId', 'classId', 'subjectId', 'sectionId', 'startDate'] LOOP
      IF to_jsonb(NEW) -> k IS DISTINCT FROM to_jsonb(OLD) -> k THEN
        PERFORM paideon_staff_refuse('Staff_assignment_fixed', 'End the assignment and make a new one');
      END IF;
    END LOOP;
    IF OLD."endDate" IS NOT NULL AND (NEW."endDate" IS NULL OR NEW."endDate" > OLD."endDate")
       AND paideon_staff_is_own(NEW."updatedById", NEW."staffMemberId") THEN
      PERFORM paideon_staff_refuse('Staff_assignment_own', 'Nobody gives themselves an assignment');
    END IF;
  END IF;

  class_id := (to_jsonb(NEW) ->> 'classId')::uuid;
  IF class_id IS NULL THEN
    NEW."effectiveEndDate" := NEW."endDate";
  ELSE
    SELECT y."endDate" INTO year_end FROM "SchoolClass" c JOIN "AcademicYear" y ON y."id" = c."academicYearId" WHERE c."id" = class_id;
    IF (TG_OP = 'INSERT' AND NEW."startDate" > year_end)
       OR ((TG_OP = 'INSERT' OR NEW."endDate" IS DISTINCT FROM OLD."endDate") AND NEW."endDate" > year_end) THEN
      PERFORM paideon_staff_refuse('Staff_assignment_year', 'An assignment ends no later than the academic year of its class');
    END IF;
    NEW."effectiveEndDate" := GREATEST(LEAST(NEW."endDate", year_end), NEW."startDate" - 1);
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "ClassTeacherAssignment_rules" BEFORE INSERT OR UPDATE OR DELETE ON "ClassTeacherAssignment" FOR EACH ROW EXECUTE FUNCTION paideon_staff_assignment();
CREATE TRIGGER "SubjectAssignment_rules" BEFORE INSERT OR UPDATE OR DELETE ON "SubjectAssignment" FOR EACH ROW EXECUTE FUNCTION paideon_staff_assignment();
CREATE TRIGGER "SectionHeadAssignment_rules" BEFORE INSERT OR UPDATE OR DELETE ON "SectionHeadAssignment" FOR EACH ROW EXECUTE FUNCTION paideon_staff_assignment();
CREATE TRIGGER "CoordinatorAssignment_rules" BEFORE INSERT OR UPDATE OR DELETE ON "CoordinatorAssignment" FOR EACH ROW EXECUTE FUNCTION paideon_staff_assignment();

ALTER TABLE "ClassTeacherAssignment" ADD CONSTRAINT "ClassTeacherAssignment_dates" CHECK ("endDate" IS NULL OR "endDate" >= "startDate" - 1);
ALTER TABLE "SubjectAssignment" ADD CONSTRAINT "SubjectAssignment_dates" CHECK ("endDate" IS NULL OR "endDate" >= "startDate" - 1);
ALTER TABLE "SectionHeadAssignment" ADD CONSTRAINT "SectionHeadAssignment_dates" CHECK ("endDate" IS NULL OR "endDate" >= "startDate" - 1);
ALTER TABLE "CoordinatorAssignment" ADD CONSTRAINT "CoordinatorAssignment_dates" CHECK ("endDate" IS NULL OR "endDate" >= "startDate" - 1);

ALTER TABLE "ClassTeacherAssignment" ADD CONSTRAINT "ClassTeacherAssignment_one_per_class" EXCLUDE USING gist
  ("classId" WITH =, daterange("startDate", "effectiveEndDate" + 1) WITH &&);
ALTER TABLE "ClassTeacherAssignment" ADD CONSTRAINT "ClassTeacherAssignment_one_per_teacher" EXCLUDE USING gist
  ("staffMemberId" WITH =, daterange("startDate", "effectiveEndDate" + 1) WITH &&);
ALTER TABLE "SubjectAssignment" ADD CONSTRAINT "SubjectAssignment_no_overlap" EXCLUDE USING gist
  ("staffMemberId" WITH =, "classId" WITH =, "subjectId" WITH =, daterange("startDate", "effectiveEndDate" + 1) WITH &&);
ALTER TABLE "SectionHeadAssignment" ADD CONSTRAINT "SectionHeadAssignment_one_per_section" EXCLUDE USING gist
  ("sectionId" WITH =, daterange("startDate", "effectiveEndDate" + 1) WITH &&);

-- A change of a year's end moves the effective end of its class assignments.
CREATE FUNCTION paideon_staff_year_changed() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  UPDATE "ClassTeacherAssignment" a SET "effectiveEndDate" = a."effectiveEndDate"
    FROM "SchoolClass" c WHERE c."id" = a."classId" AND c."academicYearId" = NEW."id";
  UPDATE "SubjectAssignment" a SET "effectiveEndDate" = a."effectiveEndDate"
    FROM "SchoolClass" c WHERE c."id" = a."classId" AND c."academicYearId" = NEW."id";
  RETURN NULL;
END $$;
CREATE TRIGGER "AcademicYear_staff_assignments" AFTER UPDATE OF "endDate" ON "AcademicYear" FOR EACH ROW EXECUTE FUNCTION paideon_staff_year_changed();

-- A teacher coordinates a subject and grade once at a time (no grades = all).
CREATE FUNCTION paideon_staff_coordinator_overlap() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE a "CoordinatorAssignment"%ROWTYPE;
BEGIN
  SELECT * INTO a FROM "CoordinatorAssignment"
    WHERE "id" = (to_jsonb(NEW) ->> CASE WHEN TG_TABLE_NAME = 'CoordinatorAssignment' THEN 'id' ELSE 'assignmentId' END)::uuid;
  IF NOT FOUND THEN RETURN NULL; END IF;
  PERFORM pg_advisory_xact_lock(hashtextextended(a."staffMemberId"::text || a."subjectId"::text, 0));
  IF EXISTS (
    SELECT 1 FROM "CoordinatorAssignment" o
    WHERE o."id" <> a."id" AND o."staffMemberId" = a."staffMemberId" AND o."subjectId" = a."subjectId"
      AND daterange(o."startDate", o."effectiveEndDate" + 1) && daterange(a."startDate", a."effectiveEndDate" + 1)
      AND (NOT EXISTS (SELECT 1 FROM "CoordinatorAssignmentGrade" g WHERE g."assignmentId" = a."id")
        OR NOT EXISTS (SELECT 1 FROM "CoordinatorAssignmentGrade" g WHERE g."assignmentId" = o."id")
        OR EXISTS (SELECT 1 FROM "CoordinatorAssignmentGrade" g JOIN "CoordinatorAssignmentGrade" h ON h."gradeId" = g."gradeId"
                   WHERE g."assignmentId" = a."id" AND h."assignmentId" = o."id"))) THEN
    PERFORM paideon_staff_refuse('CoordinatorAssignment_no_overlap', 'The teacher already coordinates this subject and grade');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "CoordinatorAssignment_no_overlap" AFTER INSERT OR UPDATE ON "CoordinatorAssignment" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_staff_coordinator_overlap();
CREATE CONSTRAINT TRIGGER "CoordinatorAssignmentGrade_no_overlap" AFTER INSERT ON "CoordinatorAssignmentGrade" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_staff_coordinator_overlap();

CREATE FUNCTION paideon_staff_coordinator_grade() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NOT EXISTS (SELECT 1 FROM "SubjectGrade" sg JOIN "CoordinatorAssignment" a ON a."subjectId" = sg."subjectId"
                   WHERE a."id" = NEW."assignmentId" AND sg."gradeId" = NEW."gradeId") THEN
      PERFORM paideon_staff_refuse('CoordinatorAssignmentGrade_offered', 'The grade does not offer the subject');
    END IF;
    RETURN NEW;
  END IF;
  IF TG_OP = 'DELETE' AND NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN RETURN OLD; END IF;
  PERFORM paideon_staff_refuse('Staff_assignment_fixed', 'End the assignment and make a new one');
  RETURN NULL;
END $$;
CREATE TRIGGER "CoordinatorAssignmentGrade_rules" BEFORE INSERT OR UPDATE OR DELETE ON "CoordinatorAssignmentGrade" FOR EACH ROW EXECUTE FUNCTION paideon_staff_coordinator_grade();

-- ───── Attendance (STA-48, STA-49) ─────
ALTER TABLE "StaffAttendanceDay" ADD CONSTRAINT "StaffAttendanceDay_times" CHECK ("departureTime" >= "arrivalTime");

CREATE FUNCTION paideon_staff_attendance() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN RETURN OLD; END IF;
    PERFORM paideon_staff_refuse('Staff_history_kept', 'Attendance marks are corrected, not deleted');
  END IF;
  IF NEW."date" > paideon_staff_today() THEN
    PERFORM paideon_staff_refuse('StaffAttendanceDay_date', 'The date is in the future');
  END IF;
  IF paideon_staff_is_own(CASE WHEN TG_OP = 'INSERT' THEN NEW."createdById" ELSE NEW."updatedById" END, NEW."staffMemberId") THEN
    PERFORM paideon_staff_refuse('StaffAttendanceDay_own', 'Nobody marks their own attendance');
  END IF;
  IF TG_OP = 'UPDATE' THEN
    IF NEW."staffMemberId" <> OLD."staffMemberId" OR NEW."date" <> OLD."date" THEN
      PERFORM paideon_staff_refuse('Staff_history_kept', 'A mark stays with its person and date');
    END IF;
  ELSIF NOT EXISTS (SELECT 1 FROM "StaffMember" m WHERE m."id" = NEW."staffMemberId" AND (m."state" = 'ACTIVE'
          OR (m."everApproved" AND EXISTS (SELECT 1 FROM "StaffLeaving" l WHERE l."staffMemberId" = m."id"
                AND l."undoneAt" IS NULL AND l."date" >= NEW."date")))) THEN
    PERFORM paideon_staff_refuse('StaffAttendanceDay_active', 'Attendance is marked for Active people');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffAttendanceDay_rules" BEFORE INSERT OR UPDATE OR DELETE ON "StaffAttendanceDay" FOR EACH ROW EXECUTE FUNCTION paideon_staff_attendance();

-- ───── Leave (STA-50 to STA-58) ─────
ALTER TABLE "StaffLeaveType" ADD CONSTRAINT "StaffLeaveType_values" CHECK (
  btrim("name") <> '' AND ("yearlyAllowance" IS NULL OR ("yearlyAllowance" >= 0 AND "yearlyAllowance" * 2 = trunc("yearlyAllowance" * 2))));
-- STA-51.
ALTER TABLE "StaffLeaveType" ADD CONSTRAINT "StaffLeaveType_medical" CHECK (NOT ("medical" AND "asksReason"));
CREATE UNIQUE INDEX "StaffLeaveType_name" ON "StaffLeaveType"("schoolId", lower("name"));

ALTER TABLE "StaffLeaveRequest" ADD CONSTRAINT "StaffLeaveRequest_dates" CHECK ("lastDate" >= "firstDate");
ALTER TABLE "StaffLeaveRequest" ADD CONSTRAINT "StaffLeaveRequest_half_day" CHECK ("portion" = 'FULL_DAYS' OR "firstDate" = "lastDate");
ALTER TABLE "StaffLeaveRequest" ADD CONSTRAINT "StaffLeaveRequest_decided" CHECK (
  ("decidedById" IS NULL) = ("decidedAt" IS NULL)
  AND ("status" <> 'WAITING' OR "decidedById" IS NULL)
  AND ("status" NOT IN ('APPROVED', 'REJECTED') OR "decidedById" IS NOT NULL));
ALTER TABLE "StaffLeaveRequest" ADD CONSTRAINT "StaffLeaveRequest_reason" CHECK ("status" <> 'REJECTED' OR COALESCE(btrim("decisionReason"), '') <> '');
-- STA-57, counted in half days, so a morning and an afternoon do not overlap.
ALTER TABLE "StaffLeaveRequest" ADD CONSTRAINT "StaffLeaveRequest_no_overlap" EXCLUDE USING gist (
  "staffMemberId" WITH =,
  int4range(("firstDate" - DATE '2000-01-01') * 2 + CASE WHEN "portion" = 'AFTERNOON' THEN 1 ELSE 0 END,
            ("lastDate" - DATE '2000-01-01') * 2 + CASE WHEN "portion" = 'MORNING' THEN 1 ELSE 2 END) WITH &&
) WHERE ("status" IN ('WAITING', 'APPROVED'));

CREATE FUNCTION paideon_staff_leave() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE t "StaffLeaveType"%ROWTYPE; moved boolean;
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN RETURN OLD; END IF;
    PERFORM paideon_staff_refuse('Staff_history_kept', 'A leave request is cancelled, not deleted');
  END IF;
  IF TG_OP = 'INSERT' THEN
    SELECT * INTO t FROM "StaffLeaveType" WHERE "id" = NEW."typeId";
    IF NEW."status" <> 'WAITING' THEN
      PERFORM paideon_staff_refuse('StaffLeaveRequest_state', 'A request waits for a decision');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM "StaffMember" m WHERE m."id" = NEW."staffMemberId" AND m."state" = 'ACTIVE') THEN
      PERFORM paideon_staff_refuse('StaffLeaveRequest_active', 'Leave is for Active people');
    END IF;
    IF t."archived" THEN
      PERFORM paideon_staff_refuse('StaffLeaveRequest_type', 'An archived leave type cannot be chosen');
    END IF;
    IF (t."asksReason" AND COALESCE(btrim(NEW."reason"), '') = '') OR (t."medical" AND NEW."reason" IS NOT NULL) THEN
      PERFORM paideon_staff_refuse('StaffLeaveRequest_type_reason', 'A reason is given when the type asks, and never for medical leave');
    END IF;
    RETURN NEW;
  END IF;
  moved := (NEW."firstDate", NEW."lastDate", NEW."portion") IS DISTINCT FROM (OLD."firstDate", OLD."lastDate", OLD."portion");
  IF NEW."staffMemberId" <> OLD."staffMemberId" OR NEW."typeId" <> OLD."typeId" OR NEW."reason" IS DISTINCT FROM OLD."reason"
     OR OLD."status" IN ('REJECTED', 'CANCELLED')
     OR (NEW."status" <> OLD."status" AND (OLD."status"::text, NEW."status"::text) NOT IN
          (('WAITING', 'APPROVED'), ('WAITING', 'REJECTED'), ('WAITING', 'CANCELLED'), ('APPROVED', 'CANCELLED')))
     OR (moved AND NOT (OLD."status" = 'APPROVED' AND NEW."status" = 'APPROVED'))
     OR (OLD."decidedById" IS NOT NULL AND (NEW."decidedById", NEW."decidedAt", NEW."decisionReason")
          IS DISTINCT FROM (OLD."decidedById", OLD."decidedAt", OLD."decisionReason")) THEN
    PERFORM paideon_staff_refuse('StaffLeaveRequest_state', 'The request cannot be changed in this way');
  END IF;
  IF (NEW."status" IN ('APPROVED', 'REJECTED') AND OLD."status" = 'WAITING' AND paideon_staff_is_own(NEW."decidedById", NEW."staffMemberId"))
     OR (moved AND paideon_staff_is_own(NEW."updatedById", NEW."staffMemberId"))
     -- STA-56: once started it needs an approver, who cannot act on their own.
     OR (OLD."status" = 'APPROVED' AND NEW."status" = 'CANCELLED' AND OLD."firstDate" <= paideon_staff_today()
         AND paideon_staff_is_own(NEW."updatedById", NEW."staffMemberId")) THEN
    PERFORM paideon_staff_refuse('StaffLeaveRequest_own', 'Nobody decides their own leave');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffLeaveRequest_rules" BEFORE INSERT OR UPDATE OR DELETE ON "StaffLeaveRequest" FOR EACH ROW EXECUTE FUNCTION paideon_staff_leave();

ALTER TABLE "StaffLeaveChange" ADD CONSTRAINT "StaffLeaveChange_dates" CHECK (
  CASE "kind" WHEN 'DATES_CHANGED'
    THEN num_nonnulls("newFirstDate", "newLastDate", "newPortion") = 3 AND COALESCE(btrim("reason"), '') <> ''
    ELSE num_nonnulls("newFirstDate", "newLastDate", "newPortion") = 0 END);

CREATE FUNCTION paideon_staff_school_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' AND NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN RETURN OLD; END IF;
  PERFORM paideon_staff_refuse('Staff_history_kept', TG_TABLE_NAME || ' rows are kept');
  RETURN NULL;
END $$;
CREATE TRIGGER "StaffLeaveChange_kept" BEFORE UPDATE OR DELETE ON "StaffLeaveChange" FOR EACH ROW EXECUTE FUNCTION paideon_staff_school_kept();

-- ───── Leaving and returning ─────
ALTER TABLE "StaffLeaving" ADD CONSTRAINT "StaffLeaving_reason" CHECK (btrim("reason") <> '');
ALTER TABLE "StaffLeaving" ADD CONSTRAINT "StaffLeaving_date" CHECK ("date" <= (now() AT TIME ZONE 'Asia/Colombo')::date);
ALTER TABLE "StaffLeaving" ADD CONSTRAINT "StaffLeaving_undone" CHECK (
  ("undoneAt" IS NULL) = ("undoneById" IS NULL)
  AND CASE WHEN "undoneAt" IS NULL THEN "undoReason" IS NULL ELSE COALESCE(btrim("undoReason"), '') <> '' END);

CREATE FUNCTION paideon_staff_leaving() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE ignored text[] := ARRAY['undoneAt', 'undoneById', 'undoReason', 'updatedAt', 'updatedById'];
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF paideon_staff_is_own(NEW."createdById", NEW."staffMemberId") THEN
      PERFORM paideon_staff_refuse('StaffMember_own_record', 'Nobody records their own leaving');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."undoneAt" IS NOT NULL OR (to_jsonb(NEW) - ignored) <> (to_jsonb(OLD) - ignored) THEN
    PERFORM paideon_staff_refuse('StaffLeaving_fixed', 'A leaving stays in the history; it is only marked undone, once');
  END IF;
  IF paideon_staff_is_own(NEW."undoneById", NEW."staffMemberId") THEN
    PERFORM paideon_staff_refuse('StaffMember_own_record', 'Nobody undoes their own leaving');
  END IF;
  -- "The record is not Left": only the leaving that made it Left is undone. Mark
  -- it undone first, then set the state back and reopen a return it had ended.
  IF NEW."undoneAt" IS NOT NULL AND (
       NOT EXISTS (SELECT 1 FROM "StaffMember" m WHERE m."id" = OLD."staffMemberId" AND m."state" = 'LEFT')
       OR EXISTS (SELECT 1 FROM "StaffLeaving" l WHERE l."staffMemberId" = OLD."staffMemberId" AND l."undoneAt" IS NULL AND l."createdAt" > OLD."createdAt")) THEN
    PERFORM paideon_staff_refuse('StaffMember_leaving_undo', 'Only the leaving that made the record Left is undone');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffLeaving_fixed" BEFORE INSERT OR UPDATE ON "StaffLeaving" FOR EACH ROW EXECUTE FUNCTION paideon_staff_leaving();

-- STA-37: the record returns to what it was before the leaving.
CREATE FUNCTION paideon_staff_undone() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."undoneAt" IS NULL AND NEW."undoneAt" IS NOT NULL
     AND EXISTS (SELECT 1 FROM "StaffMember" m WHERE m."id" = NEW."staffMemberId"
                 AND m."state"::text IS DISTINCT FROM NULLIF(NEW."fromState"::text, 'SHORT_BORROWER_RECORD')) THEN
    PERFORM paideon_staff_refuse('StaffMember_leaving_undo', 'Undoing a leaving returns the record to what it was before');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "StaffLeaving_undo" AFTER UPDATE ON "StaffLeaving" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_staff_undone();

ALTER TABLE "StaffReturn" ADD CONSTRAINT "StaffReturn_ended" CHECK (
  ("outcome" = 'OPEN') = ("endedAt" IS NULL) AND ("endedAt" IS NULL) = ("endedById" IS NULL));
CREATE UNIQUE INDEX "StaffReturn_one_open" ON "StaffReturn"("staffMemberId") WHERE "outcome" = 'OPEN';

CREATE FUNCTION paideon_staff_return() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  -- A return ended by a leaving opens again when that leaving is undone.
  IF (OLD."outcome" <> 'OPEN' AND NOT (OLD."outcome" = 'ENDED_BY_LEAVING' AND NEW."outcome" = 'OPEN'))
     OR NEW."staffMemberId" <> OLD."staffMemberId" OR NEW."before" <> OLD."before"
     OR NEW."newEmployeeId" IS DISTINCT FROM OLD."newEmployeeId" THEN
    PERFORM paideon_staff_refuse('StaffReturn_fixed', 'A return is only closed, once');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffReturn_fixed" BEFORE UPDATE ON "StaffReturn" FOR EACH ROW EXECUTE FUNCTION paideon_staff_return();

-- ───── Performance notes (STA-60 to STA-62) ─────
ALTER TABLE "StaffPerformanceNote" ADD CONSTRAINT "StaffPerformanceNote_title" CHECK (btrim("title") <> '');

CREATE FUNCTION paideon_staff_note() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN RETURN OLD; END IF;
    PERFORM paideon_staff_refuse('Staff_history_kept', 'Performance notes are never deleted');
  END IF;
  IF paideon_staff_is_own(CASE WHEN TG_OP = 'INSERT' THEN NEW."createdById" ELSE NEW."updatedById" END, NEW."staffMemberId") THEN
    PERFORM paideon_staff_refuse('StaffPerformanceNote_own', 'Nobody writes performance notes about themselves');
  END IF;
  IF TG_OP = 'UPDATE' THEN
    IF NEW."staffMemberId" <> OLD."staffMemberId" THEN
      PERFORM paideon_staff_refuse('Staff_history_kept', 'A note stays with its person');
    END IF;
    IF (NEW."date", NEW."title", NEW."text", NEW."fileId") IS DISTINCT FROM (OLD."date", OLD."title", OLD."text", OLD."fileId") THEN
      INSERT INTO "StaffPerformanceNoteVersion" ("id", "schoolId", "noteId", "date", "title", "text", "fileId", "writtenById", "writtenAt", "createdById")
      VALUES (gen_random_uuid(), OLD."schoolId", OLD."id", OLD."date", OLD."title", OLD."text", OLD."fileId",
              COALESCE(OLD."updatedById", OLD."createdById"), OLD."updatedAt", NEW."updatedById");
    END IF;
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StaffPerformanceNote_rules" BEFORE INSERT OR UPDATE OR DELETE ON "StaffPerformanceNote" FOR EACH ROW EXECUTE FUNCTION paideon_staff_note();
CREATE TRIGGER "StaffPerformanceNoteVersion_kept" BEFORE UPDATE OR DELETE ON "StaffPerformanceNoteVersion" FOR EACH ROW EXECUTE FUNCTION paideon_staff_school_kept();

ALTER TABLE "StaffSettings" ADD CONSTRAINT "StaffSettings_limit" CHECK ("weeklyPeriodLimit" > 0);


-- ===== Integrity rules: calendar =====
-- ═════ Calendar ═════

CREATE FUNCTION paideon_calendar_refuse(p_constraint text, p_message text) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION '%', p_message USING ERRCODE = 'check_violation', CONSTRAINT = p_constraint;
END $$;

-- Kept records go only with their whole school (ADM-33).
CREATE FUNCTION paideon_calendar_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' AND NOT EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN
    RETURN OLD;
  END IF;
  PERFORM paideon_calendar_refuse(TG_TABLE_NAME || '_kept', TG_TABLE_NAME || ' rows are kept as written');
  RETURN NULL;
END $$;

-- ───── School days (CAL-05) ─────
ALTER TABLE "CalendarDate" ADD CONSTRAINT "CalendarDate_name" CHECK (btrim("name") <> '');
ALTER TABLE "CalendarDate" ADD CONSTRAINT "CalendarDate_removed" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));

-- A removed record stays as it was.
CREATE FUNCTION paideon_calendar_date_removed() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN
      PERFORM paideon_calendar_refuse('CalendarDate_kept', 'A school day record is removed, not deleted');
    END IF;
    RETURN OLD;
  END IF;
  IF OLD."removedAt" IS NOT NULL THEN
    PERFORM paideon_calendar_refuse('CalendarDate_removed_fixed', 'A removed record cannot be changed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "CalendarDate_removed_fixed" BEFORE UPDATE OR DELETE ON "CalendarDate" FOR EACH ROW EXECUTE FUNCTION paideon_calendar_date_removed();

-- One record for a class and date, and at least one grade or class unless it is
-- for the whole school. Checked at the end of the transaction.
CREATE FUNCTION paideon_calendar_date_cover(p_date_id uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE d "CalendarDate"%ROWTYPE; targets bigint;
BEGIN
  SELECT * INTO d FROM "CalendarDate" WHERE "id" = p_date_id;
  IF NOT FOUND OR d."removedAt" IS NOT NULL THEN RETURN; END IF;
  -- Two writers of the same date wait for each other.
  PERFORM pg_advisory_xact_lock(hashtextextended('CalendarDate:' || d."schoolId" || ':' || d."date", 0));
  SELECT (SELECT count(*) FROM "CalendarDateGrade" WHERE "calendarDateId" = d."id")
       + (SELECT count(*) FROM "CalendarDateClass" WHERE "calendarDateId" = d."id") INTO targets;
  IF d."wholeSchool" AND targets > 0 THEN
    PERFORM paideon_calendar_refuse('CalendarDate_targets', 'A whole school record names no grade or class');
  END IF;
  IF NOT d."wholeSchool" AND targets = 0 THEN
    PERFORM paideon_calendar_refuse('CalendarDate_targets', 'Choose at least one grade or class');
  END IF;
  IF EXISTS (
    SELECT 1 FROM "CalendarDate" o
    WHERE o."schoolId" = d."schoolId" AND o."date" = d."date" AND o."id" <> d."id" AND o."removedAt" IS NULL AND (
      o."wholeSchool" OR d."wholeSchool"
      OR EXISTS (SELECT 1 FROM "CalendarDateGrade" a JOIN "CalendarDateGrade" b ON b."gradeId" = a."gradeId"
                 WHERE a."calendarDateId" = d."id" AND b."calendarDateId" = o."id")
      OR EXISTS (SELECT 1 FROM "CalendarDateClass" a JOIN "CalendarDateClass" b ON b."classId" = a."classId"
                 WHERE a."calendarDateId" = d."id" AND b."calendarDateId" = o."id")
      OR EXISTS (SELECT 1 FROM "CalendarDateGrade" g
                 JOIN "CalendarDateClass" c ON c."calendarDateId" IN (d."id", o."id") AND c."calendarDateId" <> g."calendarDateId"
                 JOIN "SchoolClass" s ON s."id" = c."classId" AND s."gradeId" = g."gradeId"
                 WHERE g."calendarDateId" IN (d."id", o."id")))) THEN
    PERFORM paideon_calendar_refuse('CalendarDate_one_per_class', 'A class is already covered on this date');
  END IF;
END $$;

CREATE FUNCTION paideon_calendar_date_check() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb;
BEGIN
  r := to_jsonb(CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END);
  PERFORM paideon_calendar_date_cover((CASE WHEN TG_TABLE_NAME = 'CalendarDate' THEN r ->> 'id' ELSE r ->> 'calendarDateId' END)::uuid);
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "CalendarDate_cover" AFTER INSERT OR UPDATE ON "CalendarDate" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_calendar_date_check();
CREATE CONSTRAINT TRIGGER "CalendarDateGrade_cover" AFTER INSERT OR UPDATE OR DELETE ON "CalendarDateGrade" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_calendar_date_check();
CREATE CONSTRAINT TRIGGER "CalendarDateClass_cover" AFTER INSERT OR UPDATE OR DELETE ON "CalendarDateClass" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_calendar_date_check();

-- Whether a date is a school day (CAL-05, ADM-15). With no class it answers for
-- the whole school. Other modules use this one definition.
CREATE FUNCTION paideon_calendar_school_day(p_school uuid, p_class uuid, p_date date) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT COALESCE(
    (SELECT d."kind" = 'EXTRA_SCHOOL_DAY' FROM "CalendarDate" d
     WHERE d."schoolId" = p_school AND d."date" = p_date AND d."removedAt" IS NULL AND (
       d."wholeSchool"
       OR EXISTS (SELECT 1 FROM "CalendarDateClass" c WHERE c."calendarDateId" = d."id" AND c."classId" = p_class)
       OR EXISTS (SELECT 1 FROM "CalendarDateGrade" g JOIN "SchoolClass" s ON s."gradeId" = g."gradeId"
                  WHERE g."calendarDateId" = d."id" AND s."id" = p_class))
     LIMIT 1),
    (ARRAY['MONDAY','TUESDAY','WEDNESDAY','THURSDAY','FRIDAY','SATURDAY','SUNDAY'])[EXTRACT(ISODOW FROM p_date)::int]
      = ANY (COALESCE((SELECT "weeklyDays"::text[] FROM "CalendarSettings" WHERE "schoolId" = p_school),
                      ARRAY['MONDAY','TUESDAY','WEDNESDAY','THURSDAY','FRIDAY'])))
$$;

ALTER TABLE "CalendarNationalHolidayDecision" ADD CONSTRAINT "CalendarNationalHolidayDecision_value"
  CHECK (("publishedDate" IS NULL) = ("publishedName" IS NULL));
CREATE TRIGGER "CalendarNationalHolidayDecision_kept" BEFORE UPDATE OR DELETE ON "CalendarNationalHolidayDecision"
  FOR EACH ROW EXECUTE FUNCTION paideon_calendar_kept();

-- ───── Categories (CAL-02) ─────
ALTER TABLE "CalendarCategory" ADD CONSTRAINT "CalendarCategory_values"
  CHECK (btrim("name") <> '' AND "colour" ~ '^#[0-9A-Fa-f]{6}$');
ALTER TABLE "CalendarCategory" ADD CONSTRAINT "CalendarCategory_provided"
  CHECK ("provided" = ("providedKey" IS NOT NULL) AND NOT ("provided" AND "archived"));
CREATE UNIQUE INDEX "CalendarCategory_name" ON "CalendarCategory"("schoolId", lower("name"));

CREATE FUNCTION paideon_calendar_category() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF OLD."provided" AND EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN
      PERFORM paideon_calendar_refuse('CalendarCategory_provided_kept', 'A provided category cannot be removed');
    END IF;
    RETURN OLD;
  END IF;
  IF NEW."provided" <> OLD."provided" OR NEW."providedKey" IS DISTINCT FROM OLD."providedKey"
     OR (OLD."provided" AND NEW."name" <> OLD."name") THEN
    PERFORM paideon_calendar_refuse('CalendarCategory_provided_fixed', 'Only the colour of a provided category changes');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "CalendarCategory_provided" BEFORE UPDATE OR DELETE ON "CalendarCategory" FOR EACH ROW EXECUTE FUNCTION paideon_calendar_category();

-- ───── Entries (CAL-14, CAL-15, CAL-17, CAL-18) ─────
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_text" CHECK (
  btrim("title") <> '' AND ("placeText" IS NULL OR btrim("placeText") <> '')
  AND ("organiserText" IS NULL OR btrim("organiserText") <> '') AND "version" >= 1);
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_times" CHECK (
  "allDay" = ("startTime" IS NULL) AND "allDay" = ("endTime" IS NULL)
  AND "endDate" >= "startDate"
  AND ("allDay" OR "endDate" > "startDate" OR "endTime" >= "startTime"));
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_place" CHECK ("roomId" IS NULL OR "placeText" IS NULL);
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_organiser" CHECK ("organiserPersonId" IS NULL OR "organiserText" IS NULL);
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_repeat" CHECK (
  ("repeats" IS NULL) = ("repeatUntil" IS NULL) AND ("repeatUntil" IS NULL OR "repeatUntil" >= "startDate"));
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_cancelled" CHECK (
  ("state" = 'CANCELLED') = ("cancelledAt" IS NOT NULL) AND ("cancelledAt" IS NULL) = ("cancelledById" IS NULL));
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_published" CHECK (
  ("state" IN ('PUBLISHED', 'CANCELLED')) = ("publishedAt" IS NOT NULL) AND ("publishedAt" IS NULL) = ("publishedById" IS NULL));
ALTER TABLE "CalendarEntry" ADD CONSTRAINT "CalendarEntry_waiting" CHECK (
  "state" <> 'WAITING' OR ("submittedAt" IS NOT NULL AND "submittedById" IS NOT NULL));

CREATE FUNCTION paideon_calendar_entry() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF OLD."state" <> 'DRAFT' AND EXISTS (SELECT 1 FROM "School" WHERE "id" = OLD."schoolId") THEN
      PERFORM paideon_calendar_refuse('CalendarEntry_delete', 'Only a draft that was never published is deleted');
    END IF;
    RETURN OLD;
  END IF;
  -- Holiday, extra school day and term date come from their own records (CAL-03).
  IF (TG_OP = 'INSERT' OR NEW."categoryId" <> OLD."categoryId")
     AND EXISTS (SELECT 1 FROM "CalendarCategory" c WHERE c."id" = NEW."categoryId"
                 AND (c."archived" OR c."providedKey" IN ('HOLIDAY', 'EXTRA_SCHOOL_DAY', 'TERM_DATE'))) THEN
    PERFORM paideon_calendar_refuse('CalendarEntry_category', 'This category cannot be chosen for an entry');
  END IF;
  IF TG_OP = 'INSERT' THEN
    IF NEW."state" NOT IN ('DRAFT', 'PUBLISHED') THEN
      PERFORM paideon_calendar_refuse('CalendarEntry_new_state', 'A new entry is a draft or published');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."state" = 'CANCELLED' THEN
    PERFORM paideon_calendar_refuse('CalendarEntry_cancelled_fixed', 'A cancelled entry cannot be changed');
  END IF;
  IF NEW."state" <> OLD."state" AND (OLD."state"::text, NEW."state"::text) NOT IN (
       ('DRAFT', 'WAITING'), ('DRAFT', 'PUBLISHED'), ('WAITING', 'DRAFT'), ('WAITING', 'PUBLISHED'), ('PUBLISHED', 'CANCELLED')) THEN
    PERFORM paideon_calendar_refuse('CalendarEntry_transition', format('An entry cannot go from %s to %s', OLD."state", NEW."state"));
  END IF;
  IF OLD."state" = 'WAITING' AND NEW."state" = 'DRAFT' AND COALESCE(btrim(NEW."returnReason"), '') = '' THEN
    PERFORM paideon_calendar_refuse('CalendarEntry_return_reason', 'A returned draft needs a reason');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "CalendarEntry_rules" BEFORE INSERT OR UPDATE OR DELETE ON "CalendarEntry" FOR EACH ROW EXECUTE FUNCTION paideon_calendar_entry();

-- A chosen audience names at least one group or person; other audiences none.
ALTER TABLE "CalendarEntryAudience" ADD CONSTRAINT "CalendarEntryAudience_one"
  CHECK (num_nonnulls("sectionId", "gradeId", "classId", "clubId", "houseId", "personId") = 1);

CREATE FUNCTION paideon_calendar_audience() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb; e "CalendarEntry"%ROWTYPE;
BEGIN
  r := to_jsonb(CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END);
  SELECT * INTO e FROM "CalendarEntry"
    WHERE "id" = (CASE WHEN TG_TABLE_NAME = 'CalendarEntry' THEN r ->> 'id' ELSE r ->> 'entryId' END)::uuid;
  IF FOUND AND (e."audienceKind" = 'CHOSEN') <> EXISTS (SELECT 1 FROM "CalendarEntryAudience" a WHERE a."entryId" = e."id") THEN
    PERFORM paideon_calendar_refuse('CalendarEntry_audience', 'A chosen audience needs at least one group or person, and only it has them');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "CalendarEntry_audience" AFTER INSERT OR UPDATE ON "CalendarEntry" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_calendar_audience();
CREATE CONSTRAINT TRIGGER "CalendarEntryAudience_audience" AFTER INSERT OR UPDATE OR DELETE ON "CalendarEntryAudience" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_calendar_audience();

ALTER TABLE "CalendarEntryReminder" ADD CONSTRAINT "CalendarEntryReminder_amount" CHECK ("amount" > 0);
ALTER TABLE "CalendarEntryFile" ADD CONSTRAINT "CalendarEntryFile_removed" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));

ALTER TABLE "CalendarOccurrenceChange" ADD CONSTRAINT "CalendarOccurrenceChange_values" CHECK (
  ("roomId" IS NULL OR "placeText" IS NULL)
  AND ("title" IS NULL OR btrim("title") <> '')
  AND ("endDate" IS NULL OR "startDate" IS NULL OR "endDate" >= "startDate")
  AND ("endDate" IS DISTINCT FROM "startDate" OR "endTime" IS NULL OR "startTime" IS NULL OR "endTime" >= "startTime")
  AND ("cancelled" OR num_nonnulls("title", "startDate", "startTime", "endDate", "endTime", "roomId", "placeText", "description") > 0));

-- A change belongs to a date on which a published series really occurs. A month
-- or year without that day may be skipped or moved to its last day.
CREATE FUNCTION paideon_calendar_occurrence() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE e "CalendarEntry"%ROWTYPE; same_day boolean;
BEGIN
  SELECT * INTO e FROM "CalendarEntry" WHERE "id" = NEW."entryId";
  IF e."repeats" IS NULL OR e."state" <> 'PUBLISHED' THEN
    PERFORM paideon_calendar_refuse('CalendarOccurrenceChange_series', 'Occurrences are changed on a published repeating entry');
  END IF;
  same_day := EXTRACT(DAY FROM NEW."originalDate") = EXTRACT(DAY FROM e."startDate")
    OR (EXTRACT(DAY FROM NEW."originalDate" + 1) = 1 AND EXTRACT(DAY FROM e."startDate") > EXTRACT(DAY FROM NEW."originalDate"));
  IF NEW."originalDate" < e."startDate" OR NEW."originalDate" > e."repeatUntil"
     OR (e."repeats" = 'WEEKLY' AND (NEW."originalDate" - e."startDate") % 7 <> 0)
     OR (e."repeats" = 'MONTHLY' AND NOT same_day)
     OR (e."repeats" = 'YEARLY' AND NOT (same_day AND EXTRACT(MONTH FROM NEW."originalDate") = EXTRACT(MONTH FROM e."startDate"))) THEN
    PERFORM paideon_calendar_refuse('CalendarOccurrenceChange_date', 'The entry does not occur on that date');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "CalendarOccurrenceChange_rules" BEFORE INSERT OR UPDATE ON "CalendarOccurrenceChange" FOR EACH ROW EXECUTE FUNCTION paideon_calendar_occurrence();

-- ───── Links (CAL-24) ─────
CREATE UNIQUE INDEX "CalendarLink_one_working" ON "CalendarLink"("schoolId", "personId") WHERE "turnedOffAt" IS NULL;

CREATE FUNCTION paideon_calendar_link() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."personId" <> OLD."personId" OR NEW."secretHash" <> OLD."secretHash"
     OR (OLD."turnedOffAt" IS NOT NULL AND NEW."turnedOffAt" IS DISTINCT FROM OLD."turnedOffAt") THEN
    PERFORM paideon_calendar_refuse('CalendarLink_fixed', 'A link is replaced, never changed or turned back on');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "CalendarLink_fixed" BEFORE UPDATE ON "CalendarLink" FOR EACH ROW EXECUTE FUNCTION paideon_calendar_link();


-- ===== Integrity rules: timetable =====
-- ═════ Timetable ═════

CREATE FUNCTION paideon_timetable_today() RETURNS date LANGUAGE sql STABLE AS
  $$ SELECT (now() AT TIME ZONE 'Asia/Colombo')::date $$;

CREATE FUNCTION paideon_timetable_refuse(p_constraint text, p_message text) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION '%', p_message USING ERRCODE = 'check_violation', CONSTRAINT = p_constraint;
END $$;

CREATE FUNCTION paideon_timetable_school_exists(p_school uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "School" WHERE "id" = p_school) $$;

-- ───── Setup (TIM-02, TIM-07, TIM-09, TIM-28) ─────
ALTER TABLE "TimetablePattern" ADD CONSTRAINT "TimetablePattern_name_text" CHECK (btrim("name") <> '');
CREATE UNIQUE INDEX "TimetablePattern_name" ON "TimetablePattern"("schoolId", lower("name"));
ALTER TABLE "TimetableSlot" ADD CONSTRAINT "TimetableSlot_times" CHECK ("endTime" > "startTime");
ALTER TABLE "TimetableSlot" ADD CONSTRAINT "TimetableSlot_named"
  CHECK ("kind" <> 'OTHER' OR COALESCE(btrim("name"), '') <> '');
ALTER TABLE "TimetableSlot" ADD CONSTRAINT "TimetableSlot_no_overlap" EXCLUDE USING gist
  ("patternDayId" WITH =, tsrange(DATE '2000-01-01' + "startTime", DATE '2000-01-01' + "endTime") WITH &&)
  WHERE ("removedAt" IS NULL) DEFERRABLE INITIALLY IMMEDIATE;
ALTER TABLE "TimetableSubjectPeriods" ADD CONSTRAINT "TimetableSubjectPeriods_values"
  CHECK (num_nonnulls("gradeId", "classId") = 1 AND "periodsPerWeek" >= 1);
ALTER TABLE "TimetableUnavailability" ADD CONSTRAINT "TimetableUnavailability_times" CHECK ("endTime" > "startTime");
ALTER TABLE "TimetableSettings" ADD CONSTRAINT "TimetableSettings_limit" CHECK ("dailyReliefLimit" > 0);

-- ───── Versions (TIM-13, TIM-15, TIM-16, TIM-17) ─────
CREATE UNIQUE INDEX "TimetableVersion_one_unpublished"
  ON "TimetableVersion"("schoolId", "sectionId", "academicYearId") WHERE "state" <> 'PUBLISHED';
ALTER TABLE "TimetableVersion" ADD CONSTRAINT "TimetableVersion_published" CHECK (
  ("state" = 'PUBLISHED') = ("startDate" IS NOT NULL)
  AND ("startDate" IS NULL) = ("publishedById" IS NULL)
  AND ("startDate" IS NULL) = ("publishedAt" IS NULL)
  AND ("replacedById" IS NULL OR ("state" = 'PUBLISHED' AND "replacedById" <> "id")));
ALTER TABLE "TimetableVersion" ADD CONSTRAINT "TimetableVersion_reviewed" CHECK (
  ("reviewedById" IS NULL) = ("reviewedAt" IS NULL)
  AND ("state" <> 'ACCEPTED' OR "reviewedById" IS NOT NULL)
  AND "revision" >= 1);

-- A period, and the next one when it is a double.
CREATE FUNCTION paideon_timetable_span(p_slot uuid, p_double boolean, OUT starts time, OUT ends time) LANGUAGE sql STABLE AS $$
  SELECT s."startTime", COALESCE(
    (SELECT n."endTime" FROM "TimetableSlot" n WHERE p_double AND n."patternDayId" = s."patternDayId"
       AND n."removedAt" IS NULL AND n."startTime" > s."startTime" ORDER BY n."startTime" LIMIT 1),
    s."endTime")
  FROM "TimetableSlot" s WHERE s."id" = p_slot
$$;

-- The rooms an entry occupies: the chosen one, or the home room of its one
-- whole class (TIM-08).
CREATE FUNCTION paideon_timetable_rooms(p_entry uuid) RETURNS SETOF uuid LANGUAGE sql STABLE AS $$
  SELECT COALESCE(p."roomId", CASE WHEN e."kind" <> 'SPLIT'
      AND (SELECT count(*) FROM "TimetablePartClass" c WHERE c."partId" = p."id") = 1
    THEN (SELECT s."homeRoomId" FROM "TimetablePartClass" c JOIN "TimetableClassSetup" s ON s."classId" = c."classId"
          WHERE c."partId" = p."id") END)
  FROM "TimetablePart" p JOIN "TimetableEntry" e ON e."id" = p."entryId"
  WHERE p."entryId" = p_entry
$$;

-- What an entry of each kind holds (TIM-04, TIM-05).
CREATE FUNCTION paideon_timetable_shape(p_kind text, p_entry uuid, p_special uuid, p_change uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE n int; bad int;
BEGIN
  SELECT count(*), count(*) FILTER (WHERE
      NOT EXISTS (SELECT 1 FROM "TimetablePartClass" c WHERE c."partId" = p."id")
      OR CASE p_kind
           WHEN 'LESSON' THEN p."subjectId" IS NULL OR p."medium" IS NOT NULL
           WHEN 'ACTIVITY' THEN COALESCE(btrim(p."name"), '') = '' OR p."subjectId" IS NOT NULL OR p."medium" IS NOT NULL
           WHEN 'SPLIT' THEN COALESCE(btrim(p."name"), '') = '' OR p."subjectId" IS NULL OR p."groupId" IS NULL
           ELSE p."name" IS NULL AND p."subjectId" IS NULL END)
    INTO n, bad FROM "TimetablePart" p
    WHERE p."entryId" = p_entry OR p."specialEntryId" = p_special OR p."changeId" = p_change;
  IF bad > 0 OR n < (CASE p_kind WHEN 'SPLIT' THEN 2 ELSE 1 END) OR (p_kind <> 'SPLIT' AND n > 1) THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_parts', 'The parts or groups are not allowed for this kind of entry');
  END IF;
  -- Groups of a split need different teachers and rooms (TIM-10).
  IF p_kind = 'SPLIT' AND (
    EXISTS (SELECT 1 FROM "TimetablePart" p JOIN "TimetablePartTeacher" t ON t."partId" = p."id"
            WHERE p."entryId" = p_entry OR p."specialEntryId" = p_special
            GROUP BY t."staffMemberId" HAVING count(*) > 1)
    OR EXISTS (SELECT 1 FROM "TimetablePart" p
               WHERE (p."entryId" = p_entry OR p."specialEntryId" = p_special) AND p."roomId" IS NOT NULL
               GROUP BY p."roomId" HAVING count(*) > 1)) THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_clash', 'Two groups share a teacher or a room');
  END IF;
END $$;

-- One weekly entry: its period, classes and clashes inside its own version.
CREATE FUNCTION paideon_timetable_entry_check(p_entry uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE e "TimetableEntry"%ROWTYPE; v "TimetableVersion"%ROWTYPE; s "TimetableSlot"%ROWTYPE;
  nxt "TimetableSlot"%ROWTYPE; d "TimetablePatternDay"%ROWTYPE; ends_at time; classes uuid[];
BEGIN
  SELECT * INTO e FROM "TimetableEntry" WHERE "id" = p_entry;
  IF NOT FOUND THEN RETURN; END IF;
  -- Two editors of one draft wait for each other.
  PERFORM pg_advisory_xact_lock(hashtextextended('TimetableVersion:' || e."versionId", 0));
  SELECT * INTO v FROM "TimetableVersion" WHERE "id" = e."versionId";
  SELECT * INTO s FROM "TimetableSlot" WHERE "id" = e."slotId";
  SELECT * INTO d FROM "TimetablePatternDay" WHERE "id" = s."patternDayId";
  IF s."kind" <> 'TEACHING' OR s."removedAt" IS NOT NULL OR d."removedAt" IS NOT NULL OR d."weekday" <> e."weekday" THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_slot', 'A lesson goes in a teaching period of its weekday');
  END IF;
  ends_at := s."endTime";
  IF e."double" THEN
    SELECT * INTO nxt FROM "TimetableSlot" WHERE "patternDayId" = s."patternDayId" AND "removedAt" IS NULL
      AND "startTime" > s."startTime" ORDER BY "startTime" LIMIT 1;
    IF NOT FOUND OR nxt."kind" <> 'TEACHING' THEN
      PERFORM paideon_timetable_refuse('TimetableEntry_slot', 'A double period is two teaching periods with no slot between');
    END IF;
    ends_at := nxt."endTime";
  END IF;
  PERFORM paideon_timetable_shape(e."kind"::text, e."id", NULL, NULL);

  SELECT array_agg(DISTINCT c."classId") INTO classes
    FROM "TimetablePart" p JOIN "TimetablePartClass" c ON c."partId" = p."id" WHERE p."entryId" = e."id";
  IF EXISTS (SELECT 1 FROM "SchoolClass" c WHERE c."id" = ANY (classes) AND c."academicYearId" <> v."academicYearId") THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_class', 'A class is not of the timetable''s year');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM "SchoolClass" c WHERE c."id" = ANY (classes) AND (
       EXISTS (SELECT 1 FROM "SectionGrade" g WHERE g."sectionId" = v."sectionId" AND g."gradeId" = c."gradeId")
       OR EXISTS (SELECT 1 FROM "SectionStream" t WHERE t."sectionId" = v."sectionId" AND t."streamId" = c."streamId"))) THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_section', 'No class of this entry belongs to the section');
  END IF;
  -- Times are compared by the clock (TIM-03).
  IF EXISTS (SELECT 1 FROM unnest(classes) AS k(class_id) WHERE NOT EXISTS (
       SELECT 1 FROM "TimetableClassSetup" cs
       JOIN "TimetablePatternDay" pd ON pd."patternId" = cs."patternId" AND pd."weekday" = e."weekday" AND pd."removedAt" IS NULL
       JOIN "TimetableSlot" x ON x."patternDayId" = pd."id" AND x."kind" = 'TEACHING' AND x."removedAt" IS NULL
         AND x."startTime" = s."startTime" AND x."endTime" = s."endTime"
       WHERE cs."classId" = k.class_id AND (NOT e."double" OR EXISTS (
         SELECT 1 FROM (SELECT y."kind", y."startTime", y."endTime" FROM "TimetableSlot" y
                        WHERE y."patternDayId" = pd."id" AND y."removedAt" IS NULL AND y."startTime" > x."startTime"
                        ORDER BY y."startTime" LIMIT 1) z
         WHERE z."kind" = 'TEACHING' AND z."startTime" = nxt."startTime" AND z."endTime" = nxt."endTime")))) THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_times', 'A class has no matching teaching period');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM "TimetableClassSetup" cs WHERE cs."classId" = ANY (classes) AND cs."patternId" = d."patternId") THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_slot', 'The period is not in the pattern of one of the classes');
  END IF;
  IF EXISTS (
    SELECT 1 FROM "TimetableEntry" o CROSS JOIN LATERAL paideon_timetable_span(o."slotId", o."double") sp
    WHERE o."versionId" = e."versionId" AND o."id" <> e."id" AND o."weekday" = e."weekday"
      AND sp.starts < ends_at AND sp.ends > s."startTime"
      AND (
        EXISTS (SELECT 1 FROM "TimetablePart" p JOIN "TimetablePartClass" c ON c."partId" = p."id"
                WHERE p."entryId" = o."id" AND c."classId" = ANY (classes))
        OR EXISTS (SELECT 1 FROM "TimetablePart" a JOIN "TimetablePartTeacher" x ON x."partId" = a."id"
                   JOIN "TimetablePartTeacher" y ON y."staffMemberId" = x."staffMemberId"
                   JOIN "TimetablePart" b ON b."id" = y."partId"
                   WHERE a."entryId" = e."id" AND b."entryId" = o."id")
        OR EXISTS (SELECT 1 FROM paideon_timetable_rooms(e."id") r1(room) JOIN paideon_timetable_rooms(o."id") r2(room)
                   ON r1.room = r2.room))) THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_clash', 'A class, teacher or room would be in two places');
  END IF;
END $$;

CREATE FUNCTION paideon_timetable_version() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE y "AcademicYear"%ROWTYPE; r record;
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF OLD."state" = 'PUBLISHED' AND paideon_timetable_school_exists(OLD."schoolId") THEN
      PERFORM paideon_timetable_refuse('TimetableVersion_published_fixed', 'A published version is never changed or deleted');
    END IF;
    -- A discarded draft is forgotten as the source of its copies.
    IF paideon_timetable_school_exists(OLD."schoolId") THEN
      UPDATE "TimetableVersion" SET "copiedFromId" = NULL WHERE "schoolId" = OLD."schoolId" AND "copiedFromId" = OLD."id";
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'INSERT' THEN
    IF NEW."state" <> 'DRAFT' THEN
      PERFORM paideon_timetable_refuse('TimetableVersion_transition', 'A new version is a draft');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."state" = 'PUBLISHED' THEN
    -- Only the mark that an upcoming version was replaced is added, and the
    -- pointer to a discarded source is cleared.
    IF (to_jsonb(NEW) - ARRAY['replacedById', 'copiedFromId', 'updatedAt', 'updatedById'])
         <> (to_jsonb(OLD) - ARRAY['replacedById', 'copiedFromId', 'updatedAt', 'updatedById'])
       OR (NEW."copiedFromId" IS DISTINCT FROM OLD."copiedFromId" AND (NEW."copiedFromId" IS NOT NULL
           OR EXISTS (SELECT 1 FROM "TimetableVersion" o WHERE o."id" = OLD."copiedFromId" AND o."state" = 'PUBLISHED')))
       OR (NEW."replacedById" IS DISTINCT FROM OLD."replacedById"
           AND (OLD."replacedById" IS NOT NULL OR OLD."startDate" < paideon_timetable_today())) THEN
      PERFORM paideon_timetable_refuse('TimetableVersion_published_fixed', 'A published version is never changed or deleted');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."sectionId" <> OLD."sectionId" OR NEW."academicYearId" <> OLD."academicYearId" OR NEW."revision" < OLD."revision" THEN
    PERFORM paideon_timetable_refuse('TimetableVersion_fixed', 'The section, year and earlier revisions do not change');
  END IF;
  IF NEW."state" <> OLD."state" AND (OLD."state"::text, NEW."state"::text) NOT IN (
       ('DRAFT', 'IN_REVIEW'), ('IN_REVIEW', 'ACCEPTED'), ('IN_REVIEW', 'DRAFT'), ('ACCEPTED', 'DRAFT'),
       ('ACCEPTED', 'PUBLISHED'), ('DRAFT', 'PUBLISHED')) THEN
    PERFORM paideon_timetable_refuse('TimetableVersion_transition', format('A version cannot go from %s to %s', OLD."state", NEW."state"));
  END IF;
  IF NEW."state" = 'PUBLISHED' THEN
    SELECT * INTO y FROM "AcademicYear" WHERE "id" = NEW."academicYearId";
    IF NEW."startDate" < paideon_timetable_today() OR NEW."startDate" NOT BETWEEN y."startDate" AND y."endDate" THEN
      PERFORM paideon_timetable_refuse('TimetableVersion_start_date', 'The start date is in the past or outside the year');
    END IF;
    FOR r IN SELECT "id" FROM "TimetableEntry" WHERE "versionId" = NEW."id" LOOP
      PERFORM paideon_timetable_entry_check(r."id");
    END LOOP;
    -- Keep the patterns and period times it is published with.
    INSERT INTO "TimetableVersionClass" ("id", "schoolId", "versionId", "classId", "patternId")
    SELECT gen_random_uuid(), NEW."schoolId", NEW."id", c."id", cs."patternId"
    FROM "SchoolClass" c JOIN "TimetableClassSetup" cs ON cs."classId" = c."id"
    WHERE c."schoolId" = NEW."schoolId" AND c."academicYearId" = NEW."academicYearId" AND (
      (NOT c."archived" AND (
        EXISTS (SELECT 1 FROM "SectionGrade" g WHERE g."sectionId" = NEW."sectionId" AND g."gradeId" = c."gradeId")
        OR EXISTS (SELECT 1 FROM "SectionStream" t WHERE t."sectionId" = NEW."sectionId" AND t."streamId" = c."streamId")))
      OR EXISTS (SELECT 1 FROM "TimetableEntry" e JOIN "TimetablePart" p ON p."entryId" = e."id"
                 JOIN "TimetablePartClass" pc ON pc."partId" = p."id"
                 WHERE e."versionId" = NEW."id" AND pc."classId" = c."id"));
    INSERT INTO "TimetableVersionPeriod" ("id", "schoolId", "versionId", "patternId", "slotId", "weekday", "kind", "name",
                                          "startTime", "endTime", "morningEnds")
    SELECT gen_random_uuid(), NEW."schoolId", NEW."id", d."patternId", s."id", d."weekday", s."kind", s."name",
           s."startTime", s."endTime", d."morningEnds"
    FROM "TimetablePatternDay" d JOIN "TimetableSlot" s ON s."patternDayId" = d."id"
    WHERE d."removedAt" IS NULL AND s."removedAt" IS NULL
      AND d."patternId" IN (SELECT "patternId" FROM "TimetableVersionClass" WHERE "versionId" = NEW."id");
    -- It replaces any upcoming version that would start on or after it (TIM-17).
    UPDATE "TimetableVersion" SET "replacedById" = NEW."id", "updatedById" = NEW."publishedById"
    WHERE "schoolId" = NEW."schoolId" AND "sectionId" = NEW."sectionId" AND "academicYearId" = NEW."academicYearId"
      AND "id" <> NEW."id" AND "state" = 'PUBLISHED' AND "replacedById" IS NULL AND "startDate" >= NEW."startDate";
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "TimetableVersion_rules" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableVersion" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_version();

-- The kept copy belongs to its publication.
CREATE FUNCTION paideon_timetable_kept_copy() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb;
BEGIN
  r := to_jsonb(CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END);
  IF paideon_timetable_school_exists((r ->> 'schoolId')::uuid)
     AND EXISTS (SELECT 1 FROM "TimetableVersion" WHERE "id" = (r ->> 'versionId')::uuid AND "state" = 'PUBLISHED') THEN
    PERFORM paideon_timetable_refuse('TimetableVersion_published_fixed', 'A published version is never changed or deleted');
  END IF;
  RETURN CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END;
END $$;
CREATE TRIGGER "TimetableVersionClass_kept" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableVersionClass" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_kept_copy();
CREATE TRIGGER "TimetableVersionPeriod_kept" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableVersionPeriod" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_kept_copy();

-- ───── Who may still be written ─────
-- Entries change only in a draft (a sent or accepted one goes back to draft
-- first, TIM-15). Special days change until their date passes. An extra
-- lesson is written once.
CREATE FUNCTION paideon_timetable_open_version(p_version uuid) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM "TimetableVersion" WHERE "id" = p_version AND "state" <> 'DRAFT') THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_draft_only', 'Only a draft is edited');
  END IF;
END $$;

CREATE FUNCTION paideon_timetable_open_special(p_special_day uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE d "TimetableSpecialDay"%ROWTYPE;
BEGIN
  SELECT * INTO d FROM "TimetableSpecialDay" WHERE "id" = p_special_day;
  IF NOT FOUND THEN RETURN; END IF;
  IF d."state" = 'REMOVED' THEN
    PERFORM paideon_timetable_refuse('TimetableSpecialDay_removed', 'A removed special day cannot be changed');
  END IF;
  IF d."date" < paideon_timetable_today() THEN
    PERFORM paideon_timetable_refuse('TimetableSpecialDay_passed', 'The date has passed');
  END IF;
END $$;

CREATE FUNCTION paideon_timetable_entry_open() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    -- A discarded draft takes its entries with it; its row is already gone.
    IF paideon_timetable_school_exists(OLD."schoolId") THEN PERFORM paideon_timetable_open_version(OLD."versionId"); END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'UPDATE' AND NEW."versionId" <> OLD."versionId" THEN
    PERFORM paideon_timetable_refuse('TimetableEntry_fixed', 'An entry stays in its version');
  END IF;
  PERFORM paideon_timetable_open_version(NEW."versionId");
  RETURN NEW;
END $$;
CREATE TRIGGER "TimetableEntry_open" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableEntry" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_entry_open();

CREATE FUNCTION paideon_timetable_part_open() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb; p "TimetablePart"%ROWTYPE; x uuid;
BEGIN
  r := to_jsonb(CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END);
  IF NOT paideon_timetable_school_exists((r ->> 'schoolId')::uuid) THEN RETURN OLD; END IF;
  IF TG_TABLE_NAME = 'TimetablePart' THEN
    p := CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END;
    IF TG_OP = 'UPDATE' AND (NEW."entryId" IS DISTINCT FROM OLD."entryId" OR NEW."changeId" IS DISTINCT FROM OLD."changeId"
         OR NEW."specialEntryId" IS DISTINCT FROM OLD."specialEntryId") THEN
      PERFORM paideon_timetable_refuse('TimetableEntry_fixed', 'A part stays with its entry');
    END IF;
  ELSE
    SELECT * INTO p FROM "TimetablePart" WHERE "id" = (r ->> 'partId')::uuid;
    IF NOT FOUND THEN RETURN OLD; END IF;
  END IF;
  IF p."entryId" IS NOT NULL THEN
    SELECT "versionId" INTO x FROM "TimetableEntry" WHERE "id" = p."entryId";
    PERFORM paideon_timetable_open_version(x);
  ELSIF p."specialEntryId" IS NOT NULL THEN
    SELECT "specialDayId" INTO x FROM "TimetableSpecialEntry" WHERE "id" = p."specialEntryId";
    PERFORM paideon_timetable_open_special(x);
  ELSIF TG_OP <> 'INSERT' AND EXISTS (SELECT 1 FROM "TimetableChange" WHERE "id" = p."changeId") THEN
    PERFORM paideon_timetable_refuse('TimetableChange_fixed', 'A one-day change is removed, not edited');
  END IF;
  RETURN CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END;
END $$;
CREATE TRIGGER "TimetablePart_open" BEFORE INSERT OR UPDATE OR DELETE ON "TimetablePart" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_part_open();
CREATE TRIGGER "TimetablePartClass_open" BEFORE INSERT OR UPDATE OR DELETE ON "TimetablePartClass" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_part_open();
CREATE TRIGGER "TimetablePartTeacher_open" BEFORE INSERT OR UPDATE OR DELETE ON "TimetablePartTeacher" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_part_open();

ALTER TABLE "TimetablePart" ADD CONSTRAINT "TimetablePart_owner"
  CHECK (num_nonnulls("entryId", "specialEntryId", "changeId") = 1);

-- Checked at the end of the transaction, when the whole entry is written.
CREATE FUNCTION paideon_timetable_complete() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb; p "TimetablePart"%ROWTYPE; v_entry uuid; v_special uuid; v_change uuid; k text;
BEGIN
  r := to_jsonb(CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END);
  IF TG_TABLE_NAME = 'TimetableEntry' THEN v_entry := (r ->> 'id')::uuid;
  ELSIF TG_TABLE_NAME = 'TimetableSpecialEntry' THEN v_special := (r ->> 'id')::uuid;
  ELSIF TG_TABLE_NAME = 'TimetableChange' THEN v_change := (r ->> 'id')::uuid;
  ELSIF TG_TABLE_NAME = 'TimetablePart' THEN
    v_entry := (r ->> 'entryId')::uuid; v_special := (r ->> 'specialEntryId')::uuid; v_change := (r ->> 'changeId')::uuid;
  ELSE
    SELECT * INTO p FROM "TimetablePart" WHERE "id" = (r ->> 'partId')::uuid;
    IF NOT FOUND THEN RETURN NULL; END IF;
    v_entry := p."entryId"; v_special := p."specialEntryId"; v_change := p."changeId";
  END IF;
  IF v_entry IS NOT NULL THEN
    PERFORM paideon_timetable_entry_check(v_entry);
  ELSIF v_special IS NOT NULL THEN
    SELECT "kind"::text INTO k FROM "TimetableSpecialEntry" WHERE "id" = v_special AND "removedAt" IS NULL;
    IF FOUND THEN PERFORM paideon_timetable_shape(k, NULL, v_special, NULL); END IF;
  ELSIF v_change IS NOT NULL THEN
    SELECT "kind"::text INTO k FROM "TimetableChange" WHERE "id" = v_change;
    IF NOT FOUND THEN RETURN NULL; END IF;
    IF k = 'EXTRA' THEN
      PERFORM paideon_timetable_shape(k, NULL, NULL, v_change);
    ELSIF EXISTS (SELECT 1 FROM "TimetablePart" WHERE "changeId" = v_change) THEN
      PERFORM paideon_timetable_refuse('TimetableEntry_parts', 'Only an extra lesson has its own part');
    END IF;
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "TimetableEntry_complete" AFTER INSERT OR UPDATE ON "TimetableEntry" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_timetable_complete();
CREATE CONSTRAINT TRIGGER "TimetableSpecialEntry_complete" AFTER INSERT OR UPDATE ON "TimetableSpecialEntry" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_timetable_complete();
CREATE CONSTRAINT TRIGGER "TimetableChange_complete" AFTER INSERT ON "TimetableChange" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_timetable_complete();
CREATE CONSTRAINT TRIGGER "TimetablePart_complete" AFTER INSERT OR UPDATE OR DELETE ON "TimetablePart" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_timetable_complete();
CREATE CONSTRAINT TRIGGER "TimetablePartClass_complete" AFTER INSERT OR UPDATE OR DELETE ON "TimetablePartClass" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_timetable_complete();
CREATE CONSTRAINT TRIGGER "TimetablePartTeacher_complete" AFTER INSERT OR UPDATE OR DELETE ON "TimetablePartTeacher" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_timetable_complete();

-- ───── Special days (TIM-23) ─────
ALTER TABLE "TimetableSpecialDay" ADD CONSTRAINT "TimetableSpecialDay_values" CHECK (
  btrim("name") <> ''
  AND ("publishedAt" IS NULL) = ("publishedById" IS NULL)
  AND ("state" <> 'PUBLISHED' OR "publishedAt" IS NOT NULL)
  AND ("state" <> 'DRAFT' OR "publishedAt" IS NULL)
  AND ("state" = 'REMOVED') = ("removedAt" IS NOT NULL)
  AND ("removedAt" IS NULL) = ("removedById" IS NULL));
ALTER TABLE "TimetableSpecialEntry" ADD CONSTRAINT "TimetableSpecialEntry_times" CHECK ("endTime" > "startTime");

CREATE FUNCTION paideon_timetable_special_day() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_timetable_school_exists(OLD."schoolId") THEN
      PERFORM paideon_timetable_refuse('TimetableSpecialDay_kept', 'A special day is removed, not deleted');
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'INSERT' THEN
    IF NEW."state" <> 'DRAFT' THEN PERFORM paideon_timetable_refuse('TimetableSpecialDay_transition', 'A new special day is a draft'); END IF;
  ELSE
    PERFORM paideon_timetable_open_special(OLD."id");
    IF NEW."state" <> OLD."state" AND (OLD."state"::text, NEW."state"::text) NOT IN (
         ('DRAFT', 'PUBLISHED'), ('DRAFT', 'REMOVED'), ('PUBLISHED', 'REMOVED')) THEN
      PERFORM paideon_timetable_refuse('TimetableSpecialDay_transition', 'That change of state is not possible');
    END IF;
  END IF;
  IF NEW."date" < paideon_timetable_today() THEN
    PERFORM paideon_timetable_refuse('TimetableSpecialDay_passed', 'The date has passed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "TimetableSpecialDay_rules" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableSpecialDay" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_special_day();

CREATE FUNCTION paideon_timetable_special_child() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_timetable_school_exists(OLD."schoolId") THEN PERFORM paideon_timetable_open_special(OLD."specialDayId"); END IF;
    RETURN OLD;
  END IF;
  PERFORM paideon_timetable_open_special(NEW."specialDayId");
  RETURN NEW;
END $$;
CREATE TRIGGER "TimetableSpecialDayClass_open" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableSpecialDayClass" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_special_child();
CREATE TRIGGER "TimetableSpecialEntry_open" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableSpecialEntry" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_special_child();

-- A class has at most one published special day for a date.
CREATE FUNCTION paideon_timetable_special_one() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE d "TimetableSpecialDay"%ROWTYPE; r jsonb;
BEGIN
  r := to_jsonb(NEW);
  SELECT * INTO d FROM "TimetableSpecialDay"
    WHERE "id" = (CASE WHEN TG_TABLE_NAME = 'TimetableSpecialDay' THEN r ->> 'id' ELSE r ->> 'specialDayId' END)::uuid;
  IF NOT FOUND OR d."state" <> 'PUBLISHED' THEN RETURN NULL; END IF;
  PERFORM pg_advisory_xact_lock(hashtextextended('TimetableSpecialDay:' || d."schoolId" || ':' || d."date", 0));
  IF EXISTS (SELECT 1 FROM "TimetableSpecialDay" o
             JOIN "TimetableSpecialDayClass" a ON a."specialDayId" = o."id"
             JOIN "TimetableSpecialDayClass" b ON b."classId" = a."classId" AND b."specialDayId" = d."id"
             WHERE o."schoolId" = d."schoolId" AND o."date" = d."date" AND o."state" = 'PUBLISHED' AND o."id" <> d."id") THEN
    PERFORM paideon_timetable_refuse('TimetableSpecialDay_one_per_class', 'A class already has a special day timetable for the date');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "TimetableSpecialDay_one_per_class" AFTER INSERT OR UPDATE ON "TimetableSpecialDay" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_timetable_special_one();
CREATE CONSTRAINT TRIGGER "TimetableSpecialDayClass_one_per_class" AFTER INSERT OR UPDATE ON "TimetableSpecialDayClass" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_timetable_special_one();

-- ───── Extra school days (TIM-22) ─────
ALTER TABLE "TimetableExtraDayChoice" ADD CONSTRAINT "TimetableExtraDayChoice_one"
  CHECK (num_nonnulls("followsWeekday", "specialDayId") = 1);

CREATE FUNCTION paideon_timetable_extra_day() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE d "CalendarDate"%ROWTYPE;
BEGIN
  SELECT * INTO d FROM "CalendarDate" WHERE "id" = NEW."calendarDateId";
  IF d."kind" <> 'EXTRA_SCHOOL_DAY' OR d."removedAt" IS NOT NULL
     OR NOT (d."wholeSchool"
             OR EXISTS (SELECT 1 FROM "CalendarDateClass" c WHERE c."calendarDateId" = d."id" AND c."classId" = NEW."classId")
             OR EXISTS (SELECT 1 FROM "CalendarDateGrade" g JOIN "SchoolClass" s ON s."gradeId" = g."gradeId"
                        WHERE g."calendarDateId" = d."id" AND s."id" = NEW."classId"))
     -- A weekly school day already has its own timetable.
     OR (ARRAY['MONDAY','TUESDAY','WEDNESDAY','THURSDAY','FRIDAY','SATURDAY','SUNDAY'])[EXTRACT(ISODOW FROM d."date")::int]
        = ANY (COALESCE((SELECT "weeklyDays"::text[] FROM "CalendarSettings" WHERE "schoolId" = d."schoolId"),
                        ARRAY['MONDAY','TUESDAY','WEDNESDAY','THURSDAY','FRIDAY'])) THEN
    PERFORM paideon_timetable_refuse('TimetableExtraDayChoice_date', 'This date is not an extra school day that needs a choice');
  END IF;
  IF NEW."specialDayId" IS NOT NULL AND NOT EXISTS (
       SELECT 1 FROM "TimetableSpecialDay" s WHERE s."id" = NEW."specialDayId" AND s."date" = d."date" AND s."state" <> 'REMOVED') THEN
    PERFORM paideon_timetable_refuse('TimetableExtraDayChoice_special', 'The special day timetable is for another date');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "TimetableExtraDayChoice_rules" BEFORE INSERT OR UPDATE ON "TimetableExtraDayChoice" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_extra_day();

-- ───── One-day changes (TIM-25) ─────
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_lessons" CHECK (
  num_nonnulls("entryId", "specialEntryId") = CASE WHEN "kind" = 'EXTRA' THEN 0 ELSE 1 END
  AND num_nonnulls("otherEntryId", "otherSpecialEntryId") = CASE WHEN "kind" = 'SWAP' THEN 1 ELSE 0 END
  AND ("entryId" IS NULL OR "otherEntryId" IS NULL OR "entryId" <> "otherEntryId")
  AND ("specialEntryId" IS NULL OR "otherSpecialEntryId" IS NULL OR "specialEntryId" <> "otherSpecialEntryId"));
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_new_time" CHECK (
  ("newStartTime" IS NULL) = ("newEndTime" IS NULL)
  AND ("newEndTime" IS NULL OR "newEndTime" > "newStartTime")
  AND num_nonnulls("newSlotId", "newStartTime") <= 1
  AND ("kind" <> 'EXTRA' OR num_nonnulls("newSlotId", "newStartTime") = 1)
  AND ("kind" <> 'MOVE' OR num_nonnulls("newSlotId", "newStartTime", "newRoomId") >= 1)
  AND ("kind" NOT IN ('SWAP', 'CANCEL') OR num_nonnulls("newSlotId", "newStartTime", "newRoomId") = 0));
ALTER TABLE "TimetableChange" ADD CONSTRAINT "TimetableChange_removed" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));

-- A lesson that can be changed or covered on a date is a published one.
CREATE FUNCTION paideon_timetable_live_entry(p_entry uuid, p_special uuid, p_date date) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT CASE
    WHEN p_entry IS NOT NULL THEN EXISTS (SELECT 1 FROM "TimetableEntry" e JOIN "TimetableVersion" v ON v."id" = e."versionId"
                                          WHERE e."id" = p_entry AND v."state" = 'PUBLISHED')
    WHEN p_special IS NOT NULL THEN EXISTS (SELECT 1 FROM "TimetableSpecialEntry" e JOIN "TimetableSpecialDay" d ON d."id" = e."specialDayId"
                                            WHERE e."id" = p_special AND d."state" = 'PUBLISHED' AND d."date" = p_date)
    ELSE true END
$$;

CREATE FUNCTION paideon_timetable_change() RETURNS trigger LANGUAGE plpgsql AS $$
-- A later publication may point a change at the same lesson in the new version.
DECLARE movable text[] := ARRAY['entryId', 'otherEntryId', 'specialEntryId', 'otherSpecialEntryId',
                                'removedAt', 'removedById', 'updatedAt', 'updatedById'];
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_timetable_school_exists(OLD."schoolId") THEN
      PERFORM paideon_timetable_refuse('TimetableChange_kept', 'A one-day change is removed, not deleted');
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'UPDATE' THEN
    IF OLD."removedAt" IS NOT NULL OR (to_jsonb(NEW) - movable) <> (to_jsonb(OLD) - movable) THEN
      PERFORM paideon_timetable_refuse('TimetableChange_fixed', 'A one-day change is removed, not edited');
    END IF;
    IF OLD."date" < paideon_timetable_today() THEN
      PERFORM paideon_timetable_refuse('TimetableChange_passed', 'The date has passed');
    END IF;
    IF NEW."removedAt" IS NOT NULL THEN RETURN NEW; END IF;
  ELSIF NEW."date" < paideon_timetable_today() THEN
    PERFORM paideon_timetable_refuse('TimetableChange_passed', 'The date has passed');
  END IF;
  IF NOT paideon_timetable_live_entry(NEW."entryId", NEW."specialEntryId", NEW."date")
     OR NOT paideon_timetable_live_entry(NEW."otherEntryId", NEW."otherSpecialEntryId", NEW."date") THEN
    PERFORM paideon_timetable_refuse('TimetableChange_lesson', 'The lesson is not on that date');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "TimetableChange_rules" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableChange" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_change();

-- ───── Relief (TIM-26 to TIM-29) ─────
ALTER TABLE "TimetableCoverNeed" ADD CONSTRAINT "TimetableCoverNeed_values" CHECK (
  ("startTime" IS NULL) = ("endTime" IS NULL) AND ("endTime" IS NULL OR "endTime" > "startTime")
  AND ("removedAt" IS NULL) = ("removedById" IS NULL));

CREATE FUNCTION paideon_timetable_cover_need() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_timetable_school_exists(OLD."schoolId") THEN
      PERFORM paideon_timetable_refuse('TimetableCoverNeed_kept', 'An added teacher is removed, not deleted');
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'UPDATE' AND (OLD."removedAt" IS NOT NULL OR (to_jsonb(NEW) - ARRAY['removedAt', 'removedById', 'updatedAt', 'updatedById'])
       <> (to_jsonb(OLD) - ARRAY['removedAt', 'removedById', 'updatedAt', 'updatedById'])) THEN
    PERFORM paideon_timetable_refuse('TimetableCoverNeed_fixed', 'An added teacher is removed, not edited');
  END IF;
  IF NEW."date" < paideon_timetable_today() THEN
    PERFORM paideon_timetable_refuse('TimetableCoverNeed_passed', 'The date has passed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "TimetableCoverNeed_rules" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableCoverNeed" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_cover_need();

ALTER TABLE "TimetableCoverArrangement" ADD CONSTRAINT "TimetableCoverArrangement_outcome" CHECK (
  ("outcome" <> 'RELIEF_TEACHER' OR "staffMemberId" IS NOT NULL)
  AND ("outcome" NOT IN ('JOINED', 'CANCELLED') OR "staffMemberId" IS NULL)
  AND ("outcome" = 'JOINED') = ("joinedPartId" IS NOT NULL)
  AND ("joinedPartId" IS NULL OR "joinedPartId" <> "partId")
  AND ("staffMemberId" IS NULL OR "awayStaffId" IS NULL OR "staffMemberId" <> "awayStaffId")
  AND ("cancelledById" IS NULL OR "cancelledAt" IS NOT NULL));
-- At most one arrangement in force for a date, part and away teacher.
CREATE UNIQUE INDEX "TimetableCoverArrangement_one" ON "TimetableCoverArrangement"
  ("schoolId", "date", "partId", COALESCE("awayStaffId", '00000000-0000-0000-0000-000000000000'::uuid))
  WHERE "cancelledAt" IS NULL;

CREATE FUNCTION paideon_timetable_live_part(p_part uuid, p_date date) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT EXISTS (SELECT 1 FROM "TimetablePart" p WHERE p."id" = p_part
    AND paideon_timetable_live_entry(p."entryId", p."specialEntryId", p_date)
    AND (p."changeId" IS NULL OR EXISTS (SELECT 1 FROM "TimetableChange" c
                                         WHERE c."id" = p."changeId" AND c."date" = p_date AND c."removedAt" IS NULL)))
$$;

CREATE FUNCTION paideon_timetable_cover() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE cancel_only text[] := ARRAY['cancelledAt', 'cancelledById', 'updatedAt', 'updatedById'];
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_timetable_school_exists(OLD."schoolId") THEN
      PERFORM paideon_timetable_refuse('TimetableCoverArrangement_kept', 'Cover is cancelled, not deleted');
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'UPDATE' THEN
    IF OLD."cancelledAt" IS NOT NULL THEN
      PERFORM paideon_timetable_refuse('TimetableCoverArrangement_cancelled_fixed', 'Cancelled cover cannot be changed');
    END IF;
    -- Cover is cancelled whenever the teacher turns out not to be away.
    IF NEW."cancelledAt" IS NOT NULL AND (to_jsonb(NEW) - cancel_only) = (to_jsonb(OLD) - cancel_only) THEN RETURN NEW; END IF;
    IF NEW."date" <> OLD."date" OR NEW."awayStaffId" IS DISTINCT FROM OLD."awayStaffId" THEN
      PERFORM paideon_timetable_refuse('TimetableCoverArrangement_fixed', 'The date and the teacher away do not change');
    END IF;
  END IF;
  IF NEW."date" < paideon_timetable_today() THEN
    PERFORM paideon_timetable_refuse('TimetableCoverArrangement_passed', 'The date has passed');
  END IF;
  IF NOT paideon_timetable_live_part(NEW."partId", NEW."date")
     OR (NEW."joinedPartId" IS NOT NULL AND NOT paideon_timetable_live_part(NEW."joinedPartId", NEW."date")) THEN
    PERFORM paideon_timetable_refuse('TimetableCoverArrangement_lesson', 'The lesson is not on that date');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "TimetableCoverArrangement_rules" BEFORE INSERT OR UPDATE OR DELETE ON "TimetableCoverArrangement" FOR EACH ROW EXECUTE FUNCTION paideon_timetable_cover();


-- ===== Integrity rules: attendance =====
-- ═════ Attendance ═════
-- Uses paideon_calendar_school_day() from the Calendar.

CREATE FUNCTION paideon_attendance_today() RETURNS date LANGUAGE sql STABLE AS
  $$ SELECT (now() AT TIME ZONE 'Asia/Colombo')::date $$;

CREATE FUNCTION paideon_attendance_refuse(p_constraint text, p_message text) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION '%', p_message USING ERRCODE = 'check_violation', CONSTRAINT = p_constraint;
END $$;

CREATE FUNCTION paideon_attendance_school_exists(p_school uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "School" WHERE "id" = p_school) $$;

-- The closing time in force for a date. Before the first values took effect,
-- the first ones apply.
CREATE FUNCTION paideon_attendance_closing(p_school uuid, p_date date) RETURNS time LANGUAGE sql STABLE AS $$
  SELECT COALESCE(
    (SELECT "closingTime" FROM "AttendanceSettings" WHERE "schoolId" = p_school AND "closingTime" IS NOT NULL
       AND "effectiveFrom" <= p_date ORDER BY "effectiveFrom" DESC LIMIT 1),
    (SELECT "closingTime" FROM "AttendanceSettings" WHERE "schoolId" = p_school AND "closingTime" IS NOT NULL
       ORDER BY "effectiveFrom" LIMIT 1))
$$;

-- Whether a date has passed its closing time (ATT-07, ATT-22).
CREATE FUNCTION paideon_attendance_closed(p_school uuid, p_date date) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT p_date < paideon_attendance_today()
      OR (p_date = paideon_attendance_today()
          AND (now() AT TIME ZONE 'Asia/Colombo')::time >= COALESCE(paideon_attendance_closing(p_school, p_date), TIME '24:00'))
$$;

-- Who is on a class's register for a date (ATT-05).
CREATE FUNCTION paideon_attendance_roll(p_class uuid, p_date date) RETURNS SETOF uuid LANGUAGE sql STABLE AS $$
  SELECT DISTINCT m."studentId" FROM "ClassMembership" m JOIN "Student" s ON s."id" = m."studentId"
  WHERE m."classId" = p_class AND m."startDate" <= p_date AND (m."endDate" IS NULL OR m."endDate" >= p_date)
    AND s."state" IN ('ACTIVE', 'LEFT')
$$;

-- ───── Settings (ATT-20, ATT-31) ─────
ALTER TABLE "AttendanceSettings" ADD CONSTRAINT "AttendanceSettings_times" CHECK (
  num_nonnulls("lateTime", "reminderTime", "closingTime") = 0
  OR (num_nonnulls("lateTime", "reminderTime", "closingTime") = 3 AND "lateTime" < "reminderTime" AND "reminderTime" < "closingTime"));
ALTER TABLE "AttendanceSettings" ADD CONSTRAINT "AttendanceSettings_flags"
  CHECK ("lowestPercentage" BETWEEN 1 AND 100 AND "absencesInARow" >= 1);

-- Once registers exist, a change of times applies from the next day.
CREATE FUNCTION paideon_attendance_settings() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE today date := paideon_attendance_today(); school uuid; used boolean;
BEGIN
  school := CASE WHEN TG_OP = 'DELETE' THEN OLD."schoolId" ELSE NEW."schoolId" END;
  IF NOT paideon_attendance_school_exists(school) THEN RETURN OLD; END IF;
  used := EXISTS (SELECT 1 FROM "AttendanceRegister" WHERE "schoolId" = school);
  IF NOT used THEN RETURN CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END; END IF;
  IF TG_OP = 'DELETE' THEN
    IF OLD."effectiveFrom" <= today THEN
      PERFORM paideon_attendance_refuse('AttendanceSettings_kept', 'Earlier values are kept for earlier dates');
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'UPDATE' AND (OLD."effectiveFrom" <= today OR NEW."effectiveFrom" <= today)
       AND (NEW."effectiveFrom", NEW."lateTime", NEW."reminderTime", NEW."closingTime")
           IS DISTINCT FROM (OLD."effectiveFrom", OLD."lateTime", OLD."reminderTime", OLD."closingTime") THEN
    PERFORM paideon_attendance_refuse('AttendanceSettings_kept', 'A change of times applies from the next day');
  END IF;
  -- A new row dated today or earlier may carry the times already in force.
  IF TG_OP = 'INSERT' AND NEW."effectiveFrom" <= today AND NOT EXISTS (
       SELECT 1 FROM (SELECT "lateTime", "reminderTime", "closingTime" FROM "AttendanceSettings"
                      WHERE "schoolId" = school AND "effectiveFrom" <= NEW."effectiveFrom" AND "closingTime" IS NOT NULL
                      ORDER BY "effectiveFrom" DESC LIMIT 1) c
       WHERE (c."lateTime", c."reminderTime", c."closingTime") IS NOT DISTINCT FROM (NEW."lateTime", NEW."reminderTime", NEW."closingTime")) THEN
    PERFORM paideon_attendance_refuse('AttendanceSettings_kept', 'A change of times applies from the next day');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AttendanceSettings_rules" BEFORE INSERT OR UPDATE OR DELETE ON "AttendanceSettings" FOR EACH ROW EXECUTE FUNCTION paideon_attendance_settings();

-- ───── Registers (ATT-01, ATT-02, ATT-06, ATT-20) ─────
ALTER TABLE "AttendanceRegister" ADD CONSTRAINT "AttendanceRegister_version" CHECK ("version" >= 1);

CREATE FUNCTION paideon_attendance_register() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_attendance_school_exists(OLD."schoolId") THEN
      PERFORM paideon_attendance_refuse('AttendanceRegister_kept', 'Registers are never deleted');
    END IF;
    RETURN OLD;
  END IF;
  -- Depth 1 is a write by the application, which never sets completedAt.
  IF pg_trigger_depth() = 1 AND NEW."completedAt" IS DISTINCT FROM (CASE WHEN TG_OP = 'UPDATE' THEN OLD."completedAt" END) THEN
    PERFORM paideon_attendance_refuse('AttendanceRegister_completed', 'The database records when a register is complete');
  END IF;
  IF TG_OP = 'UPDATE' THEN
    IF NEW."classId" <> OLD."classId" OR NEW."date" <> OLD."date" OR NEW."version" < OLD."version"
       OR (OLD."completedAt" IS NOT NULL AND NEW."completedAt" IS DISTINCT FROM OLD."completedAt") THEN
      PERFORM paideon_attendance_refuse('AttendanceRegister_fixed', 'The class, date and completion of a register do not change');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."date" > paideon_attendance_today()
     OR NOT EXISTS (SELECT 1 FROM "SchoolClass" c JOIN "AcademicYear" y ON y."id" = c."academicYearId"
                    WHERE c."id" = NEW."classId" AND NEW."date" BETWEEN y."startDate" AND y."endDate")
     OR NOT paideon_calendar_school_day(NEW."schoolId", NEW."classId", NEW."date") THEN
    PERFORM paideon_attendance_refuse('AttendanceRegister_school_day', 'A register is only for a school day of the class, today or earlier');
  END IF;
  IF paideon_attendance_closing(NEW."schoolId", NEW."date") IS NULL THEN
    PERFORM paideon_attendance_refuse('AttendanceRegister_settings', 'The school has not set its attendance times');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AttendanceRegister_rules" BEFORE INSERT OR UPDATE OR DELETE ON "AttendanceRegister" FOR EACH ROW EXECUTE FUNCTION paideon_attendance_register();

-- ───── Marks (ATT-10 to ATT-15, ATT-19, ATT-22, ATT-24) ─────
-- The same rules hold for a mark, a proposed mark and a planned excuse.
ALTER TABLE "AttendanceMark" ADD CONSTRAINT "AttendanceMark_excuse" CHECK (
  ("status" = 'EXCUSED') = ("excuseReason" IS NOT NULL)
  AND ("excuseReason" IS DISTINCT FROM 'OTHER' OR COALESCE(btrim("note"), '') <> '')
  AND ("excuseReason" IS DISTINCT FROM 'MEDICAL' OR "note" IS NULL));
ALTER TABLE "AttendanceMark" ADD CONSTRAINT "AttendanceMark_times" CHECK (
  ("status" IN ('PRESENT', 'LATE') OR num_nonnulls("arrivalTime", "leftEarlyTime", "leftEarlyReason") = 0)
  AND ("leftEarlyTime" IS NULL) = ("leftEarlyReason" IS NULL)
  AND ("leftEarlyReason" IS NULL OR btrim("leftEarlyReason") <> '')
  AND ("leftEarlyTime" IS NULL OR "arrivalTime" IS NULL OR "leftEarlyTime" >= "arrivalTime"));
ALTER TABLE "AttendanceMark" ADD CONSTRAINT "AttendanceMark_recorded_by" CHECK ("createdById" IS NOT NULL);

CREATE FUNCTION paideon_attendance_values(m "AttendanceMark") RETURNS jsonb LANGUAGE sql IMMUTABLE AS $$
  SELECT jsonb_build_object('status', m."status", 'excuseReason', m."excuseReason", 'note', m."note",
    'arrivalTime', m."arrivalTime", 'leftEarlyTime', m."leftEarlyTime", 'leftEarlyReason', m."leftEarlyReason")
$$;

CREATE FUNCTION paideon_attendance_mark() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE reg "AttendanceRegister"%ROWTYPE; needs_reason boolean;
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_attendance_school_exists(OLD."schoolId") THEN
      PERFORM paideon_attendance_refuse('AttendanceMark_kept', 'Marks are never deleted');
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'UPDATE' THEN
    IF NEW."registerId" <> OLD."registerId" OR NEW."studentId" <> OLD."studentId" OR NEW."createdById" IS DISTINCT FROM OLD."createdById" THEN
      PERFORM paideon_attendance_refuse('AttendanceMark_fixed', 'A mark stays with its register and student');
    END IF;
    IF paideon_attendance_values(NEW) = paideon_attendance_values(OLD) THEN RETURN NEW; END IF;
    IF NEW."updatedById" IS NULL THEN
      PERFORM paideon_attendance_refuse('AttendanceMark_recorded_by', 'Every change is made by a person');
    END IF;
  END IF;
  SELECT * INTO reg FROM "AttendanceRegister" WHERE "id" = NEW."registerId";
  IF NOT paideon_calendar_school_day(NEW."schoolId", reg."classId", reg."date") THEN
    PERFORM paideon_attendance_refuse('AttendanceRegister_school_day', 'The date is not a school day for the class');
  END IF;
  IF TG_OP = 'INSERT' AND NEW."studentId" NOT IN (SELECT paideon_attendance_roll(reg."classId", reg."date")) THEN
    PERFORM paideon_attendance_refuse('AttendanceMark_not_on_register', 'The student is not on the register for the date');
  END IF;
  -- After closing, or in an ended year, a reason is needed (ATT-08, ATT-22).
  needs_reason := paideon_attendance_closed(NEW."schoolId", reg."date")
    OR EXISTS (SELECT 1 FROM "SchoolClass" c JOIN "AcademicYear" y ON y."id" = c."academicYearId"
               WHERE c."id" = reg."classId" AND y."endDate" < paideon_attendance_today());
  IF needs_reason AND COALESCE(btrim(NEW."changeReason"), '') = '' THEN
    PERFORM paideon_attendance_refuse('AttendanceMark_reason', 'A reason is needed after the closing time');
  END IF;
  IF NEW."changeRequestId" IS NOT NULL AND NOT EXISTS (
       SELECT 1 FROM "AttendanceCorrectionRequest" q WHERE q."id" = NEW."changeRequestId" AND q."schoolId" = NEW."schoolId"
         AND q."studentId" = NEW."studentId" AND q."classId" = reg."classId" AND q."date" = reg."date"
         AND q."state" IN ('WAITING', 'APPROVED')) THEN
    PERFORM paideon_attendance_refuse('AttendanceMark_request', 'The request is not for this mark or is no longer waiting');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AttendanceMark_rules" BEFORE INSERT OR UPDATE OR DELETE ON "AttendanceMark" FOR EACH ROW EXECUTE FUNCTION paideon_attendance_mark();

-- Writes the history of a change, closes a waiting request that a direct
-- correction overtakes, and empties the two pass-through fields.
CREATE FUNCTION paideon_attendance_history() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE reg "AttendanceRegister"%ROWTYPE; closed boolean; changed boolean; before jsonb;
BEGIN
  IF TG_OP = 'INSERT' THEN
    changed := true;
  ELSE
    before := paideon_attendance_values(OLD);
    changed := paideon_attendance_values(NEW) <> before;
  END IF;
  IF changed THEN
    SELECT * INTO reg FROM "AttendanceRegister" WHERE "id" = NEW."registerId";
    closed := paideon_attendance_closed(NEW."schoolId", reg."date");
    -- A first entry is history only when it is made after closing.
    IF TG_OP = 'UPDATE' OR closed THEN
      INSERT INTO "AttendanceMarkChange" ("id", "schoolId", "markId", "oldValues", "newValues", "changedById", "changedAt", "reason", "requestId")
      VALUES (gen_random_uuid(), NEW."schoolId", NEW."id", before, paideon_attendance_values(NEW),
              (CASE WHEN TG_OP = 'UPDATE' THEN NEW."updatedById" ELSE NEW."createdById" END)::uuid,
              clock_timestamp(), NEW."changeReason", NEW."changeRequestId");
    END IF;
    IF closed THEN
      UPDATE "AttendanceCorrectionRequest" SET "state" = 'CLOSED'
      WHERE "schoolId" = NEW."schoolId" AND "studentId" = NEW."studentId" AND "date" = reg."date" AND "state" = 'WAITING'
        AND "id" IS DISTINCT FROM NEW."changeRequestId";
    END IF;
  END IF;
  IF NEW."changeReason" IS NOT NULL OR NEW."changeRequestId" IS NOT NULL THEN
    UPDATE "AttendanceMark" SET "changeReason" = NULL, "changeRequestId" = NULL WHERE "id" = NEW."id";
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "AttendanceMark_history" AFTER INSERT OR UPDATE ON "AttendanceMark" FOR EACH ROW EXECUTE FUNCTION paideon_attendance_history();

-- Set when every student on the register first has a status; never cleared.
-- Looked at after marks are added and after each save of the register.
CREATE FUNCTION paideon_attendance_complete() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE reg "AttendanceRegister"%ROWTYPE;
BEGIN
  SELECT * INTO reg FROM "AttendanceRegister"
  WHERE "id" = (CASE WHEN TG_TABLE_NAME = 'AttendanceRegister' THEN to_jsonb(NEW) ->> 'id' ELSE to_jsonb(NEW) ->> 'registerId' END)::uuid;
  IF reg."completedAt" IS NULL AND NOT EXISTS (
       SELECT 1 FROM paideon_attendance_roll(reg."classId", reg."date") AS r(student)
       WHERE NOT EXISTS (SELECT 1 FROM "AttendanceMark" m WHERE m."registerId" = reg."id" AND m."studentId" = r.student)) THEN
    UPDATE "AttendanceRegister" SET "completedAt" = now() WHERE "id" = reg."id";
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "AttendanceMark_completes" AFTER INSERT ON "AttendanceMark" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_attendance_complete();
CREATE CONSTRAINT TRIGGER "AttendanceRegister_completes" AFTER INSERT OR UPDATE OF "version" ON "AttendanceRegister" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_attendance_complete();

CREATE FUNCTION paideon_attendance_change_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' AND NOT paideon_attendance_school_exists(OLD."schoolId") THEN RETURN OLD; END IF;
  PERFORM paideon_attendance_refuse('AttendanceMarkChange_kept', 'A change cannot be edited or removed');
  RETURN NULL;
END $$;
CREATE TRIGGER "AttendanceMarkChange_kept" BEFORE UPDATE OR DELETE ON "AttendanceMarkChange" FOR EACH ROW EXECUTE FUNCTION paideon_attendance_change_kept();

-- ───── Correction requests (ATT-23) ─────
ALTER TABLE "AttendanceCorrectionRequest" ADD CONSTRAINT "AttendanceCorrectionRequest_excuse" CHECK (
  ("status" = 'EXCUSED') = ("excuseReason" IS NOT NULL)
  AND ("excuseReason" IS DISTINCT FROM 'OTHER' OR COALESCE(btrim("note"), '') <> '')
  AND ("excuseReason" IS DISTINCT FROM 'MEDICAL' OR "note" IS NULL));
ALTER TABLE "AttendanceCorrectionRequest" ADD CONSTRAINT "AttendanceCorrectionRequest_times" CHECK (
  ("status" IN ('PRESENT', 'LATE') OR num_nonnulls("arrivalTime", "leftEarlyTime", "leftEarlyReason") = 0)
  AND ("leftEarlyTime" IS NULL) = ("leftEarlyReason" IS NULL)
  AND ("leftEarlyReason" IS NULL OR btrim("leftEarlyReason") <> '')
  AND ("leftEarlyTime" IS NULL OR "arrivalTime" IS NULL OR "leftEarlyTime" >= "arrivalTime"));
ALTER TABLE "AttendanceCorrectionRequest" ADD CONSTRAINT "AttendanceCorrectionRequest_decision" CHECK (
  btrim("reason") <> ''
  AND ("state" IN ('APPROVED', 'REJECTED')) = ("decidedById" IS NOT NULL)
  AND ("decidedById" IS NULL) = ("decidedAt" IS NULL)
  AND ("decidedById" IS NULL OR "decidedById" <> "requestedById")
  AND ("state" = 'REJECTED') = (COALESCE(btrim("rejectionReason"), '') <> ''));
CREATE UNIQUE INDEX "AttendanceCorrectionRequest_one_waiting"
  ON "AttendanceCorrectionRequest"("schoolId", "studentId", "date") WHERE "state" = 'WAITING';

CREATE FUNCTION paideon_attendance_request() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE decided text[] := ARRAY['state', 'decidedById', 'decidedAt', 'rejectionReason', 'updatedAt', 'updatedById'];
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_attendance_school_exists(OLD."schoolId") THEN
      PERFORM paideon_attendance_refuse('AttendanceCorrectionRequest_kept', 'Requests are kept');
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'UPDATE' THEN
    IF OLD."state" <> 'WAITING' OR (to_jsonb(NEW) - decided) <> (to_jsonb(OLD) - decided) THEN
      PERFORM paideon_attendance_refuse('AttendanceCorrectionRequest_fixed', 'Only a waiting request is decided or withdrawn');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."state" <> 'WAITING' OR NOT paideon_attendance_closed(NEW."schoolId", NEW."date") THEN
    PERFORM paideon_attendance_refuse('AttendanceCorrectionRequest_new', 'A request waits, and is made after the closing time');
  END IF;
  IF NOT paideon_calendar_school_day(NEW."schoolId", NEW."classId", NEW."date")
     OR NEW."studentId" NOT IN (SELECT paideon_attendance_roll(NEW."classId", NEW."date")) THEN
    PERFORM paideon_attendance_refuse('AttendanceMark_not_on_register', 'The student is not on the register for the date');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AttendanceCorrectionRequest_rules" BEFORE INSERT OR UPDATE OR DELETE ON "AttendanceCorrectionRequest" FOR EACH ROW EXECUTE FUNCTION paideon_attendance_request();

-- ───── Planned excuses (ATT-16) ─────
ALTER TABLE "AttendancePlannedExcuse" ADD CONSTRAINT "AttendancePlannedExcuse_values" CHECK (
  "status" IN ('EXCUSED', 'OFFICIAL_DUTY')
  AND ("status" = 'EXCUSED') = ("excuseReason" IS NOT NULL)
  AND ("excuseReason" IS DISTINCT FROM 'OTHER' OR COALESCE(btrim("note"), '') <> '')
  AND ("excuseReason" IS DISTINCT FROM 'MEDICAL' OR "note" IS NULL)
  AND "lastDate" >= "firstDate"
  AND ("cancelledAt" IS NULL) = ("cancelledById" IS NULL));
ALTER TABLE "AttendancePlannedExcuse" ADD CONSTRAINT "AttendancePlannedExcuse_no_overlap" EXCLUDE USING gist
  ("schoolId" WITH =, "studentId" WITH =, daterange("firstDate", "lastDate", '[]') WITH &&) WHERE ("cancelledAt" IS NULL);

CREATE FUNCTION paideon_attendance_excuse() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE cancel text[] := ARRAY['cancelledAt', 'cancelledById', 'updatedAt', 'updatedById'];
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_attendance_school_exists(OLD."schoolId") THEN
      PERFORM paideon_attendance_refuse('AttendancePlannedExcuse_kept', 'A planned excuse is cancelled, not deleted');
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'UPDATE' THEN
    IF OLD."cancelledAt" IS NOT NULL OR (to_jsonb(NEW) - cancel) <> (to_jsonb(OLD) - cancel) THEN
      PERFORM paideon_attendance_refuse('AttendancePlannedExcuse_fixed', 'A planned excuse is cancelled, not edited');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."firstDate" < paideon_attendance_today()
     OR NOT EXISTS (SELECT 1 FROM "Student" s WHERE s."id" = NEW."studentId" AND s."state" = 'ACTIVE') THEN
    PERFORM paideon_attendance_refuse('AttendancePlannedExcuse_new', 'An excuse is for an active student, from today onwards');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AttendancePlannedExcuse_rules" BEFORE INSERT OR UPDATE OR DELETE ON "AttendancePlannedExcuse" FOR EACH ROW EXECUTE FUNCTION paideon_attendance_excuse();

-- ───── Relief class teachers (ATT-18) ─────
ALTER TABLE "RegisterReliefAssignment" ADD CONSTRAINT "RegisterReliefAssignment_dates" CHECK ("endDate" >= "startDate");

CREATE FUNCTION paideon_attendance_relief() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE ending text[] := ARRAY['endDate', 'updatedAt', 'updatedById'];
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF (to_jsonb(NEW) - ending) <> (to_jsonb(OLD) - ending) OR NEW."endDate" > OLD."endDate"
       OR (NEW."endDate" <> OLD."endDate" AND OLD."endDate" < paideon_attendance_today()) THEN
      PERFORM paideon_attendance_refuse('RegisterReliefAssignment_fixed', 'A running assignment is only ended early');
    END IF;
    RETURN NEW;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM "StaffMember" m JOIN "Person" p ON p."id" = m."personId" JOIN "Account" a ON a."personId" = p."id"
                 WHERE m."id" = NEW."staffMemberId" AND m."state" = 'ACTIVE' AND p."personType" = 'TEACHER') THEN
    PERFORM paideon_attendance_refuse('RegisterReliefAssignment_teacher', 'The relief class teacher is an active teacher with an account');
  END IF;
  IF EXISTS (SELECT 1 FROM "StaffMember" m JOIN "Account" a ON a."personId" = m."personId"
             WHERE m."id" = NEW."staffMemberId" AND a."id" = NEW."createdById") THEN
    PERFORM paideon_attendance_refuse('RegisterReliefAssignment_self', 'Nobody assigns themselves');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "RegisterReliefAssignment_rules" BEFORE INSERT OR UPDATE ON "RegisterReliefAssignment" FOR EACH ROW EXECUTE FUNCTION paideon_attendance_relief();

-- ───── STU-29: no undoing a promotion once attendance is taken in the new year ─────
CREATE FUNCTION paideon_attendance_promotion_undo() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."status" = 'UNDONE' AND OLD."status" <> 'UNDONE' AND EXISTS (
       SELECT 1 FROM "AttendanceMark" m
       JOIN "AttendanceRegister" r ON r."id" = m."registerId"
       JOIN "SchoolClass" c ON c."id" = r."classId"
       WHERE m."schoolId" = NEW."schoolId" AND c."academicYearId" = NEW."toYearId") THEN
    PERFORM paideon_attendance_refuse('StudentPromotion_attendance_taken', 'Attendance has been taken in the new year');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StudentPromotion_attendance_taken" BEFORE UPDATE ON "StudentPromotion" FOR EACH ROW EXECUTE FUNCTION paideon_attendance_promotion_undo();


-- ===== Integrity rules: academics =====
-- Academics integrity rules (ACA-01 to ACA-32).
-- This file uses only its own functions: files are applied in name order at the
-- final assembly, so it can run before the other modules' SQL.

CREATE FUNCTION paideon_academics_today() RETURNS date LANGUAGE sql STABLE AS
  $$ SELECT (now() AT TIME ZONE 'Asia/Colombo')::date $$;

CREATE FUNCTION paideon_academics_refuse(p_constraint text, p_message text) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION '%', p_message USING ERRCODE = 'check_violation', CONSTRAINT = p_constraint;
END $$;

CREATE FUNCTION paideon_academics_school_exists(p_school uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "School" WHERE "id" = p_school) $$;

-- Nothing is deleted, apart from a whole school (ADM-33) and a draft student who
-- is discarded. The arguments are pairs of parent table and column: a row also
-- goes when its parent goes.
CREATE FUNCTION paideon_academics_kept() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb := to_jsonb(OLD); i int := 0; present boolean;
BEGIN
  IF NOT paideon_academics_school_exists(OLD."schoolId") THEN RETURN OLD; END IF;
  WHILE i < TG_NARGS LOOP
    IF r ->> TG_ARGV[i + 1] IS NOT NULL THEN
      EXECUTE format('SELECT EXISTS (SELECT 1 FROM %I WHERE "id" = $1)', TG_ARGV[i])
        INTO present USING (r ->> TG_ARGV[i + 1])::uuid;
      IF NOT present THEN RETURN OLD; END IF;
    END IF;
    i := i + 2;
  END LOOP;
  PERFORM paideon_academics_refuse(TG_TABLE_NAME || '_kept', 'This record is kept, not deleted');
  RETURN NULL;
END $$;

CREATE FUNCTION paideon_academics_never_changed() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  PERFORM paideon_academics_refuse(TG_TABLE_NAME || '_fixed', 'This record is never changed');
  RETURN NULL;
END $$;

-- The columns named as arguments keep their first value.
CREATE FUNCTION paideon_academics_columns_fixed() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE col text;
BEGIN
  FOREACH col IN ARRAY TG_ARGV LOOP
    IF to_jsonb(NEW) -> col IS DISTINCT FROM to_jsonb(OLD) -> col THEN
      PERFORM paideon_academics_refuse(TG_TABLE_NAME || '_fixed', col || ' cannot be changed');
    END IF;
  END LOOP;
  RETURN NEW;
END $$;

-- A group is known by its ID in the timetable (TIM-05).
CREATE FUNCTION paideon_academics_group_exists(p_school uuid, p_group uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "TimetablePart" WHERE "schoolId" = p_school AND "groupId" = p_group) $$;

-- The class of a student in a year: the class on the date, else the latest class
-- of the year, else the class an approved promotion gives them.
CREATE FUNCTION paideon_academics_student_class(p_student uuid, p_year uuid, p_date date) RETURNS uuid LANGUAGE sql STABLE AS $$
  SELECT COALESCE(
    (SELECT m."classId" FROM "ClassMembership" m JOIN "SchoolClass" c ON c."id" = m."classId"
      WHERE m."studentId" = p_student AND c."academicYearId" = p_year
        AND (m."endDate" IS NULL OR m."endDate" >= m."startDate")
      ORDER BY (m."startDate" <= p_date AND (m."endDate" IS NULL OR m."endDate" >= p_date)) DESC, m."startDate" DESC
      LIMIT 1),
    (SELECT i."toClassId" FROM "StudentPromotionItem" i JOIN "StudentPromotion" p ON p."id" = i."promotionId"
      WHERE i."studentId" = p_student AND p."toYearId" = p_year AND p."status" = 'APPROVED' AND i."toClassId" IS NOT NULL
      LIMIT 1))
$$;

-- The subject list of a student's own grade and stream.
CREATE FUNCTION paideon_academics_student_list(p_student uuid, p_year uuid, p_date date) RETURNS uuid LANGUAGE sql STABLE AS $$
  SELECT l."id" FROM "SchoolClass" c
  JOIN "AcademicSubjectList" l ON l."academicYearId" = p_year AND l."gradeId" = c."gradeId"
    AND l."streamId" IS NOT DISTINCT FROM c."streamId"
  WHERE c."id" = paideon_academics_student_class(p_student, p_year, p_date)
$$;

-- ACA-01 and ACA-03: on the student's own list, or, when the school allows it,
-- on another stream's list of the same grade.
CREATE FUNCTION paideon_academics_can_take(p_school uuid, p_student uuid, p_year uuid, p_subject uuid, p_date date)
RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT EXISTS (
    SELECT 1 FROM "SchoolClass" c
    JOIN "AcademicSubjectList" l ON l."academicYearId" = p_year AND l."gradeId" = c."gradeId"
    JOIN "AcademicSubjectListEntry" e ON e."listId" = l."id" AND e."subjectId" = p_subject
    WHERE c."id" = paideon_academics_student_class(p_student, p_year, p_date)
      AND (l."streamId" IS NOT DISTINCT FROM c."streamId"
           OR (c."streamId" IS NOT NULL AND l."streamId" IS NOT NULL
               AND EXISTS (SELECT 1 FROM "AcademicSettings" s WHERE s."schoolId" = p_school AND s."subjectsOutsideStream"))))
$$;

-- ───── Subject lists (ACA-01, ACA-02) ─────
CREATE UNIQUE INDEX "AcademicSubjectList_one" ON "AcademicSubjectList"
  ("schoolId", "academicYearId", "gradeId", "streamId") NULLS NOT DISTINCT;
CREATE TRIGGER "AcademicSubjectList_fixed" BEFORE UPDATE ON "AcademicSubjectList" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('academicYearId', 'gradeId', 'streamId');
CREATE TRIGGER "AcademicSubjectList_kept" BEFORE DELETE ON "AcademicSubjectList" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept();

ALTER TABLE "AcademicChoiceGroup" ADD CONSTRAINT "AcademicChoiceGroup_name" CHECK (btrim("name") <> '');
ALTER TABLE "AcademicChoiceGroup" ADD CONSTRAINT "AcademicChoiceGroup_range" CHECK (
  "least" >= 0 AND "most" >= 1 AND "least" <= "most");
CREATE UNIQUE INDEX "AcademicChoiceGroup_name_once" ON "AcademicChoiceGroup"("listId", lower(btrim("name")));

-- A compulsory subject is in no group; every other subject is in one.
ALTER TABLE "AcademicSubjectListEntry" ADD CONSTRAINT "AcademicSubjectListEntry_group" CHECK (
  "compulsory" = ("choiceGroupId" IS NULL));
ALTER TABLE "AcademicSubjectListEntry" ADD CONSTRAINT "AcademicSubjectListEntry_places" CHECK (
  "places" IS NULL OR "places" >= 1);

-- ADM-14: the grade must offer the subject.
CREATE FUNCTION paideon_academics_entry_offered() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF NEW."subjectId" = OLD."subjectId" AND NEW."listId" = OLD."listId" THEN RETURN NEW; END IF;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM "AcademicSubjectList" l JOIN "SubjectGrade" g ON g."gradeId" = l."gradeId"
                 WHERE l."id" = NEW."listId" AND g."subjectId" = NEW."subjectId") THEN
    PERFORM paideon_academics_refuse('AcademicSubjectListEntry_offered', 'The grade does not offer this subject');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicSubjectListEntry_offered" BEFORE INSERT OR UPDATE ON "AcademicSubjectListEntry" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_entry_offered();

ALTER TABLE "AcademicBlockedPair" ADD CONSTRAINT "AcademicBlockedPair_two" CHECK ("subjectAId" <> "subjectBId");
CREATE UNIQUE INDEX "AcademicBlockedPair_once" ON "AcademicBlockedPair"
  ("listId", LEAST("subjectAId", "subjectBId"), GREATEST("subjectAId", "subjectBId"));

-- ───── Subject choices (ACA-02 to ACA-05) ─────
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_dates" CHECK (
  "endDate" IS NULL OR "endDate" >= "startDate" - 1);
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_removed" CHECK (
  ("removedAt" IS NULL) = ("removedById" IS NULL));
-- At most one current choice for a subject and year, on any day.
ALTER TABLE "AcademicSubjectChoice" ADD CONSTRAINT "AcademicSubjectChoice_one_current" EXCLUDE USING gist
  ("studentId" WITH =, "academicYearId" WITH =, "subjectId" WITH =, daterange("startDate", "endDate" + 1) WITH &&)
  WHERE ("removedAt" IS NULL);

-- History is kept: a choice is ended or removed, never rewritten.
CREATE TRIGGER "AcademicSubjectChoice_fixed" BEFORE UPDATE ON "AcademicSubjectChoice" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed(
    'studentId', 'academicYearId', 'subjectId', 'medium', 'startDate', 'recordedById', 'submissionId');
CREATE FUNCTION paideon_academics_choice_removed() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."removedAt" IS NOT NULL AND (NEW."removedAt" IS NULL OR NEW."endDate" IS DISTINCT FROM OLD."endDate") THEN
    PERFORM paideon_academics_refuse('AcademicSubjectChoice_removed_fixed', 'A removed choice stays removed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicSubjectChoice_removed_fixed" BEFORE UPDATE ON "AcademicSubjectChoice" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_choice_removed();
CREATE TRIGGER "AcademicSubjectChoice_kept" BEFORE DELETE ON "AcademicSubjectChoice" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('Student', 'studentId');

-- The subject is on the student's list, and the choice does not pass a group's
-- most or break a marked pair. Only the subject being added is judged, so that a
-- list changed afterwards never blocks ending a choice.
CREATE FUNCTION paideon_academics_choice_rules() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE c "AcademicSubjectChoice"%ROWTYPE; own uuid; span daterange; grp uuid; group_most int;
BEGIN
  IF TG_OP = 'UPDATE' THEN
    -- Only a longer choice is judged again.
    IF NOT ((OLD."endDate" IS NOT NULL AND NEW."endDate" IS NULL) OR COALESCE(NEW."endDate" > OLD."endDate", false)) THEN
      RETURN NULL;
    END IF;
  END IF;
  SELECT * INTO c FROM "AcademicSubjectChoice" WHERE "id" = NEW."id";
  IF NOT FOUND OR c."removedAt" IS NOT NULL THEN RETURN NULL; END IF;
  PERFORM pg_advisory_xact_lock(hashtextextended('AcademicChoice:' || c."studentId", 0));
  IF TG_OP = 'INSERT' AND NOT paideon_academics_can_take(c."schoolId", c."studentId", c."academicYearId", c."subjectId", c."startDate") THEN
    PERFORM paideon_academics_refuse('AcademicSubjectChoice_list', 'The subject is not on the student''s list');
  END IF;
  span := daterange(c."startDate", c."endDate" + 1);
  own := paideon_academics_student_list(c."studentId", c."academicYearId", c."startDate");
  IF own IS NULL OR isempty(span) THEN RETURN NULL; END IF;
  IF EXISTS (
    SELECT 1 FROM "AcademicBlockedPair" b
    JOIN "AcademicSubjectChoice" o ON o."subjectId" = CASE WHEN b."subjectAId" = c."subjectId" THEN b."subjectBId" ELSE b."subjectAId" END
    WHERE b."listId" = own AND c."subjectId" IN (b."subjectAId", b."subjectBId")
      AND o."studentId" = c."studentId" AND o."academicYearId" = c."academicYearId" AND o."removedAt" IS NULL
      AND daterange(o."startDate", o."endDate" + 1) && span) THEN
    PERFORM paideon_academics_refuse('AcademicSubjectChoice_blocked_pair', 'These two subjects cannot be taken together');
  END IF;
  SELECT g."id", g."most" INTO grp, group_most FROM "AcademicSubjectListEntry" e
    JOIN "AcademicChoiceGroup" g ON g."id" = e."choiceGroupId"
    WHERE e."listId" = own AND e."subjectId" = c."subjectId";
  -- The number in force only rises on a day when a choice starts.
  IF grp IS NOT NULL AND EXISTS (
    SELECT 1 FROM (
      SELECT c."startDate" AS day
      UNION SELECT o."startDate" FROM "AcademicSubjectChoice" o
        WHERE o."studentId" = c."studentId" AND o."academicYearId" = c."academicYearId" AND o."removedAt" IS NULL
          AND span @> o."startDate") d
    WHERE (SELECT count(*) FROM "AcademicSubjectChoice" o
           JOIN "AcademicSubjectListEntry" e ON e."listId" = own AND e."subjectId" = o."subjectId" AND e."choiceGroupId" = grp
           WHERE o."studentId" = c."studentId" AND o."academicYearId" = c."academicYearId" AND o."removedAt" IS NULL
             AND daterange(o."startDate", o."endDate" + 1) @> d.day) > group_most) THEN
    PERFORM paideon_academics_refuse('AcademicSubjectChoice_group_most', 'The group allows no more subjects');
  END IF;
  RETURN NULL;
END $$;
-- Deferred: a class membership made in the same transaction must count.
CREATE CONSTRAINT TRIGGER "AcademicSubjectChoice_rules" AFTER INSERT OR UPDATE ON "AcademicSubjectChoice"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_academics_choice_rules();

-- ───── Choice periods and submissions (ACA-06, ACA-07, ACA-32) ─────
ALTER TABLE "AcademicChoicePeriod" ADD CONSTRAINT "AcademicChoicePeriod_closing" CHECK (
  "closingDate" >= ("openedAt" AT TIME ZONE 'Asia/Colombo')::date);
ALTER TABLE "AcademicChoicePeriod" ADD CONSTRAINT "AcademicChoicePeriod_closed" CHECK (
  ("closedAt" IS NULL OR "closedAt" >= "openedAt") AND ("closedById" IS NULL OR "closedAt" IS NOT NULL));

CREATE FUNCTION paideon_academics_period() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NOT EXISTS (SELECT 1 FROM "AcademicSubjectList" l WHERE l."academicYearId" = NEW."academicYearId"
                   AND l."gradeId" = NEW."gradeId" AND (NEW."streamId" IS NULL OR l."streamId" = NEW."streamId")) THEN
      PERFORM paideon_academics_refuse('AcademicChoicePeriod_list', 'The grade has no subject list');
    END IF;
  ELSIF OLD."closedAt" IS NOT NULL AND (NEW."closedAt" IS DISTINCT FROM OLD."closedAt"
                                        OR NEW."closingDate" <> OLD."closingDate") THEN
    PERFORM paideon_academics_refuse('AcademicChoicePeriod_closed_fixed', 'A closed period stays closed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicChoicePeriod_rules" BEFORE INSERT OR UPDATE ON "AcademicChoicePeriod" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_period();
CREATE TRIGGER "AcademicChoicePeriod_fixed" BEFORE UPDATE ON "AcademicChoicePeriod" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('academicYearId', 'gradeId', 'streamId', 'openedAt');
CREATE TRIGGER "AcademicChoicePeriod_kept" BEFORE DELETE ON "AcademicChoicePeriod" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept();

-- A period closes by itself at the end of its closing date.
CREATE FUNCTION paideon_academics_period_open(p_period uuid) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT EXISTS (SELECT 1 FROM "AcademicChoicePeriod"
                 WHERE "id" = p_period AND "closedAt" IS NULL AND "closingDate" >= paideon_academics_today())
$$;

ALTER TABLE "AcademicChoiceSubmission" ADD CONSTRAINT "AcademicChoiceSubmission_decision" CHECK (
  ("state" IN ('ACCEPTED', 'RETURNED')) = ("decidedById" IS NOT NULL)
  AND ("decidedById" IS NULL) = ("decidedAt" IS NULL));
ALTER TABLE "AcademicChoiceSubmission" ADD CONSTRAINT "AcademicChoiceSubmission_return_reason" CHECK (
  ("state" = 'RETURNED') = ("returnReason" IS NOT NULL) AND ("returnReason" IS NULL OR btrim("returnReason") <> ''));
CREATE UNIQUE INDEX "AcademicChoiceSubmission_one_waiting" ON "AcademicChoiceSubmission"("periodId", "studentId")
  WHERE "state" = 'WAITING';

CREATE FUNCTION paideon_academics_submission() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE p "AcademicChoicePeriod"%ROWTYPE;
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF OLD."state" <> 'WAITING' AND (NEW."state" <> OLD."state" OR NEW."decidedById" IS DISTINCT FROM OLD."decidedById"
         OR NEW."decidedAt" IS DISTINCT FROM OLD."decidedAt" OR NEW."returnReason" IS DISTINCT FROM OLD."returnReason") THEN
      PERFORM paideon_academics_refuse('AcademicChoiceSubmission_decided', 'The submission is already decided');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."state" <> 'WAITING' THEN
    PERFORM paideon_academics_refuse('AcademicChoiceSubmission_decided', 'A submission starts as waiting');
  END IF;
  IF NOT paideon_academics_period_open(NEW."periodId") THEN
    PERFORM paideon_academics_refuse('AcademicChoiceSubmission_period', 'The choice period is closed');
  END IF;
  IF EXISTS (SELECT 1 FROM "Student" WHERE "id" = NEW."studentId" AND "state" = 'LEFT') THEN
    PERFORM paideon_academics_refuse('AcademicChoiceSubmission_left', 'A student who has left cannot submit choices');
  END IF;
  SELECT * INTO p FROM "AcademicChoicePeriod" WHERE "id" = NEW."periodId";
  IF NOT EXISTS (SELECT 1 FROM "SchoolClass" c
      WHERE c."id" = paideon_academics_student_class(NEW."studentId", p."academicYearId", paideon_academics_today())
        AND c."gradeId" = p."gradeId" AND (p."streamId" IS NULL OR c."streamId" = p."streamId")) THEN
    PERFORM paideon_academics_refuse('AcademicChoiceSubmission_grade', 'The period is not for this student''s grade');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicChoiceSubmission_rules" BEFORE INSERT OR UPDATE ON "AcademicChoiceSubmission" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_submission();
CREATE TRIGGER "AcademicChoiceSubmission_fixed" BEFORE UPDATE ON "AcademicChoiceSubmission" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('periodId', 'studentId');
CREATE TRIGGER "AcademicChoiceSubmission_kept" BEFORE DELETE ON "AcademicChoiceSubmission" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('Student', 'studentId');

-- The subjects of a submission change only while it waits and the period is open.
CREATE FUNCTION paideon_academics_submission_subject_locked() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r "AcademicChoiceSubmissionSubject"%ROWTYPE; s "AcademicChoiceSubmission"%ROWTYPE;
BEGIN
  IF TG_OP = 'DELETE' THEN r := OLD; ELSE r := NEW; END IF;
  SELECT * INTO s FROM "AcademicChoiceSubmission" WHERE "id" = r."submissionId";
  IF NOT FOUND OR NOT paideon_academics_school_exists(r."schoolId") THEN RETURN r; END IF;
  IF s."state" <> 'WAITING' THEN
    PERFORM paideon_academics_refuse('AcademicChoiceSubmission_decided', 'The submission is already decided');
  END IF;
  IF NOT paideon_academics_period_open(s."periodId") THEN
    PERFORM paideon_academics_refuse('AcademicChoiceSubmission_period', 'The choice period is closed');
  END IF;
  RETURN r;
END $$;
CREATE TRIGGER "AcademicChoiceSubmissionSubject_locked" BEFORE INSERT OR UPDATE OR DELETE ON "AcademicChoiceSubmissionSubject"
  FOR EACH ROW EXECUTE FUNCTION paideon_academics_submission_subject_locked();

-- ACA-06: the first to submit gets the place. Only students of the same list
-- are counted, with a subject chosen or waiting.
CREATE FUNCTION paideon_academics_places() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE s "AcademicChoiceSubmission"%ROWTYPE; year uuid; own uuid; limit_places int; used int;
  today date := paideon_academics_today();
BEGIN
  SELECT * INTO s FROM "AcademicChoiceSubmission" WHERE "id" = NEW."submissionId";
  SELECT "academicYearId" INTO year FROM "AcademicChoicePeriod" WHERE "id" = s."periodId";
  own := paideon_academics_student_list(s."studentId", year, today);
  SELECT "places" INTO limit_places FROM "AcademicSubjectListEntry" WHERE "listId" = own AND "subjectId" = NEW."subjectId";
  IF limit_places IS NULL THEN RETURN NULL; END IF;
  PERFORM pg_advisory_xact_lock(hashtextextended('AcademicPlaces:' || own || NEW."subjectId", 0));
  SELECT count(*) INTO used FROM (
    SELECT c."studentId" FROM "AcademicSubjectChoice" c
      WHERE c."academicYearId" = year AND c."subjectId" = NEW."subjectId" AND c."removedAt" IS NULL
        AND (c."endDate" IS NULL OR c."endDate" >= today)
    UNION
    SELECT w."studentId" FROM "AcademicChoiceSubmission" w
      JOIN "AcademicChoicePeriod" p ON p."id" = w."periodId"
      JOIN "AcademicChoiceSubmissionSubject" x ON x."submissionId" = w."id"
      WHERE p."academicYearId" = year AND w."state" = 'WAITING' AND x."subjectId" = NEW."subjectId") t
  WHERE t."studentId" <> s."studentId" AND paideon_academics_student_list(t."studentId", year, today) = own;
  IF used >= limit_places THEN
    PERFORM paideon_academics_refuse('AcademicChoiceSubmission_places', 'The subject has no places left');
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "AcademicChoiceSubmissionSubject_places" AFTER INSERT OR UPDATE ON "AcademicChoiceSubmissionSubject"
  FOR EACH ROW EXECUTE FUNCTION paideon_academics_places();

-- A submission obeys the same list, group and pair rules as a choice.
CREATE FUNCTION paideon_academics_submission_rules() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE s "AcademicChoiceSubmission"%ROWTYPE; x "AcademicChoiceSubmissionSubject"%ROWTYPE; year uuid; own uuid;
  today date := paideon_academics_today();
BEGIN
  SELECT * INTO x FROM "AcademicChoiceSubmissionSubject" WHERE "id" = NEW."id";
  IF NOT FOUND THEN RETURN NULL; END IF;
  SELECT * INTO s FROM "AcademicChoiceSubmission" WHERE "id" = x."submissionId";
  SELECT "academicYearId" INTO year FROM "AcademicChoicePeriod" WHERE "id" = s."periodId";
  IF NOT paideon_academics_can_take(x."schoolId", s."studentId", year, x."subjectId", today) THEN
    PERFORM paideon_academics_refuse('AcademicSubjectChoice_list', 'The subject is not on the student''s list');
  END IF;
  own := paideon_academics_student_list(s."studentId", year, today);
  IF EXISTS (SELECT 1 FROM "AcademicBlockedPair" b
      JOIN "AcademicChoiceSubmissionSubject" o ON o."submissionId" = x."submissionId"
        AND o."subjectId" = CASE WHEN b."subjectAId" = x."subjectId" THEN b."subjectBId" ELSE b."subjectAId" END
      WHERE b."listId" = own AND x."subjectId" IN (b."subjectAId", b."subjectBId")) THEN
    PERFORM paideon_academics_refuse('AcademicSubjectChoice_blocked_pair', 'These two subjects cannot be taken together');
  END IF;
  IF EXISTS (SELECT 1 FROM "AcademicSubjectListEntry" e
      JOIN "AcademicChoiceGroup" g ON g."id" = e."choiceGroupId"
      WHERE e."listId" = own AND e."subjectId" = x."subjectId"
        AND g."most" < (SELECT count(*) FROM "AcademicChoiceSubmissionSubject" o
              JOIN "AcademicSubjectListEntry" f ON f."listId" = own AND f."subjectId" = o."subjectId" AND f."choiceGroupId" = g."id"
              WHERE o."submissionId" = x."submissionId")) THEN
    PERFORM paideon_academics_refuse('AcademicSubjectChoice_group_most', 'The group allows no more subjects');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "AcademicChoiceSubmissionSubject_rules" AFTER INSERT OR UPDATE ON "AcademicChoiceSubmissionSubject"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_academics_submission_rules();

-- ───── ACA-08: promotion carries choices over, and undoing it removes them ─────
-- The database does both, so the API must not.
CREATE FUNCTION paideon_academics_promotion() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."status" = 'PREPARED' AND NEW."status" = 'APPROVED' THEN
    -- A choice carries over when the new list has the subject. Subjects that the
    -- new list's pairs or group limits no longer allow together are all left to
    -- be chosen again. A student who already has a new-year choice is left alone.
    WITH carried AS (
      SELECT DISTINCT ON (c."studentId", c."subjectId")
             c."studentId", c."subjectId", c."medium", l."id" AS "listId", e."choiceGroupId"
      FROM "StudentPromotionItem" i
      JOIN "SchoolClass" k ON k."id" = i."toClassId"
      JOIN "AcademicSubjectList" l ON l."academicYearId" = NEW."toYearId" AND l."gradeId" = k."gradeId"
        AND l."streamId" IS NOT DISTINCT FROM k."streamId"
      JOIN "AcademicYear" f ON f."id" = NEW."fromYearId"
      JOIN "AcademicSubjectChoice" c ON c."studentId" = i."studentId" AND c."academicYearId" = NEW."fromYearId"
        AND c."removedAt" IS NULL AND (c."endDate" IS NULL OR c."endDate" >= f."endDate")
      JOIN "AcademicSubjectListEntry" e ON e."listId" = l."id" AND e."subjectId" = c."subjectId"
      WHERE i."promotionId" = NEW."id" AND i."outcome" IN ('PROMOTE', 'REPEAT')
        AND NOT EXISTS (SELECT 1 FROM "AcademicSubjectChoice" t WHERE t."studentId" = i."studentId"
                        AND t."academicYearId" = NEW."toYearId" AND t."removedAt" IS NULL)
      ORDER BY c."studentId", c."subjectId", c."startDate" DESC
    )
    INSERT INTO "AcademicSubjectChoice"
      ("id", "schoolId", "studentId", "academicYearId", "subjectId", "medium", "startDate", "recordedById", "createdById", "updatedById")
    SELECT gen_random_uuid(), NEW."schoolId", x."studentId", NEW."toYearId", x."subjectId", x."medium", y."startDate",
           NEW."approvedById", NEW."approvedById", NEW."approvedById"
    FROM carried x JOIN "AcademicYear" y ON y."id" = NEW."toYearId"
    WHERE NOT EXISTS (
        SELECT 1 FROM "AcademicBlockedPair" b JOIN carried o ON o."studentId" = x."studentId"
          AND o."subjectId" = CASE WHEN b."subjectAId" = x."subjectId" THEN b."subjectBId" ELSE b."subjectAId" END
        WHERE b."listId" = x."listId" AND x."subjectId" IN (b."subjectAId", b."subjectBId"))
      AND NOT EXISTS (
        SELECT 1 FROM "AcademicChoiceGroup" g WHERE g."id" = x."choiceGroupId"
          AND g."most" < (SELECT count(*) FROM carried o WHERE o."studentId" = x."studentId" AND o."choiceGroupId" = g."id"));
  ELSIF OLD."status" = 'APPROVED' AND NEW."status" = 'UNDONE' THEN
    UPDATE "AcademicSubjectChoice" c
      SET "removedAt" = COALESCE(NEW."undoneAt", now()), "removedById" = NEW."undoneById",
          "updatedById" = NEW."undoneById", "updatedAt" = now()
      WHERE c."academicYearId" = NEW."toYearId" AND c."removedAt" IS NULL
        AND c."studentId" IN (SELECT i."studentId" FROM "StudentPromotionItem" i WHERE i."promotionId" = NEW."id");
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "StudentPromotion_academics" AFTER UPDATE ON "StudentPromotion" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_promotion();

-- ───── Group placements (ACA-10) ─────
ALTER TABLE "AcademicGroupPlacement" ADD CONSTRAINT "AcademicGroupPlacement_dates" CHECK (
  "endDate" IS NULL OR "endDate" >= "startDate" - 1);
ALTER TABLE "AcademicGroupPlacement" ADD CONSTRAINT "AcademicGroupPlacement_once" EXCLUDE USING gist
  ("studentId" WITH =, "groupId" WITH =, daterange("startDate", "endDate" + 1) WITH &&);
CREATE TRIGGER "AcademicGroupPlacement_fixed" BEFORE UPDATE ON "AcademicGroupPlacement" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('studentId', 'groupId');
CREATE TRIGGER "AcademicGroupPlacement_kept" BEFORE DELETE ON "AcademicGroupPlacement" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('Student', 'studentId');

CREATE FUNCTION paideon_academics_group_published(p_school uuid, p_group uuid) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT EXISTS (SELECT 1 FROM "TimetablePart" p JOIN "TimetableEntry" e ON e."id" = p."entryId"
                 JOIN "TimetableVersion" v ON v."id" = e."versionId"
                 WHERE p."schoolId" = p_school AND p."groupId" = p_group AND v."state" = 'PUBLISHED')
$$;

-- Whether two groups run side by side in one split at some time in the range.
-- A published timetable counts for the days it applies. A draft, or a special
-- day, counts only for a split with a group that no published timetable has, so
-- that rearranging existing groups in a draft blocks nothing.
CREATE FUNCTION paideon_academics_same_split(p_school uuid, p_a uuid, p_b uuid, p_range daterange)
RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT EXISTS (
    SELECT 1 FROM "TimetablePart" a
    JOIN "TimetablePart" b ON b."entryId" = a."entryId"
    JOIN "TimetableEntry" e ON e."id" = a."entryId"
    JOIN "TimetableVersion" v ON v."id" = e."versionId"
    JOIN "AcademicYear" y ON y."id" = v."academicYearId"
    WHERE a."schoolId" = p_school AND a."groupId" = p_a AND b."groupId" = p_b
      AND CASE WHEN v."state" = 'PUBLISHED' THEN
        v."replacedById" IS NULL AND p_range && daterange(v."startDate", GREATEST(v."startDate",
          COALESCE((SELECT min(n."startDate") FROM "TimetableVersion" n
                    WHERE n."sectionId" = v."sectionId" AND n."academicYearId" = v."academicYearId"
                      AND n."state" = 'PUBLISHED' AND n."replacedById" IS NULL AND n."startDate" > v."startDate"),
                   y."endDate" + 1)))
      ELSE
        p_range && daterange(GREATEST(y."startDate", LEAST(paideon_academics_today(), y."endDate" + 1)), y."endDate" + 1)
        AND NOT (paideon_academics_group_published(p_school, p_a) AND paideon_academics_group_published(p_school, p_b))
      END)
  OR EXISTS (
    SELECT 1 FROM "TimetablePart" a
    JOIN "TimetablePart" b ON b."specialEntryId" = a."specialEntryId"
    JOIN "TimetableSpecialEntry" s ON s."id" = a."specialEntryId"
    JOIN "TimetableSpecialDay" d ON d."id" = s."specialDayId"
    WHERE a."schoolId" = p_school AND a."groupId" = p_a AND b."groupId" = p_b
      AND s."removedAt" IS NULL AND d."state" <> 'REMOVED' AND p_range @> d."date"
      AND NOT (paideon_academics_group_published(p_school, p_a) AND paideon_academics_group_published(p_school, p_b)))
$$;

-- The group takes the student's class, and the student is in no other group of
-- the same split. The medium decides automatic placement only (ACA-10): a person
-- may place a student in any group that takes the class.
CREATE FUNCTION paideon_academics_placement() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE p "AcademicGroupPlacement"%ROWTYPE; span daterange; joining boolean := true; longer boolean := true;
BEGIN
  IF TG_OP = 'UPDATE' THEN
    joining := NEW."startDate" <> OLD."startDate";
    longer := joining OR (OLD."endDate" IS NOT NULL AND NEW."endDate" IS NULL) OR COALESCE(NEW."endDate" > OLD."endDate", false);
    IF NOT longer THEN RETURN NULL; END IF;
  END IF;
  SELECT * INTO p FROM "AcademicGroupPlacement" WHERE "id" = NEW."id";
  IF NOT FOUND THEN RETURN NULL; END IF;
  span := daterange(p."startDate", p."endDate" + 1);
  PERFORM pg_advisory_xact_lock(hashtextextended('AcademicPlacement:' || p."studentId", 0));
  IF joining THEN
    IF NOT paideon_academics_group_exists(p."schoolId", p."groupId") THEN
      PERFORM paideon_academics_refuse('AcademicGroupPlacement_group', 'No such group in the timetable');
    END IF;
    IF NOT EXISTS (
      SELECT 1 FROM "TimetablePart" t JOIN "TimetablePartClass" tc ON tc."partId" = t."id"
      WHERE t."schoolId" = p."schoolId" AND t."groupId" = p."groupId" AND (
        EXISTS (SELECT 1 FROM "ClassMembership" m WHERE m."studentId" = p."studentId" AND m."classId" = tc."classId"
                AND daterange(m."startDate", m."endDate" + 1) && span)
        OR EXISTS (SELECT 1 FROM "StudentPromotionItem" i JOIN "StudentPromotion" r ON r."id" = i."promotionId"
                   WHERE i."studentId" = p."studentId" AND i."toClassId" = tc."classId" AND r."status" = 'APPROVED'))) THEN
      PERFORM paideon_academics_refuse('AcademicGroupPlacement_class', 'The group does not take the student''s class');
    END IF;
  END IF;
  IF EXISTS (SELECT 1 FROM "AcademicGroupPlacement" q
      WHERE q."studentId" = p."studentId" AND q."groupId" <> p."groupId"
        AND daterange(q."startDate", q."endDate" + 1) && span
        AND paideon_academics_same_split(p."schoolId", p."groupId", q."groupId",
                                         span * daterange(q."startDate", q."endDate" + 1))) THEN
    PERFORM paideon_academics_refuse('AcademicGroupPlacement_split', 'The student is already in another group of this split');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "AcademicGroupPlacement_rules" AFTER INSERT OR UPDATE ON "AcademicGroupPlacement"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_academics_placement();

-- ───── Targets: a class or a group ─────
CREATE FUNCTION paideon_academics_target_group() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."groupId" IS NULL THEN RETURN NEW; END IF;
  IF TG_OP = 'UPDATE' THEN
    IF NEW."groupId" IS NOT DISTINCT FROM OLD."groupId" THEN RETURN NEW; END IF;
  END IF;
  IF NOT paideon_academics_group_exists(NEW."schoolId", NEW."groupId") THEN
    PERFORM paideon_academics_refuse(TG_TABLE_NAME || '_group', 'No such group in the timetable');
  END IF;
  RETURN NEW;
END $$;

-- Arguments: the target table and its column for the parent. Runs when a parent
-- is made and when a target is removed.
CREATE FUNCTION paideon_academics_has_target() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE parent uuid; parent_table text; present boolean; targets int;
BEGIN
  IF TG_OP = 'DELETE' THEN
    parent := (to_jsonb(OLD) ->> TG_ARGV[1])::uuid;
    parent_table := TG_ARGV[2];
  ELSE
    parent := NEW."id";
    parent_table := TG_TABLE_NAME;
  END IF;
  EXECUTE format('SELECT EXISTS (SELECT 1 FROM %I WHERE "id" = $1)', parent_table) INTO present USING parent;
  IF NOT present THEN RETURN NULL; END IF;
  EXECUTE format('SELECT count(*) FROM %I WHERE %I = $1', TG_ARGV[0], TG_ARGV[1]) INTO targets USING parent;
  IF targets = 0 THEN
    PERFORM paideon_academics_refuse(parent_table || '_no_target', 'At least one class or group is needed');
  END IF;
  RETURN NULL;
END $$;

ALTER TABLE "AcademicCoverage" ADD CONSTRAINT "AcademicCoverage_target" CHECK (("classId" IS NULL) <> ("groupId" IS NULL));
ALTER TABLE "AcademicLessonPlanTarget" ADD CONSTRAINT "AcademicLessonPlanTarget_target" CHECK (("classId" IS NULL) <> ("groupId" IS NULL));
ALTER TABLE "AcademicMaterialTarget" ADD CONSTRAINT "AcademicMaterialTarget_target" CHECK (("classId" IS NULL) <> ("groupId" IS NULL));
ALTER TABLE "AcademicAssignmentTarget" ADD CONSTRAINT "AcademicAssignmentTarget_target" CHECK (("classId" IS NULL) <> ("groupId" IS NULL));
CREATE UNIQUE INDEX "AcademicCoverage_class_once" ON "AcademicCoverage"("topicId", "classId") WHERE "classId" IS NOT NULL;
CREATE UNIQUE INDEX "AcademicCoverage_group_once" ON "AcademicCoverage"("topicId", "groupId") WHERE "groupId" IS NOT NULL;
CREATE UNIQUE INDEX "AcademicLessonPlanTarget_class_once" ON "AcademicLessonPlanTarget"("planId", "classId") WHERE "classId" IS NOT NULL;
CREATE UNIQUE INDEX "AcademicLessonPlanTarget_group_once" ON "AcademicLessonPlanTarget"("planId", "groupId") WHERE "groupId" IS NOT NULL;
CREATE UNIQUE INDEX "AcademicMaterialTarget_class_once" ON "AcademicMaterialTarget"("materialId", "classId") WHERE "classId" IS NOT NULL;
CREATE UNIQUE INDEX "AcademicMaterialTarget_group_once" ON "AcademicMaterialTarget"("materialId", "groupId") WHERE "groupId" IS NOT NULL;
CREATE UNIQUE INDEX "AcademicAssignmentTarget_class_once" ON "AcademicAssignmentTarget"("assignmentId", "classId") WHERE "classId" IS NOT NULL;
CREATE UNIQUE INDEX "AcademicAssignmentTarget_group_once" ON "AcademicAssignmentTarget"("assignmentId", "groupId") WHERE "groupId" IS NOT NULL;
CREATE TRIGGER "AcademicLessonPlanTarget_group" BEFORE INSERT OR UPDATE ON "AcademicLessonPlanTarget" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_target_group();
CREATE TRIGGER "AcademicMaterialTarget_group" BEFORE INSERT OR UPDATE ON "AcademicMaterialTarget" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_target_group();
CREATE TRIGGER "AcademicAssignmentTarget_group" BEFORE INSERT OR UPDATE ON "AcademicAssignmentTarget" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_target_group();

-- ───── Syllabus (ACA-11, ACA-12) ─────
CREATE UNIQUE INDEX "AcademicSyllabus_one" ON "AcademicSyllabus"
  ("schoolId", "academicYearId", "subjectId", "gradeId", "medium") NULLS NOT DISTINCT;
CREATE TRIGGER "AcademicSyllabus_fixed" BEFORE UPDATE ON "AcademicSyllabus" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('academicYearId', 'subjectId', 'gradeId', 'medium', 'copiedFromId');
CREATE TRIGGER "AcademicSyllabus_kept" BEFORE DELETE ON "AcademicSyllabus" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept();

ALTER TABLE "AcademicSyllabusUnit" ADD CONSTRAINT "AcademicSyllabusUnit_named" CHECK (btrim("name") <> '' AND "position" >= 0);
CREATE TRIGGER "AcademicSyllabusUnit_fixed" BEFORE UPDATE ON "AcademicSyllabusUnit" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('syllabusId');

ALTER TABLE "AcademicSyllabusTopic" ADD CONSTRAINT "AcademicSyllabusTopic_named" CHECK (btrim("name") <> '' AND "position" >= 0);
ALTER TABLE "AcademicSyllabusTopic" ADD CONSTRAINT "AcademicSyllabusTopic_periods" CHECK ("periods" IS NULL OR "periods" >= 1);

CREATE FUNCTION paideon_academics_topic() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF NEW."unitId" <> OLD."unitId" AND (SELECT "syllabusId" FROM "AcademicSyllabusUnit" WHERE "id" = NEW."unitId")
         <> (SELECT "syllabusId" FROM "AcademicSyllabusUnit" WHERE "id" = OLD."unitId") THEN
      PERFORM paideon_academics_refuse('AcademicSyllabusTopic_moved', 'A topic stays in its syllabus');
    END IF;
    IF NEW."targetTermId" IS NOT DISTINCT FROM OLD."targetTermId" THEN RETURN NEW; END IF;
  END IF;
  IF NEW."targetTermId" IS NOT NULL AND NOT EXISTS (
       SELECT 1 FROM "AcademicSyllabusUnit" u JOIN "AcademicSyllabus" s ON s."id" = u."syllabusId"
       JOIN "Term" t ON t."academicYearId" = s."academicYearId"
       WHERE u."id" = NEW."unitId" AND t."id" = NEW."targetTermId") THEN
    PERFORM paideon_academics_refuse('AcademicSyllabusTopic_term', 'The term is outside the syllabus year');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicSyllabusTopic_rules" BEFORE INSERT OR UPDATE ON "AcademicSyllabusTopic" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_topic();

-- ACA-13: coverage records and linked plans keep a topic. A removed plan is no
-- longer a plan, and a material only loses its link to the topic.
CREATE FUNCTION paideon_academics_topic_removed() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT paideon_academics_school_exists(OLD."schoolId") THEN RETURN OLD; END IF;
  DELETE FROM "AcademicLessonPlanTopic" t WHERE t."topicId" = OLD."id"
    AND EXISTS (SELECT 1 FROM "AcademicLessonPlan" p WHERE p."id" = t."planId" AND p."removedAt" IS NOT NULL);
  UPDATE "AcademicMaterial" SET "topicId" = NULL WHERE "topicId" = OLD."id";
  RETURN OLD;
END $$;
CREATE TRIGGER "AcademicSyllabusTopic_removed" BEFORE DELETE ON "AcademicSyllabusTopic" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_topic_removed();

-- ───── Coverage (ACA-13) ─────
ALTER TABLE "AcademicCoverage" ADD CONSTRAINT "AcademicCoverage_who" CHECK ("updatedById" IS NOT NULL);
ALTER TABLE "AcademicCoverage" ADD CONSTRAINT "AcademicCoverage_dates" CHECK (
  ("status" = 'NOT_STARTED' AND "startedOn" IS NULL AND "doneOn" IS NULL)
  OR ("status" = 'IN_PROGRESS' AND "startedOn" IS NOT NULL AND "doneOn" IS NULL)
  OR ("status" = 'DONE' AND "startedOn" IS NOT NULL AND "doneOn" IS NOT NULL AND "doneOn" >= "startedOn"));
CREATE TRIGGER "AcademicCoverage_fixed" BEFORE UPDATE ON "AcademicCoverage" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('topicId', 'classId', 'groupId');
CREATE TRIGGER "AcademicCoverage_kept" BEFORE DELETE ON "AcademicCoverage" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept();

-- The class or group is of the syllabus's year and grade; a group also teaches
-- its subject.
CREATE FUNCTION paideon_academics_coverage() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE s "AcademicSyllabus"%ROWTYPE;
BEGIN
  SELECT y.* INTO s FROM "AcademicSyllabusTopic" t JOIN "AcademicSyllabusUnit" u ON u."id" = t."unitId"
    JOIN "AcademicSyllabus" y ON y."id" = u."syllabusId" WHERE t."id" = NEW."topicId";
  IF NEW."classId" IS NOT NULL THEN
    IF NOT EXISTS (SELECT 1 FROM "SchoolClass" c WHERE c."id" = NEW."classId"
                   AND c."academicYearId" = s."academicYearId" AND c."gradeId" = s."gradeId") THEN
      PERFORM paideon_academics_refuse('AcademicCoverage_class', 'The topic is not in this class''s syllabus');
    END IF;
  ELSIF NOT EXISTS (SELECT 1 FROM "TimetablePart" p JOIN "TimetablePartClass" pc ON pc."partId" = p."id"
                    JOIN "SchoolClass" c ON c."id" = pc."classId"
                    WHERE p."schoolId" = NEW."schoolId" AND p."groupId" = NEW."groupId" AND p."subjectId" = s."subjectId"
                      AND c."academicYearId" = s."academicYearId" AND c."gradeId" = s."gradeId") THEN
    PERFORM paideon_academics_refuse('AcademicCoverage_class', 'The topic is not in this group''s syllabus');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicCoverage_rules" BEFORE INSERT ON "AcademicCoverage" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_coverage();

-- ───── Lesson plans (ACA-14, ACA-15) ─────
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_title" CHECK (btrim("title") <> '');
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_kind" CHECK (
  ("kind" = 'WEEK' AND "weekStart" IS NOT NULL AND "date" IS NULL)
  OR ("kind" = 'LESSON' AND "date" IS NOT NULL AND "weekStart" IS NULL));
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_review" CHECK (
  ("reviewedById" IS NULL) = ("reviewedAt" IS NULL)
  AND ("state" NOT IN ('ACCEPTED', 'RETURNED') OR "reviewedById" IS NOT NULL));
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_return_comment" CHECK (
  "state" <> 'RETURNED' OR COALESCE(btrim("reviewComment"), '') <> '');
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_sent" CHECK ("state" = 'DRAFT' OR "submittedAt" IS NOT NULL);
-- Only a draft that was never sent is removed.
ALTER TABLE "AcademicLessonPlan" ADD CONSTRAINT "AcademicLessonPlan_removal" CHECK (
  ("removedAt" IS NULL) = ("removedById" IS NULL)
  AND ("removedAt" IS NULL OR ("state" = 'DRAFT' AND "submittedAt" IS NULL)));

CREATE FUNCTION paideon_academics_plan() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW."state" <> 'DRAFT' THEN
      PERFORM paideon_academics_refuse('AcademicLessonPlan_transition', 'A plan starts as a draft');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."removedAt" IS NOT NULL THEN
    PERFORM paideon_academics_refuse('AcademicLessonPlan_removed_fixed', 'The plan has been removed');
  END IF;
  IF NEW."state" <> OLD."state" AND (OLD."state"::text, NEW."state"::text) NOT IN
       (('DRAFT', 'WAITING'), ('WAITING', 'ACCEPTED'), ('WAITING', 'RETURNED'), ('RETURNED', 'WAITING')) THEN
    PERFORM paideon_academics_refuse('AcademicLessonPlan_transition', 'The plan cannot take this step');
  END IF;
  IF OLD."state" IN ('WAITING', 'ACCEPTED') AND (NEW."subjectId" <> OLD."subjectId" OR NEW."kind" <> OLD."kind"
       OR NEW."weekStart" IS DISTINCT FROM OLD."weekStart" OR NEW."date" IS DISTINCT FROM OLD."date"
       OR NEW."title" <> OLD."title" OR NEW."text" IS DISTINCT FROM OLD."text") THEN
    PERFORM paideon_academics_refuse('AcademicLessonPlan_locked', 'Only a draft or returned plan is changed');
  END IF;
  -- Nobody reviews their own plan.
  IF OLD."state" = 'WAITING' AND NEW."state" IN ('ACCEPTED', 'RETURNED') AND EXISTS (
       SELECT 1 FROM "Account" a JOIN "StaffMember" s ON s."personId" = a."personId"
       WHERE a."id" = NEW."reviewedById" AND s."id" = NEW."teacherId") THEN
    PERFORM paideon_academics_refuse('AcademicLessonPlan_own_review', 'Nobody reviews their own plan');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicLessonPlan_rules" BEFORE INSERT OR UPDATE ON "AcademicLessonPlan" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_plan();
CREATE TRIGGER "AcademicLessonPlan_fixed" BEFORE UPDATE ON "AcademicLessonPlan" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('teacherId', 'copiedFromId');
CREATE TRIGGER "AcademicLessonPlan_kept" BEFORE DELETE ON "AcademicLessonPlan" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept();
CREATE CONSTRAINT TRIGGER "AcademicLessonPlan_target" AFTER INSERT ON "AcademicLessonPlan"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_has_target('AcademicLessonPlanTarget', 'planId');
CREATE CONSTRAINT TRIGGER "AcademicLessonPlanTarget_last" AFTER DELETE ON "AcademicLessonPlanTarget"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_has_target('AcademicLessonPlanTarget', 'planId', 'AcademicLessonPlan');

-- Targets, topics and files change with the plan. Arguments: none.
CREATE FUNCTION paideon_academics_plan_child() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE plan uuid; school uuid; p "AcademicLessonPlan"%ROWTYPE;
BEGIN
  IF TG_OP = 'DELETE' THEN plan := OLD."planId"; school := OLD."schoolId";
  ELSE plan := NEW."planId"; school := NEW."schoolId"; END IF;
  SELECT * INTO p FROM "AcademicLessonPlan" WHERE "id" = plan;
  IF FOUND AND paideon_academics_school_exists(school) THEN
    -- A removed plan's topic links go when the topic goes.
    IF p."removedAt" IS NOT NULL AND NOT (TG_OP = 'DELETE' AND TG_TABLE_NAME = 'AcademicLessonPlanTopic') THEN
      PERFORM paideon_academics_refuse('AcademicLessonPlan_removed_fixed', 'The plan has been removed');
    END IF;
    IF p."state" IN ('WAITING', 'ACCEPTED') THEN
      PERFORM paideon_academics_refuse('AcademicLessonPlan_locked', 'Only a draft or returned plan is changed');
    END IF;
  END IF;
  IF TG_OP = 'DELETE' THEN RETURN OLD; END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicLessonPlanTarget_locked" BEFORE INSERT OR UPDATE OR DELETE ON "AcademicLessonPlanTarget"
  FOR EACH ROW EXECUTE FUNCTION paideon_academics_plan_child();
CREATE TRIGGER "AcademicLessonPlanTopic_locked" BEFORE INSERT OR UPDATE OR DELETE ON "AcademicLessonPlanTopic"
  FOR EACH ROW EXECUTE FUNCTION paideon_academics_plan_child();
CREATE TRIGGER "AcademicLessonPlanFile_locked" BEFORE INSERT OR UPDATE ON "AcademicLessonPlanFile"
  FOR EACH ROW EXECUTE FUNCTION paideon_academics_plan_child();
CREATE TRIGGER "AcademicLessonPlanFile_kept" BEFORE DELETE ON "AcademicLessonPlanFile"
  FOR EACH ROW EXECUTE FUNCTION paideon_academics_kept('AcademicLessonPlan', 'planId');
ALTER TABLE "AcademicLessonPlanFile" ADD CONSTRAINT "AcademicLessonPlanFile_removed" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));

-- ───── Learning materials (ACA-16, ACA-17) ─────
ALTER TABLE "AcademicMaterial" ADD CONSTRAINT "AcademicMaterial_title" CHECK (btrim("title") <> '');
ALTER TABLE "AcademicMaterial" ADD CONSTRAINT "AcademicMaterial_removal" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));
CREATE FUNCTION paideon_academics_material() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE ignored text[] := ARRAY['topicId', 'updatedAt', 'updatedById'];
BEGIN
  IF OLD."removedAt" IS NOT NULL AND ((to_jsonb(NEW) - ignored) <> (to_jsonb(OLD) - ignored)
       OR (NEW."topicId" IS NOT NULL AND NEW."topicId" IS DISTINCT FROM OLD."topicId")) THEN
    PERFORM paideon_academics_refuse('AcademicMaterial_removed_fixed', 'The material has been removed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicMaterial_rules" BEFORE UPDATE ON "AcademicMaterial" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_material();
CREATE TRIGGER "AcademicMaterial_fixed" BEFORE UPDATE ON "AcademicMaterial" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('copiedFromId');
CREATE TRIGGER "AcademicMaterial_kept" BEFORE DELETE ON "AcademicMaterial" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept();
CREATE CONSTRAINT TRIGGER "AcademicMaterial_target" AFTER INSERT ON "AcademicMaterial"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_has_target('AcademicMaterialTarget', 'materialId');
CREATE CONSTRAINT TRIGGER "AcademicMaterialTarget_last" AFTER DELETE ON "AcademicMaterialTarget"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_has_target('AcademicMaterialTarget', 'materialId', 'AcademicMaterial');

CREATE FUNCTION paideon_academics_material_child() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE material uuid; school uuid;
BEGIN
  IF TG_OP = 'DELETE' THEN material := OLD."materialId"; school := OLD."schoolId";
  ELSE material := NEW."materialId"; school := NEW."schoolId"; END IF;
  IF EXISTS (SELECT 1 FROM "AcademicMaterial" WHERE "id" = material AND "removedAt" IS NOT NULL)
     AND paideon_academics_school_exists(school) THEN
    PERFORM paideon_academics_refuse('AcademicMaterial_removed_fixed', 'The material has been removed');
  END IF;
  IF TG_OP = 'DELETE' THEN RETURN OLD; END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicMaterialTarget_locked" BEFORE INSERT OR UPDATE OR DELETE ON "AcademicMaterialTarget"
  FOR EACH ROW EXECUTE FUNCTION paideon_academics_material_child();
CREATE TRIGGER "AcademicMaterialFile_locked" BEFORE INSERT OR UPDATE ON "AcademicMaterialFile"
  FOR EACH ROW EXECUTE FUNCTION paideon_academics_material_child();
CREATE TRIGGER "AcademicMaterialFile_kept" BEFORE DELETE ON "AcademicMaterialFile"
  FOR EACH ROW EXECUTE FUNCTION paideon_academics_kept('AcademicMaterial', 'materialId');
ALTER TABLE "AcademicMaterialFile" ADD CONSTRAINT "AcademicMaterialFile_removed" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));

-- ───── Assignments (ACA-18, ACA-19, ACA-24, ACA-26) ─────
ALTER TABLE "AcademicAssignment" ADD CONSTRAINT "AcademicAssignment_title" CHECK (btrim("title") <> '');
ALTER TABLE "AcademicAssignment" ADD CONSTRAINT "AcademicAssignment_marks" CHECK ("maxMark" IS NULL OR "maxMark" > 0);
ALTER TABLE "AcademicAssignment" ADD CONSTRAINT "AcademicAssignment_dates" CHECK ("dueAt" IS NULL OR "dueAt" >= "releaseAt");
ALTER TABLE "AcademicAssignment" ADD CONSTRAINT "AcademicAssignment_withdrawal" CHECK (("withdrawnAt" IS NULL) = ("withdrawnById" IS NULL));
ALTER TABLE "AcademicAssignmentFile" ADD CONSTRAINT "AcademicAssignmentFile_removed" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));
CREATE TRIGGER "AcademicAssignment_fixed" BEFORE UPDATE ON "AcademicAssignment" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('setById');
CREATE CONSTRAINT TRIGGER "AcademicAssignment_target" AFTER INSERT ON "AcademicAssignment"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_has_target('AcademicAssignmentTarget', 'assignmentId');
CREATE CONSTRAINT TRIGGER "AcademicAssignmentTarget_last" AFTER DELETE ON "AcademicAssignmentTarget"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_has_target('AcademicAssignmentTarget', 'assignmentId', 'AcademicAssignment');

-- ACA-24: nothing new is created for a past academic year.
CREATE FUNCTION paideon_academics_assignment_year() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM "AcademicAssignmentTarget" t
    JOIN "AcademicYear" y ON y."id" IN (
      SELECT c."academicYearId" FROM "SchoolClass" c WHERE c."id" = t."classId"
      UNION SELECT c."academicYearId" FROM "TimetablePart" p JOIN "TimetablePartClass" pc ON pc."partId" = p."id"
        JOIN "SchoolClass" c ON c."id" = pc."classId" WHERE p."groupId" = t."groupId")
    WHERE t."assignmentId" = NEW."id" AND y."endDate" < paideon_academics_today()) THEN
    PERFORM paideon_academics_refuse('AcademicAssignment_past_year', 'The academic year has ended');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "AcademicAssignment_past_year" AFTER INSERT ON "AcademicAssignment"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_academics_assignment_year();

CREATE FUNCTION paideon_academics_assignment() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_academics_school_exists(OLD."schoolId") AND (
         EXISTS (SELECT 1 FROM "AcademicHandIn" h JOIN "AcademicStudentWork" w ON w."id" = h."workId" WHERE w."assignmentId" = OLD."id")
         OR EXISTS (SELECT 1 FROM "AcademicStudentWork" w WHERE w."assignmentId" = OLD."id"
                    AND (w."mark" IS NOT NULL OR w."comment" IS NOT NULL OR w."returnedAt" IS NOT NULL
                         OR EXISTS (SELECT 1 FROM "AcademicFeedbackFile" f WHERE f."workId" = w."id")))) THEN
      PERFORM paideon_academics_refuse('AcademicAssignment_has_records', 'Work has been handed in or marked');
    END IF;
    RETURN OLD;
  END IF;
  IF NEW."maxMark" IS DISTINCT FROM OLD."maxMark" AND EXISTS (SELECT 1 FROM "AcademicStudentWork" w
       WHERE w."assignmentId" = NEW."id" AND w."mark" IS NOT NULL AND (NEW."maxMark" IS NULL OR w."mark" > NEW."maxMark")) THEN
    PERFORM paideon_academics_refuse('AcademicAssignment_max_mark', 'A mark given is above this maximum');
  END IF;
  IF NEW."handIn" = 'NOTHING' AND OLD."handIn" <> 'NOTHING' AND EXISTS (SELECT 1 FROM "AcademicHandIn" h
       JOIN "AcademicStudentWork" w ON w."id" = h."workId" WHERE w."assignmentId" = NEW."id") THEN
    PERFORM paideon_academics_refuse('AcademicAssignment_hand_in', 'Work has already been handed in');
  END IF;
  IF OLD."groupWork" AND NOT NEW."groupWork" AND EXISTS (SELECT 1 FROM "AcademicStudentWork" w
       WHERE w."assignmentId" = NEW."id" AND w."workGroupId" IS NOT NULL) THEN
    PERFORM paideon_academics_refuse('AcademicAssignment_group_work', 'A work group already has records');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicAssignment_rules" BEFORE UPDATE OR DELETE ON "AcademicAssignment" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_assignment();

-- A file of an assignment is marked removed, not deleted, unless the whole
-- assignment is deleted.
CREATE TRIGGER "AcademicAssignmentFile_kept" BEFORE DELETE ON "AcademicAssignmentFile" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('AcademicAssignment', 'assignmentId');

-- ───── Work groups (ACA-21) ─────
ALTER TABLE "AcademicWorkGroup" ADD CONSTRAINT "AcademicWorkGroup_name" CHECK (btrim("name") <> '');
CREATE UNIQUE INDEX "AcademicWorkGroup_name_once" ON "AcademicWorkGroup"("assignmentId", lower(btrim("name")));
CREATE FUNCTION paideon_academics_work_group() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT (SELECT "groupWork" FROM "AcademicAssignment" WHERE "id" = NEW."assignmentId") THEN
    PERFORM paideon_academics_refuse('AcademicWorkGroup_not_group_work', 'The assignment is not group work');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicWorkGroup_rules" BEFORE INSERT ON "AcademicWorkGroup" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_work_group();
CREATE TRIGGER "AcademicWorkGroup_fixed" BEFORE UPDATE ON "AcademicWorkGroup" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('assignmentId');

-- ───── Student work, marks and returns (ACA-22, ACA-23) ─────
ALTER TABLE "AcademicStudentWork" ADD CONSTRAINT "AcademicStudentWork_redo" CHECK (
  ("redoRequestedAt" IS NULL) = ("redoDueAt" IS NULL)
  AND ("redoDueAt" IS NULL OR "redoDueAt" >= "redoRequestedAt")
  AND ("redoComment" IS NULL OR "redoRequestedAt" IS NOT NULL));
ALTER TABLE "AcademicStudentWork" ADD CONSTRAINT "AcademicStudentWork_mark_positive" CHECK ("mark" IS NULL OR "mark" >= 0);
CREATE UNIQUE INDEX "AcademicStudentWork_own_once" ON "AcademicStudentWork"("assignmentId", "studentId") WHERE "workGroupId" IS NULL;
CREATE UNIQUE INDEX "AcademicStudentWork_group_once" ON "AcademicStudentWork"("assignmentId", "workGroupId") WHERE "workGroupId" IS NOT NULL;

CREATE FUNCTION paideon_academics_work() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE g "AcademicStudentWork"%ROWTYPE; returned timestamptz; before_mark numeric; before_comment text;
  check_mark boolean := true; check_member boolean := true;
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF NEW."assignmentId" <> OLD."assignmentId" OR NEW."workGroupId" IS DISTINCT FROM OLD."workGroupId"
       OR (OLD."workGroupId" IS NULL AND NEW."studentId" <> OLD."studentId") THEN
      PERFORM paideon_academics_refuse('AcademicStudentWork_fixed', 'Work stays with its assignment and student');
    END IF;
    IF OLD."returnedAt" IS NOT NULL AND NEW."returnedAt" IS NULL THEN
      PERFORM paideon_academics_refuse('AcademicStudentWork_returned', 'Returned work stays returned');
    END IF;
    check_mark := NEW."mark" IS DISTINCT FROM OLD."mark";
    check_member := NEW."studentId" <> OLD."studentId";
  END IF;
  IF check_mark AND NEW."mark" IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "AcademicAssignment" a
       WHERE a."id" = NEW."assignmentId" AND a."maxMark" IS NOT NULL AND NEW."mark" <= a."maxMark") THEN
    PERFORM paideon_academics_refuse('AcademicStudentWork_mark', 'The mark is above the maximum, or there is no maximum');
  END IF;
  IF check_member AND NEW."workGroupId" IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "AcademicWorkGroupMember" m
       WHERE m."workGroupId" = NEW."workGroupId" AND m."studentId" = NEW."studentId") THEN
    PERFORM paideon_academics_refuse('AcademicStudentWork_member', 'The student is not in the work group');
  END IF;

  -- A member's own row starts from the group's mark and comment.
  IF NEW."workGroupId" IS NULL THEN
    SELECT w.* INTO g FROM "AcademicStudentWork" w JOIN "AcademicWorkGroupMember" m ON m."workGroupId" = w."workGroupId"
      WHERE m."studentId" = NEW."studentId" AND w."assignmentId" = NEW."assignmentId";
    IF g."returnedAt" IS NOT NULL THEN NEW."returnedAt" := COALESCE(NEW."returnedAt", g."returnedAt"); END IF;
  END IF;

  -- After work is returned, a change keeps the old and new values (ACA-22).
  IF TG_OP = 'UPDATE' THEN
    returned := COALESCE(OLD."returnedAt", g."returnedAt");
    before_mark := COALESCE(OLD."mark", g."mark");
    before_comment := COALESCE(OLD."comment", g."comment");
    IF returned IS NOT NULL AND (COALESCE(NEW."mark", g."mark") IS DISTINCT FROM before_mark
                                 OR COALESCE(NEW."comment", g."comment") IS DISTINCT FROM before_comment) THEN
      INSERT INTO "AcademicMarkChange" ("id", "schoolId", "workId", "oldMark", "newMark", "oldComment", "newComment", "changedById", "createdById", "updatedById")
      VALUES (gen_random_uuid(), NEW."schoolId", NEW."id", before_mark, COALESCE(NEW."mark", g."mark"),
              before_comment, COALESCE(NEW."comment", g."comment"), NEW."updatedById", NEW."updatedById", NEW."updatedById");
    END IF;
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicStudentWork_rules" BEFORE INSERT OR UPDATE ON "AcademicStudentWork" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_work();

-- A member's own mark first given after the group's work was returned.
CREATE FUNCTION paideon_academics_work_override() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE g "AcademicStudentWork"%ROWTYPE; who uuid := COALESCE(NEW."updatedById", NEW."createdById");
BEGIN
  IF NEW."workGroupId" IS NOT NULL THEN RETURN NULL; END IF;
  SELECT w.* INTO g FROM "AcademicStudentWork" w JOIN "AcademicWorkGroupMember" m ON m."workGroupId" = w."workGroupId"
    WHERE m."studentId" = NEW."studentId" AND w."assignmentId" = NEW."assignmentId";
  IF g."returnedAt" IS NOT NULL AND (COALESCE(NEW."mark", g."mark") IS DISTINCT FROM g."mark"
                                     OR COALESCE(NEW."comment", g."comment") IS DISTINCT FROM g."comment") THEN
    INSERT INTO "AcademicMarkChange" ("id", "schoolId", "workId", "oldMark", "newMark", "oldComment", "newComment", "changedById", "createdById", "updatedById")
    VALUES (gen_random_uuid(), NEW."schoolId", NEW."id", g."mark", COALESCE(NEW."mark", g."mark"),
            g."comment", COALESCE(NEW."comment", g."comment"), who, who, who);
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "AcademicStudentWork_override" AFTER INSERT ON "AcademicStudentWork" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_work_override();
CREATE TRIGGER "AcademicStudentWork_kept" BEFORE DELETE ON "AcademicStudentWork" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('AcademicAssignment', 'assignmentId', 'Student', 'studentId');

-- A work group's row carries one member's ID. When that draft student is
-- discarded, the row passes to another member, so the group's record stays.
CREATE FUNCTION paideon_academics_student_discarded() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT paideon_academics_school_exists(OLD."schoolId") THEN RETURN OLD; END IF;
  UPDATE "AcademicStudentWork" w SET "studentId" = (
      SELECT m."studentId" FROM "AcademicWorkGroupMember" m
      WHERE m."workGroupId" = w."workGroupId" AND m."studentId" <> OLD."id"
      ORDER BY m."createdAt", m."id" LIMIT 1)
    WHERE w."studentId" = OLD."id" AND w."workGroupId" IS NOT NULL
      AND EXISTS (SELECT 1 FROM "AcademicWorkGroupMember" m
                  WHERE m."workGroupId" = w."workGroupId" AND m."studentId" <> OLD."id");
  RETURN OLD;
END $$;
CREATE TRIGGER "Student_academics_discarded" BEFORE DELETE ON "Student" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_student_discarded();

CREATE TRIGGER "AcademicFeedbackFile_fixed" BEFORE UPDATE ON "AcademicFeedbackFile" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_never_changed();
CREATE TRIGGER "AcademicFeedbackFile_kept" BEFORE DELETE ON "AcademicFeedbackFile" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('AcademicStudentWork', 'workId');
CREATE TRIGGER "AcademicMarkChange_fixed" BEFORE UPDATE ON "AcademicMarkChange" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_never_changed();
CREATE TRIGGER "AcademicMarkChange_kept" BEFORE DELETE ON "AcademicMarkChange" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('AcademicStudentWork', 'workId');

-- ───── Hand-ins (ACA-19, ACA-20, ACA-21, ACA-32) ─────
-- Online work is checked against the release, the due time and the return.
-- Paper work is recorded by a teacher, also after the due time.
CREATE FUNCTION paideon_academics_hand_in() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE w "AcademicStudentWork"%ROWTYPE; a "AcademicAssignment"%ROWTYPE; own "AcademicStudentWork"%ROWTYPE;
  member uuid; redo timestamptz; due timestamptz;
BEGIN
  SELECT * INTO w FROM "AcademicStudentWork" WHERE "id" = NEW."workId";
  SELECT * INTO a FROM "AcademicAssignment" WHERE "id" = w."assignmentId";
  IF a."handIn" = 'NOTHING' OR (NOT NEW."onPaper" AND a."handIn" <> 'ONLINE') THEN
    PERFORM paideon_academics_refuse('AcademicHandIn_mode', 'The assignment is not handed in this way');
  END IF;
  IF w."workGroupId" IS NULL AND EXISTS (SELECT 1 FROM "AcademicWorkGroupMember" m
       WHERE m."assignmentId" = w."assignmentId" AND m."studentId" = w."studentId") THEN
    PERFORM paideon_academics_refuse('AcademicHandIn_work_group', 'A work group hands in once');
  END IF;
  IF NEW."onPaper" THEN RETURN NEW; END IF;

  IF a."withdrawnAt" IS NOT NULL THEN
    PERFORM paideon_academics_refuse('AcademicHandIn_withdrawn', 'The assignment has been withdrawn');
  END IF;
  IF NEW."handedInAt" < a."releaseAt" THEN
    PERFORM paideon_academics_refuse('AcademicHandIn_not_released', 'The assignment is not released');
  END IF;
  -- Online work comes from the student's own account, or a group member's.
  SELECT s."id" INTO member FROM "Account" c JOIN "Student" s ON s."personId" = c."personId"
    WHERE c."id" = NEW."handedInById"
      AND CASE WHEN w."workGroupId" IS NULL THEN s."id" = w."studentId"
               ELSE EXISTS (SELECT 1 FROM "AcademicWorkGroupMember" m WHERE m."workGroupId" = w."workGroupId" AND m."studentId" = s."id") END;
  IF member IS NULL THEN
    PERFORM paideon_academics_refuse('AcademicHandIn_by', 'Online work is handed in by the student');
  END IF;
  IF EXISTS (SELECT 1 FROM "Student" WHERE "id" = member AND "state" = 'LEFT') THEN
    PERFORM paideon_academics_refuse('AcademicHandIn_left', 'A student who has left cannot hand in work');
  END IF;
  IF w."workGroupId" IS NOT NULL THEN
    SELECT * INTO own FROM "AcademicStudentWork" WHERE "assignmentId" = w."assignmentId" AND "studentId" = member AND "workGroupId" IS NULL;
  END IF;
  redo := GREATEST(w."redoRequestedAt", own."redoRequestedAt");
  due := GREATEST(COALESCE(w."redoDueAt", w."dueAt", a."dueAt"), COALESCE(own."redoDueAt", own."dueAt"));
  IF due IS NOT NULL AND NEW."handedInAt" > due THEN
    IF NOT a."lateAllowed" THEN
      PERFORM paideon_academics_refuse('AcademicHandIn_late', 'The due time has passed and late work is not allowed');
    END IF;
    -- Until the due time work can always be replaced (ACA-20). After it, only
    -- until it is returned, unless it was asked for again.
    IF w."returnedAt" IS NOT NULL AND (redo IS NULL OR redo < w."returnedAt") THEN
      PERFORM paideon_academics_refuse('AcademicHandIn_returned', 'The work has been returned');
    END IF;
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicHandIn_rules" BEFORE INSERT ON "AcademicHandIn" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_hand_in();

-- Online work holds typed text, a link or a file.
CREATE FUNCTION paideon_academics_hand_in_content() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT NEW."onPaper" AND COALESCE(btrim(NEW."text"), '') = '' AND cardinality(COALESCE(NEW."links", '{}')) = 0
     AND EXISTS (SELECT 1 FROM "AcademicHandIn" WHERE "id" = NEW."id")
     AND NOT EXISTS (SELECT 1 FROM "AcademicHandInFile" WHERE "handInId" = NEW."id") THEN
    PERFORM paideon_academics_refuse('AcademicHandIn_empty', 'Nothing was handed in');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "AcademicHandIn_content" AFTER INSERT ON "AcademicHandIn"
  DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_academics_hand_in_content();

CREATE TRIGGER "AcademicHandIn_fixed" BEFORE UPDATE ON "AcademicHandIn" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_never_changed();
CREATE TRIGGER "AcademicHandIn_kept" BEFORE DELETE ON "AcademicHandIn" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('AcademicStudentWork', 'workId');
CREATE TRIGGER "AcademicHandInFile_fixed" BEFORE UPDATE ON "AcademicHandInFile" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_never_changed();
CREATE TRIGGER "AcademicHandInFile_kept" BEFORE DELETE ON "AcademicHandInFile" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('AcademicHandIn', 'handInId');

-- ───── Comments (ACA-27, ACA-28) ─────
ALTER TABLE "AcademicComment" ADD CONSTRAINT "AcademicComment_text" CHECK (btrim("text") <> '');
ALTER TABLE "AcademicComment" ADD CONSTRAINT "AcademicComment_withdrawal" CHECK (("withdrawnAt" IS NULL) = ("withdrawnById" IS NULL));

-- A change keeps the earlier text, who changed it and when.
CREATE FUNCTION paideon_academics_comment() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE ignored text[] := ARRAY['updatedAt', 'updatedById'];
BEGIN
  IF OLD."withdrawnAt" IS NOT NULL AND (to_jsonb(NEW) - ignored) <> (to_jsonb(OLD) - ignored) THEN
    PERFORM paideon_academics_refuse('AcademicComment_withdrawn', 'The comment has been withdrawn');
  END IF;
  IF NEW."text" <> OLD."text" OR NEW."shared" <> OLD."shared" OR NEW."forReport" <> OLD."forReport"
     OR NEW."subjectId" IS DISTINCT FROM OLD."subjectId" THEN
    INSERT INTO "AcademicCommentVersion" ("id", "schoolId", "commentId", "subjectId", "text", "shared", "forReport", "changedById", "createdById", "updatedById")
    VALUES (gen_random_uuid(), OLD."schoolId", OLD."id", OLD."subjectId", OLD."text", OLD."shared", OLD."forReport",
            NEW."updatedById", NEW."updatedById", NEW."updatedById");
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "AcademicComment_rules" BEFORE UPDATE ON "AcademicComment" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_comment();
CREATE TRIGGER "AcademicComment_fixed" BEFORE UPDATE ON "AcademicComment" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_columns_fixed('studentId', 'writerId', 'date');
CREATE TRIGGER "AcademicComment_kept" BEFORE DELETE ON "AcademicComment" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('Student', 'studentId');
CREATE TRIGGER "AcademicCommentVersion_fixed" BEFORE UPDATE ON "AcademicCommentVersion" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_never_changed();
CREATE TRIGGER "AcademicCommentVersion_kept" BEFORE DELETE ON "AcademicCommentVersion" FOR EACH ROW
  EXECUTE FUNCTION paideon_academics_kept('AcademicComment', 'commentId');


-- ===== Integrity rules: activities =====
-- ═════ Student activities ═════
-- Uses the Calendar (entries, categories), Students (Student, ClassMembership),
-- Teachers and staff (StaffMember) and Administration (Grant, sections).
--
-- Orders of work inside one transaction:
--   * approving an event: insert its calendar entry, then set the event Approved
--     with that entry;
--   * changing or cancelling an approved event: change the entry too;
--   * approving a club request: insert the membership too;
--   * a student leaving: end the student's club memberships;
--   * a staff leaving: end the in-charge assignments and remove their grants;
--   * removing a never-used house or club: delete the grants made from its
--     in-charge assignments, then those assignments, then the house or club.

CREATE FUNCTION paideon_activities_today() RETURNS date LANGUAGE sql STABLE AS
  $$ SELECT (now() AT TIME ZONE 'Asia/Colombo')::date $$;

CREATE FUNCTION paideon_activities_refuse(p_constraint text, p_message text) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION '%', p_message USING ERRCODE = 'check_violation', CONSTRAINT = p_constraint;
END $$;

CREATE FUNCTION paideon_activities_school_exists(p_school uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "School" WHERE "id" = p_school) $$;

-- Never changed, and deleted only with the whole school (ADM-33).
CREATE FUNCTION paideon_activities_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' AND NOT paideon_activities_school_exists(OLD."schoolId") THEN RETURN OLD; END IF;
  PERFORM paideon_activities_refuse(TG_TABLE_NAME || '_kept', TG_TABLE_NAME || ' rows are kept as written');
  RETURN NULL;
END $$;

-- The same for records that may change: no deleting.
CREATE FUNCTION paideon_activities_no_delete() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF paideon_activities_school_exists(OLD."schoolId") THEN
    PERFORM paideon_activities_refuse(TG_TABLE_NAME || '_kept', TG_TABLE_NAME || ' rows are not deleted');
  END IF;
  RETURN OLD;
END $$;

-- The columns named never change.
CREATE FUNCTION paideon_activities_fixed() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE c text;
BEGIN
  FOREACH c IN ARRAY TG_ARGV LOOP
    IF to_jsonb(NEW) -> c IS DISTINCT FROM to_jsonb(OLD) -> c THEN
      PERFORM paideon_activities_refuse(TG_TABLE_NAME || '_fixed', format('%s.%s cannot be changed', TG_TABLE_NAME, c));
    END IF;
  END LOOP;
  RETURN NEW;
END $$;

-- An end, once written, stays.
CREATE FUNCTION paideon_activities_once() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF to_jsonb(OLD) ->> TG_ARGV[0] IS NOT NULL AND to_jsonb(NEW) ->> TG_ARGV[0] IS DISTINCT FROM to_jsonb(OLD) ->> TG_ARGV[0] THEN
    PERFORM paideon_activities_refuse(TG_TABLE_NAME || '_ended', TG_TABLE_NAME || ' has already ended or been removed');
  END IF;
  RETURN NEW;
END $$;

-- A child row is deleted only together with its parent: (parent table, column).
CREATE FUNCTION paideon_activities_goes_with() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE parent_stays boolean;
BEGIN
  IF NOT paideon_activities_school_exists(OLD."schoolId") THEN RETURN NULL; END IF;
  EXECUTE format('SELECT EXISTS (SELECT 1 FROM %I WHERE "id" = $1)', TG_ARGV[0])
    INTO parent_stays USING (to_jsonb(OLD) ->> TG_ARGV[1])::uuid;
  IF parent_stays THEN
    PERFORM paideon_activities_refuse(TG_TABLE_NAME || '_kept', TG_TABLE_NAME || ' rows are not deleted');
  END IF;
  RETURN NULL;
END $$;

CREATE FUNCTION paideon_activities_active_student(p_student uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "Student" WHERE "id" = p_student AND "state" = 'ACTIVE') $$;

CREATE FUNCTION paideon_activities_grade(p_student uuid) RETURNS uuid LANGUAGE sql STABLE AS $$
  SELECT c."gradeId" FROM "ClassMembership" m JOIN "SchoolClass" c ON c."id" = m."classId"
  WHERE m."studentId" = p_student AND m."endDate" IS NULL
$$;

CREATE FUNCTION paideon_activities_house(p_student uuid) RETURNS uuid LANGUAGE sql STABLE AS
  $$ SELECT "houseId" FROM "HousePlacement" WHERE "studentId" = p_student AND "to" IS NULL $$;

-- ───── Settings and lists (ACT-24) ─────
ALTER TABLE "ActivitySettings" ADD CONSTRAINT "ActivitySettings_club_limit" CHECK ("clubLimit" IS NULL OR "clubLimit" > 0);

ALTER TABLE "HousePointReason" ADD CONSTRAINT "HousePointReason_values"
  CHECK (btrim("name") <> '' AND ("removedAt" IS NULL) = ("removedById" IS NULL));
CREATE UNIQUE INDEX "HousePointReason_name" ON "HousePointReason"("schoolId", lower("name")) WHERE "removedAt" IS NULL;

ALTER TABLE "ActivityAwardType" ADD CONSTRAINT "ActivityAwardType_values"
  CHECK (btrim("name") <> '' AND ("removedAt" IS NULL) = ("removedById" IS NULL));
CREATE UNIQUE INDEX "ActivityAwardType_name" ON "ActivityAwardType"("schoolId", lower("name")) WHERE "removedAt" IS NULL;

ALTER TABLE "ActivityPosition" ADD CONSTRAINT "ActivityPosition_values"
  CHECK (btrim("name") <> '' AND ("removedAt" IS NULL) = ("removedById" IS NULL));
CREATE UNIQUE INDEX "ActivityPosition_name" ON "ActivityPosition"("schoolId", lower("name")) WHERE "removedAt" IS NULL;

ALTER TABLE "ActivityPointsRow" ADD CONSTRAINT "ActivityPointsRow_values"
  CHECK ("place" >= 1 AND "points" >= 1 AND ("removedAt" IS NULL) = ("removedById" IS NULL));
CREATE UNIQUE INDEX "ActivityPointsRow_one_per_place" ON "ActivityPointsRow"("schoolId", "eventKind", "place") WHERE "removedAt" IS NULL;

-- A removed list item stays as it was: what used it still reads its name.
CREATE TRIGGER "HousePointReason_removed" BEFORE UPDATE ON "HousePointReason" FOR EACH ROW EXECUTE FUNCTION paideon_activities_once('removedAt');
CREATE TRIGGER "ActivityAwardType_removed" BEFORE UPDATE ON "ActivityAwardType" FOR EACH ROW EXECUTE FUNCTION paideon_activities_once('removedAt');
CREATE TRIGGER "ActivityPosition_removed" BEFORE UPDATE ON "ActivityPosition" FOR EACH ROW EXECUTE FUNCTION paideon_activities_once('removedAt');
CREATE TRIGGER "ActivityPointsRow_removed" BEFORE UPDATE ON "ActivityPointsRow" FOR EACH ROW EXECUTE FUNCTION paideon_activities_once('removedAt');
CREATE TRIGGER "HousePointReason_no_delete" BEFORE DELETE ON "HousePointReason" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();
CREATE TRIGGER "ActivityAwardType_no_delete" BEFORE DELETE ON "ActivityAwardType" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();
CREATE TRIGGER "ActivityPosition_no_delete" BEFORE DELETE ON "ActivityPosition" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();
CREATE TRIGGER "ActivityPointsRow_no_delete" BEFORE DELETE ON "ActivityPointsRow" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();

ALTER TABLE "ActivityCertificateTemplate" ADD CONSTRAINT "ActivityCertificateTemplate_wording" CHECK (
  btrim("participationWording") <> '' AND btrim("placeWording") <> '' AND btrim("awardWording") <> ''
  AND array_position("signatureLines", '') IS NULL);

-- ───── Houses (ACT-01) ─────
-- A house that has had students or points is kept by their foreign keys.
ALTER TABLE "House" ADD CONSTRAINT "House_values" CHECK (btrim("name") <> '' AND "colour" ~ '^#[0-9A-Fa-f]{6}$');
ALTER TABLE "House" ADD CONSTRAINT "House_retired" CHECK (
  ("state" = 'RETIRED') = ("retiredAt" IS NOT NULL) AND ("retiredAt" IS NULL) = ("retiredById" IS NULL));
CREATE UNIQUE INDEX "House_name" ON "House"("schoolId", lower("name"));

-- ───── Clubs (ACT-06) ─────
ALTER TABLE "Club" ADD CONSTRAINT "Club_values" CHECK (
  btrim("name") <> '' AND ("description" IS NULL OR btrim("description") <> '') AND ("places" IS NULL OR "places" > 0));
ALTER TABLE "Club" ADD CONSTRAINT "Club_closed" CHECK (
  ("state" = 'CLOSED') = ("closedAt" IS NOT NULL) AND ("closedAt" IS NULL) = ("closedById" IS NULL));
CREATE UNIQUE INDEX "Club_name" ON "Club"("schoolId", lower("name"));

-- ───── Teachers in charge (ACT-05, ACT-23) ─────
ALTER TABLE "InChargeAssignment" ADD CONSTRAINT "InChargeAssignment_target" CHECK (
  ("kind" = 'HOUSE') = ("houseId" IS NOT NULL) AND ("kind" = 'CLUB') = ("clubId" IS NOT NULL)
  AND ("kind" = 'EVENT') = ("eventId" IS NOT NULL));
ALTER TABLE "InChargeAssignment" ADD CONSTRAINT "InChargeAssignment_year" CHECK (("kind" = 'EVENT') = ("academicYearId" IS NULL));
CREATE UNIQUE INDEX "InChargeAssignment_one_current" ON "InChargeAssignment"
  ((COALESCE("houseId", "clubId", "eventId")), "staffMemberId",
   (COALESCE("academicYearId", '00000000-0000-0000-0000-000000000000'::uuid))) WHERE "endDate" IS NULL;

CREATE FUNCTION paideon_activities_in_charge() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF (TG_OP = 'INSERT' OR (OLD."endDate" IS NOT NULL AND NEW."endDate" IS NULL)) AND NOT EXISTS (
       SELECT 1 FROM "StaffMember" s JOIN "Person" p ON p."id" = s."personId"
       WHERE s."id" = NEW."staffMemberId" AND s."state" = 'ACTIVE' AND p."personType" = 'TEACHER') THEN
    PERFORM paideon_activities_refuse('InChargeAssignment_teacher', 'Only an active teacher can be put in charge');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "InChargeAssignment_rules" BEFORE INSERT OR UPDATE ON "InChargeAssignment" FOR EACH ROW EXECUTE FUNCTION paideon_activities_in_charge();
CREATE TRIGGER "InChargeAssignment_fixed" BEFORE UPDATE ON "InChargeAssignment" FOR EACH ROW
  EXECUTE FUNCTION paideon_activities_fixed('kind', 'houseId', 'clubId', 'eventId', 'staffMemberId', 'academicYearId');

CREATE FUNCTION paideon_activities_in_charge_deleted() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF paideon_activities_school_exists(OLD."schoolId") AND (
       OLD."kind" = 'EVENT'
       OR EXISTS (SELECT 1 FROM "House" WHERE "id" = OLD."houseId")
       OR EXISTS (SELECT 1 FROM "Club" WHERE "id" = OLD."clubId")) THEN
    PERFORM paideon_activities_refuse('InChargeAssignment_kept', 'An assignment is ended, not deleted');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "InChargeAssignment_kept" AFTER DELETE ON "InChargeAssignment" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_in_charge_deleted();

-- A grant made from an assignment is for that teacher and that house, club or
-- event, and ends with it.
CREATE FUNCTION paideon_activities_grant() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE a "InChargeAssignment"%ROWTYPE;
BEGIN
  SELECT * INTO a FROM "InChargeAssignment" WHERE "id" = NEW."inChargeAssignmentId";
  IF NOT FOUND THEN RETURN NEW; END IF; -- the foreign key refuses it
  IF NEW."scopeKind"::text <> a."kind"::text OR NEW."houseId" IS DISTINCT FROM a."houseId"
     OR NEW."clubId" IS DISTINCT FROM a."clubId" OR NEW."eventId" IS DISTINCT FROM a."eventId"
     OR NEW."personId" IS DISTINCT FROM (SELECT s."personId" FROM "StaffMember" s WHERE s."id" = a."staffMemberId") THEN
    PERFORM paideon_activities_refuse('Grant_in_charge', 'The grant does not match the assignment');
  END IF;
  IF NEW."removedAt" IS NULL AND a."endDate" IS NOT NULL AND (NEW."endDate" IS NULL OR NEW."endDate" > a."endDate") THEN
    PERFORM paideon_activities_refuse('Grant_in_charge_ended', 'The grant outlasts the assignment');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "Grant_in_charge" BEFORE INSERT OR UPDATE ON "Grant" FOR EACH ROW
  WHEN (NEW."inChargeAssignmentId" IS NOT NULL) EXECUTE FUNCTION paideon_activities_grant();

CREATE FUNCTION paideon_activities_in_charge_ended() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM "InChargeAssignment" a JOIN "Grant" g ON g."inChargeAssignmentId" = a."id"
             WHERE a."id" = NEW."id" AND a."endDate" IS NOT NULL AND g."removedAt" IS NULL
               AND (g."endDate" IS NULL OR g."endDate" > a."endDate")) THEN
    PERFORM paideon_activities_refuse('InChargeAssignment_grants', 'The permissions end with the assignment');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "InChargeAssignment_grants" AFTER UPDATE ON "InChargeAssignment" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_in_charge_ended();

-- STA-34: assignments end with a leaving.
CREATE FUNCTION paideon_activities_staff_left() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM "StaffMember" s JOIN "InChargeAssignment" a ON a."staffMemberId" = s."id"
             WHERE s."id" = NEW."id" AND s."state" = 'LEFT'
               AND (a."endDate" IS NULL OR a."endDate" > paideon_activities_today())) THEN
    PERFORM paideon_activities_refuse('StaffMember_left_in_charge', 'Assignments end on leaving');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "StaffMember_left_in_charge" AFTER UPDATE ON "StaffMember" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW WHEN (NEW."state" = 'LEFT') EXECUTE FUNCTION paideon_activities_staff_left();

-- ───── Placements (ACT-02) ─────
ALTER TABLE "HousePlacement" ADD CONSTRAINT "HousePlacement_dates" CHECK ("to" IS NULL OR "to" >= "from" - 1);
CREATE UNIQUE INDEX "HousePlacement_one_open" ON "HousePlacement"("studentId") WHERE "to" IS NULL;
ALTER TABLE "HousePlacement" ADD CONSTRAINT "HousePlacement_no_overlap" EXCLUDE USING gist
  ("studentId" WITH =, daterange("from", "to" + 1) WITH &&);

CREATE FUNCTION paideon_activities_placement() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE h "ActivityHouseState";
BEGIN
  IF NEW."to" IS NOT NULL THEN
    PERFORM paideon_activities_refuse('HousePlacement_new', 'A new placement is current');
  END IF;
  IF NOT paideon_activities_active_student(NEW."studentId") THEN
    PERFORM paideon_activities_refuse('HousePlacement_student', 'Only an active student is placed');
  END IF;
  SELECT "state" INTO h FROM "House" WHERE "id" = NEW."houseId" FOR SHARE;
  IF h = 'RETIRED' THEN
    PERFORM paideon_activities_refuse('HousePlacement_house_retired', 'A retired house takes no new students');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "HousePlacement_rules" BEFORE INSERT ON "HousePlacement" FOR EACH ROW EXECUTE FUNCTION paideon_activities_placement();
CREATE TRIGGER "HousePlacement_fixed" BEFORE UPDATE ON "HousePlacement" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('studentId', 'houseId', 'from');
CREATE TRIGGER "HousePlacement_ended" BEFORE UPDATE ON "HousePlacement" FOR EACH ROW EXECUTE FUNCTION paideon_activities_once('to');
CREATE TRIGGER "HousePlacement_no_delete" BEFORE DELETE ON "HousePlacement" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();

-- ───── House points (ACT-03) ─────
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_points" CHECK ("points" <> 0);
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_reason" CHECK ("reasonId" IS NOT NULL OR "itemId" IS NOT NULL);
-- A reversal is made with no request body, so it needs no note of its own.
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_note" CHECK (
  ("note" IS NULL OR btrim("note") <> '') AND ("points" >= 0 OR "reversesId" IS NOT NULL OR "note" IS NOT NULL));
ALTER TABLE "HousePointEntry" ADD CONSTRAINT "HousePointEntry_item" CHECK (
  "itemId" IS NULL OR ("eventId" IS NOT NULL AND "studentId" IS NOT NULL));

CREATE FUNCTION paideon_activities_points() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE o "HousePointEntry"%ROWTYPE; item_event uuid;
BEGIN
  IF NEW."reversesId" IS NOT NULL THEN
    -- The same house, student, date and event, so that the mistake cancels out
    -- in the term where it was counted (ACT-04).
    SELECT * INTO o FROM "HousePointEntry" WHERE "id" = NEW."reversesId";
    IF FOUND AND (NEW."points" <> -o."points" OR NEW."houseId" <> o."houseId" OR NEW."studentId" IS DISTINCT FROM o."studentId"
                  OR NEW."date" <> o."date" OR NEW."eventId" IS DISTINCT FROM o."eventId" OR NEW."itemId" IS DISTINCT FROM o."itemId") THEN
      PERFORM paideon_activities_refuse('HousePointEntry_reversal', 'A reversal takes back exactly the entry it names');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."studentId" IS NOT NULL AND NOT EXISTS (
       SELECT 1 FROM "HousePlacement" p WHERE p."studentId" = NEW."studentId" AND p."houseId" = NEW."houseId"
         AND p."from" <= NEW."date" AND (p."to" IS NULL OR p."to" >= NEW."date")) THEN
    PERFORM paideon_activities_refuse('HousePointEntry_student_house', 'The points count for the student''s house on that date');
  END IF;
  IF EXISTS (SELECT 1 FROM "HousePointReason" r WHERE r."id" = NEW."reasonId" AND r."removedAt" IS NOT NULL) THEN
    PERFORM paideon_activities_refuse('HousePointEntry_reason_removed', 'This reason is no longer on the list');
  END IF;
  IF NEW."itemId" IS NOT NULL THEN
    SELECT "eventId" INTO item_event FROM "SchoolEventItem" WHERE "id" = NEW."itemId" FOR NO KEY UPDATE;
    IF item_event IS DISTINCT FROM NEW."eventId" THEN
      PERFORM paideon_activities_refuse('HousePointEntry_item_event', 'The item belongs to another event');
    END IF;
    IF EXISTS (SELECT 1 FROM "HousePointEntry" e WHERE e."itemId" = NEW."itemId" AND e."studentId" = NEW."studentId"
                 AND e."reversesId" IS NULL
                 AND NOT EXISTS (SELECT 1 FROM "HousePointEntry" r WHERE r."reversesId" = e."id")) THEN
      PERFORM paideon_activities_refuse('HousePointEntry_one_per_result', 'Reverse the earlier points of this result first');
    END IF;
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "HousePointEntry_rules" BEFORE INSERT ON "HousePointEntry" FOR EACH ROW EXECUTE FUNCTION paideon_activities_points();
CREATE TRIGGER "HousePointEntry_kept" BEFORE UPDATE OR DELETE ON "HousePointEntry" FOR EACH ROW EXECUTE FUNCTION paideon_activities_kept();

-- ───── Club requests (ACT-07) ─────
ALTER TABLE "ClubRequest" ADD CONSTRAINT "ClubRequest_decision" CHECK (
  ("state" = 'WAITING') = ("decidedAt" IS NULL) AND ("decidedAt" IS NULL) = ("decidedById" IS NULL));
CREATE UNIQUE INDEX "ClubRequest_one_waiting" ON "ClubRequest"("clubId", "studentId") WHERE "state" = 'WAITING';

CREATE FUNCTION paideon_activities_request() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF OLD."state" <> 'WAITING' THEN
      PERFORM paideon_activities_refuse('ClubRequest_decided', 'The request is not waiting');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."state" <> 'WAITING' THEN
    PERFORM paideon_activities_refuse('ClubRequest_new', 'A new request is waiting');
  END IF;
  IF EXISTS (SELECT 1 FROM "Club" WHERE "id" = NEW."clubId" AND "state" = 'CLOSED') THEN
    PERFORM paideon_activities_refuse('ClubRequest_club_closed', 'A closed club takes no new members');
  END IF;
  IF NOT paideon_activities_active_student(NEW."studentId") THEN
    PERFORM paideon_activities_refuse('ClubRequest_student', 'Only an active student asks to join');
  END IF;
  IF EXISTS (SELECT 1 FROM "ClubMembership" WHERE "clubId" = NEW."clubId" AND "studentId" = NEW."studentId" AND "to" IS NULL) THEN
    PERFORM paideon_activities_refuse('ClubRequest_member', 'The student is already a member');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "ClubRequest_rules" BEFORE INSERT OR UPDATE ON "ClubRequest" FOR EACH ROW EXECUTE FUNCTION paideon_activities_request();
CREATE TRIGGER "ClubRequest_fixed" BEFORE UPDATE ON "ClubRequest" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('clubId', 'studentId');

CREATE FUNCTION paideon_activities_request_approved() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "ClubMembership" WHERE "clubId" = NEW."clubId" AND "studentId" = NEW."studentId" AND "to" IS NULL) THEN
    PERFORM paideon_activities_refuse('ClubRequest_membership', 'Approving a request makes the student a member');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "ClubRequest_membership" AFTER UPDATE ON "ClubRequest" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW WHEN (NEW."state" = 'APPROVED') EXECUTE FUNCTION paideon_activities_request_approved();
CREATE CONSTRAINT TRIGGER "ClubRequest_kept" AFTER DELETE ON "ClubRequest" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_goes_with('Club', 'clubId');

-- ───── Club memberships (ACT-07, ACT-10) ─────
ALTER TABLE "ClubMembership" ADD CONSTRAINT "ClubMembership_dates" CHECK ("to" IS NULL OR "to" >= "from" - 1);
CREATE UNIQUE INDEX "ClubMembership_one_open" ON "ClubMembership"("clubId", "studentId") WHERE "to" IS NULL;
-- Ended periods may touch or overlap, so that a student can leave and rejoin on
-- one day. Attendance counts a session once, whatever periods cover it.

-- The limits are checked when a student joins. The rows are locked so that two
-- people cannot take the last place at once.
CREATE FUNCTION paideon_activities_join() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE c "Club"%ROWTYPE; lim integer;
BEGIN
  IF NEW."to" IS NOT NULL THEN
    PERFORM paideon_activities_refuse('ClubMembership_new', 'A new membership is current');
  END IF;
  PERFORM 1 FROM "Student" WHERE "id" = NEW."studentId" FOR NO KEY UPDATE;
  SELECT * INTO c FROM "Club" WHERE "id" = NEW."clubId" FOR NO KEY UPDATE;
  IF c."state" = 'CLOSED' THEN
    PERFORM paideon_activities_refuse('ClubMembership_club_closed', 'A closed club takes no new members');
  END IF;
  IF NOT paideon_activities_active_student(NEW."studentId") THEN
    PERFORM paideon_activities_refuse('ClubMembership_student', 'Only an active student joins a club');
  END IF;
  IF EXISTS (SELECT 1 FROM "ClubGrade" g WHERE g."clubId" = NEW."clubId")
     AND NOT EXISTS (SELECT 1 FROM "ClubGrade" g WHERE g."clubId" = NEW."clubId"
                     AND g."gradeId" = paideon_activities_grade(NEW."studentId")) THEN
    PERFORM paideon_activities_refuse('ClubMembership_grade', 'The student''s grade is not allowed');
  END IF;
  IF c."places" <= (SELECT count(*) FROM "ClubMembership" WHERE "clubId" = NEW."clubId" AND "to" IS NULL) THEN
    PERFORM paideon_activities_refuse('ClubMembership_places', 'There are no places');
  END IF;
  SELECT "clubLimit" INTO lim FROM "ActivitySettings" WHERE "schoolId" = NEW."schoolId";
  IF lim <= (SELECT count(*) FROM "ClubMembership" WHERE "studentId" = NEW."studentId" AND "to" IS NULL) THEN
    PERFORM paideon_activities_refuse('ClubMembership_limit', 'The student is in as many clubs as allowed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "ClubMembership_rules" BEFORE INSERT ON "ClubMembership" FOR EACH ROW EXECUTE FUNCTION paideon_activities_join();
CREATE TRIGGER "ClubMembership_fixed" BEFORE UPDATE ON "ClubMembership" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('clubId', 'studentId', 'from');
CREATE TRIGGER "ClubMembership_ended" BEFORE UPDATE ON "ClubMembership" FOR EACH ROW EXECUTE FUNCTION paideon_activities_once('to');
CREATE TRIGGER "ClubMembership_no_delete" BEFORE DELETE ON "ClubMembership" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();

-- STU-33: a student who leaves the school leaves all clubs.
CREATE FUNCTION paideon_activities_student_left() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM "Student" s JOIN "ClubMembership" m ON m."studentId" = s."id"
             WHERE s."id" = NEW."id" AND s."state" = 'LEFT' AND m."to" IS NULL) THEN
    PERFORM paideon_activities_refuse('Student_left_clubs', 'A student who leaves the school leaves all clubs');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "Student_left_clubs" AFTER UPDATE ON "Student" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW WHEN (NEW."state" = 'LEFT') EXECUTE FUNCTION paideon_activities_student_left();

-- ───── Club sessions (ACT-08) ─────
ALTER TABLE "ClubSession" ADD CONSTRAINT "ClubSession_text" CHECK (
  ("place" IS NULL OR btrim("place") <> '') AND ("note" IS NULL OR btrim("note") <> ''));

CREATE FUNCTION paideon_activities_session() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."date" < (SELECT ("createdAt" AT TIME ZONE 'Asia/Colombo')::date FROM "Club" WHERE "id" = NEW."clubId") THEN
    PERFORM paideon_activities_refuse('ClubSession_before_club', 'The date is before the club existed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "ClubSession_rules" BEFORE INSERT OR UPDATE OF "date" ON "ClubSession" FOR EACH ROW EXECUTE FUNCTION paideon_activities_session();
CREATE TRIGGER "ClubSession_fixed" BEFORE UPDATE ON "ClubSession" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('clubId');
CREATE CONSTRAINT TRIGGER "ClubSession_kept" AFTER DELETE ON "ClubSession" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_goes_with('Club', 'clubId');

-- Every person marked was a member on the date, also after the date is changed.
CREATE FUNCTION paideon_activities_marked_members(p_session uuid) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM "ClubSessionAttendance" a JOIN "ClubSession" s ON s."id" = a."sessionId"
             WHERE s."id" = p_session AND NOT EXISTS (
               SELECT 1 FROM "ClubMembership" m WHERE m."clubId" = s."clubId" AND m."studentId" = a."studentId"
                 AND m."from" <= s."date" AND (m."to" IS NULL OR m."to" >= s."date"))) THEN
    PERFORM paideon_activities_refuse('ClubSessionAttendance_member', 'A person marked is not a member on that date');
  END IF;
END $$;
CREATE FUNCTION paideon_activities_attendance_check() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_TABLE_NAME = 'ClubSession' THEN PERFORM paideon_activities_marked_members(NEW."id");
  ELSE PERFORM paideon_activities_marked_members((to_jsonb(NEW) ->> 'sessionId')::uuid);
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "ClubSessionAttendance_member" AFTER INSERT OR UPDATE ON "ClubSessionAttendance" DEFERRABLE INITIALLY IMMEDIATE
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_attendance_check();
CREATE CONSTRAINT TRIGGER "ClubSession_members" AFTER UPDATE ON "ClubSession" DEFERRABLE INITIALLY IMMEDIATE
  FOR EACH ROW WHEN (NEW."date" IS DISTINCT FROM OLD."date") EXECUTE FUNCTION paideon_activities_attendance_check();
CREATE TRIGGER "ClubSessionAttendance_fixed" BEFORE UPDATE ON "ClubSessionAttendance" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('sessionId', 'studentId');
CREATE CONSTRAINT TRIGGER "ClubSessionAttendance_kept" AFTER DELETE ON "ClubSessionAttendance" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_goes_with('ClubSession', 'sessionId');

-- ───── Positions (ACT-09) ─────
ALTER TABLE "ActivityPositionHolder" ADD CONSTRAINT "ActivityPositionHolder_dates" CHECK ("to" IS NULL OR "to" >= "from" - 1);
CREATE UNIQUE INDEX "ActivityPositionHolder_one_open" ON "ActivityPositionHolder"
  ("positionId", "studentId", (COALESCE("houseId", "clubId", '00000000-0000-0000-0000-000000000000'::uuid))) WHERE "to" IS NULL;

CREATE FUNCTION paideon_activities_position() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."for" <> OLD."for" AND EXISTS (SELECT 1 FROM "ActivityPositionHolder" h WHERE h."positionId" = OLD."id") THEN
    PERFORM paideon_activities_refuse('ActivityPosition_for_fixed', 'A position that has been held keeps what it is for');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "ActivityPosition_for" BEFORE UPDATE ON "ActivityPosition" FOR EACH ROW EXECUTE FUNCTION paideon_activities_position();

CREATE FUNCTION paideon_activities_holder() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE p "ActivityPosition"%ROWTYPE;
BEGIN
  IF NEW."to" IS NOT NULL THEN
    PERFORM paideon_activities_refuse('ActivityPositionHolder_new', 'A new position is current');
  END IF;
  SELECT * INTO p FROM "ActivityPosition" WHERE "id" = NEW."positionId";
  IF p."removedAt" IS NOT NULL THEN
    PERFORM paideon_activities_refuse('ActivityPositionHolder_removed', 'This position is no longer on the list');
  END IF;
  IF (p."for" = 'HOUSE') <> (NEW."houseId" IS NOT NULL) OR (p."for" = 'CLUB') <> (NEW."clubId" IS NOT NULL) THEN
    PERFORM paideon_activities_refuse('ActivityPositionHolder_fit', 'The house or club does not fit the position');
  END IF;
  IF NOT paideon_activities_active_student(NEW."studentId") THEN
    PERFORM paideon_activities_refuse('ActivityPositionHolder_student', 'Only an active student takes a position');
  END IF;
  -- The holder of a house or club position belongs to it, now or on the start date.
  IF (NEW."houseId" IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM "HousePlacement" m WHERE m."houseId" = NEW."houseId" AND m."studentId" = NEW."studentId"
          AND (m."to" IS NULL OR (m."from" <= NEW."from" AND m."to" >= NEW."from"))))
     OR (NEW."clubId" IS NOT NULL AND NOT EXISTS (
        SELECT 1 FROM "ClubMembership" m WHERE m."clubId" = NEW."clubId" AND m."studentId" = NEW."studentId"
          AND (m."to" IS NULL OR (m."from" <= NEW."from" AND m."to" >= NEW."from")))) THEN
    PERFORM paideon_activities_refuse('ActivityPositionHolder_member', 'The holder does not belong to that house or club');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "ActivityPositionHolder_rules" BEFORE INSERT ON "ActivityPositionHolder" FOR EACH ROW EXECUTE FUNCTION paideon_activities_holder();
CREATE TRIGGER "ActivityPositionHolder_fixed" BEFORE UPDATE ON "ActivityPositionHolder" FOR EACH ROW
  EXECUTE FUNCTION paideon_activities_fixed('positionId', 'studentId', 'houseId', 'clubId', 'from');
CREATE TRIGGER "ActivityPositionHolder_ended" BEFORE UPDATE ON "ActivityPositionHolder" FOR EACH ROW EXECUTE FUNCTION paideon_activities_once('to');
CREATE TRIGGER "ActivityPositionHolder_no_delete" BEFORE DELETE ON "ActivityPositionHolder" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();

-- ───── Events (ACT-11, ACT-12) ─────
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_text" CHECK (
  btrim("name") <> '' AND ("venue" IS NULL OR btrim("venue") <> '') AND ("description" IS NULL OR btrim("description") <> '')
  AND ("returnComment" IS NULL OR btrim("returnComment") <> '') AND ("cancelReason" IS NULL OR btrim("cancelReason") <> ''));
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_dates" CHECK ("end" > "start");
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_places" CHECK ("places" IS NULL OR "places" > 0);
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_submitted" CHECK (
  ("submittedAt" IS NULL) = ("submittedById" IS NULL) AND ("state" <> 'WAITING' OR "submittedAt" IS NOT NULL));
-- An approved event, also one cancelled later, has its calendar entry.
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_approved" CHECK (
  ("approvedAt" IS NULL) = ("approvedById" IS NULL) AND ("approvedAt" IS NULL) = ("calendarEntryId" IS NULL)
  AND ("state" <> 'APPROVED' OR "approvedAt" IS NOT NULL) AND ("state" NOT IN ('DRAFT', 'WAITING') OR "approvedAt" IS NULL));
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_cancelled" CHECK (
  ("state" = 'CANCELLED') = ("cancelledAt" IS NOT NULL) AND ("cancelledAt" IS NULL) = ("cancelledById" IS NULL)
  AND ("cancelledAt" IS NULL) = ("cancelReason" IS NULL));
ALTER TABLE "SchoolEvent" ADD CONSTRAINT "SchoolEvent_registration_open" CHECK (NOT "registrationOpen" OR "state" = 'APPROVED');

CREATE FUNCTION paideon_activities_event() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF paideon_activities_school_exists(OLD."schoolId") THEN
      PERFORM paideon_activities_refuse('SchoolEvent_kept', 'An event is cancelled, never deleted');
    END IF;
    RETURN OLD;
  END IF;
  IF TG_OP = 'INSERT' THEN
    IF NEW."state" <> 'DRAFT' THEN
      PERFORM paideon_activities_refuse('SchoolEvent_new_state', 'A new event is a draft');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."state" = 'CANCELLED' THEN
    PERFORM paideon_activities_refuse('SchoolEvent_cancelled_fixed', 'A cancelled event cannot be changed');
  END IF;
  IF NEW."state" <> OLD."state" AND (OLD."state"::text, NEW."state"::text) NOT IN (
       ('DRAFT', 'WAITING'), ('DRAFT', 'CANCELLED'), ('WAITING', 'DRAFT'), ('WAITING', 'APPROVED'),
       ('WAITING', 'CANCELLED'), ('APPROVED', 'CANCELLED')) THEN
    PERFORM paideon_activities_refuse('SchoolEvent_transition', format('An event cannot go from %s to %s', OLD."state", NEW."state"));
  END IF;
  IF OLD."state" = 'WAITING' AND NEW."state" = 'DRAFT' AND NEW."returnComment" IS NULL THEN
    PERFORM paideon_activities_refuse('SchoolEvent_return_comment', 'An event is returned with a comment');
  END IF;
  IF OLD."calendarEntryId" IS NOT NULL AND (NEW."calendarEntryId" IS DISTINCT FROM OLD."calendarEntryId"
       OR NEW."approvedAt" IS DISTINCT FROM OLD."approvedAt" OR NEW."approvedById" IS DISTINCT FROM OLD."approvedById") THEN
    PERFORM paideon_activities_refuse('SchoolEvent_approval_fixed', 'The approval and its calendar entry do not change');
  END IF;
  -- Sending it again clears the comment, so that a second return needs its own.
  IF OLD."state" = 'DRAFT' AND NEW."state" = 'WAITING' THEN NEW."returnComment" := NULL; END IF;
  IF NEW."state" = 'CANCELLED' THEN NEW."registrationOpen" := false; END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "SchoolEvent_rules" BEFORE INSERT OR UPDATE OR DELETE ON "SchoolEvent" FOR EACH ROW EXECUTE FUNCTION paideon_activities_event();

-- An event is made with a teacher in charge, and needs a current one to be sent
-- or approved. A later leaving may leave it without one.
CREATE FUNCTION paideon_activities_event_teacher() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "InChargeAssignment" a WHERE a."eventId" = NEW."id"
                 AND (TG_OP = 'INSERT' OR a."endDate" IS NULL OR a."endDate" >= paideon_activities_today())) THEN
    PERFORM paideon_activities_refuse('SchoolEvent_teacher', 'An event has a teacher in charge');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "SchoolEvent_teacher" AFTER INSERT ON "SchoolEvent" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_event_teacher();
CREATE CONSTRAINT TRIGGER "SchoolEvent_teacher_to_send" AFTER UPDATE ON "SchoolEvent" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW WHEN (NEW."state" <> OLD."state" AND NEW."state" IN ('WAITING', 'APPROVED'))
  EXECUTE FUNCTION paideon_activities_event_teacher();

ALTER TABLE "SchoolEventAudience" ADD CONSTRAINT "SchoolEventAudience_target" CHECK (
  num_nonnulls("sectionId", "gradeId", "classId", "clubId", "houseId", "personId")
    = CASE WHEN "kind" IN ('WHOLE_SCHOOL', 'STAFF') THEN 0 ELSE 1 END
  AND ("kind" <> 'SECTION' OR "sectionId" IS NOT NULL) AND ("kind" <> 'GRADE' OR "gradeId" IS NOT NULL)
  AND ("kind" <> 'CLASS' OR "classId" IS NOT NULL) AND ("kind" <> 'CLUB' OR "clubId" IS NOT NULL)
  AND ("kind" <> 'HOUSE' OR "houseId" IS NOT NULL) AND ("kind" <> 'PERSON' OR "personId" IS NOT NULL));
ALTER TABLE "SchoolEventEligibility" ADD CONSTRAINT "SchoolEventEligibility_one" CHECK (num_nonnulls("gradeId", "houseId") = 1);

-- What hangs on a cancelled event stays as it was.
CREATE FUNCTION paideon_activities_of_cancelled() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb := to_jsonb(CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END);
BEGIN
  IF paideon_activities_school_exists((r ->> 'schoolId')::uuid)
     AND EXISTS (SELECT 1 FROM "SchoolEvent" WHERE "id" = (r ->> 'eventId')::uuid AND "state" = 'CANCELLED') THEN
    PERFORM paideon_activities_refuse(TG_TABLE_NAME || '_cancelled', 'A cancelled event cannot be changed');
  END IF;
  RETURN CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END;
END $$;
CREATE TRIGGER "SchoolEventAudience_cancelled" BEFORE INSERT OR UPDATE OR DELETE ON "SchoolEventAudience" FOR EACH ROW EXECUTE FUNCTION paideon_activities_of_cancelled();
CREATE TRIGGER "SchoolEventEligibility_cancelled" BEFORE INSERT OR UPDATE OR DELETE ON "SchoolEventEligibility" FOR EACH ROW EXECUTE FUNCTION paideon_activities_of_cancelled();
CREATE TRIGGER "SchoolEventItem_cancelled" BEFORE INSERT OR UPDATE OR DELETE ON "SchoolEventItem" FOR EACH ROW EXECUTE FUNCTION paideon_activities_of_cancelled();

-- The calendar entry of an approved event says what the event says. The event is
-- changed here, never in the calendar (CAL-03).
CREATE FUNCTION paideon_activities_event_entry(p_event uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE e "SchoolEvent"%ROWTYPE; c "CalendarEntry"%ROWTYPE; want text;
BEGIN
  SELECT * INTO e FROM "SchoolEvent" WHERE "id" = p_event;
  IF NOT FOUND OR e."calendarEntryId" IS NULL THEN RETURN; END IF;
  SELECT * INTO c FROM "CalendarEntry" WHERE "id" = e."calendarEntryId";
  IF NOT FOUND THEN RETURN; END IF;
  want := CASE WHEN e."kind" IN ('SPORTS_MEET', 'TOURNAMENT') THEN 'SPORTS' WHEN e."kind" = 'CULTURAL' THEN 'CULTURAL'
               WHEN e."kind" = 'TRIP' THEN 'TRIP' ELSE 'SCHOOL_EVENT' END;
  IF (SELECT "providedKey"::text FROM "CalendarCategory" WHERE "id" = c."categoryId") IS DISTINCT FROM want THEN
    PERFORM paideon_activities_refuse('SchoolEvent_calendar_category', 'The entry is not in the category of this kind of event');
  END IF;
  IF c."title" <> e."name" OR c."allDay" OR c."repeats" IS NOT NULL
     OR c."startDate" <> (e."start" AT TIME ZONE 'Asia/Colombo')::date
     OR c."startTime" IS DISTINCT FROM (e."start" AT TIME ZONE 'Asia/Colombo')::time(0)
     OR c."endDate" <> (e."end" AT TIME ZONE 'Asia/Colombo')::date
     OR c."endTime" IS DISTINCT FROM (e."end" AT TIME ZONE 'Asia/Colombo')::time(0)
     OR c."roomId" IS NOT NULL OR c."placeText" IS DISTINCT FROM e."venue" OR c."description" IS DISTINCT FROM e."description" THEN
    PERFORM paideon_activities_refuse('SchoolEvent_calendar_entry', 'The calendar entry and the event differ');
  END IF;
  IF c."state"::text <> (CASE WHEN e."state" = 'CANCELLED' THEN 'CANCELLED' ELSE 'PUBLISHED' END) THEN
    PERFORM paideon_activities_refuse('SchoolEvent_calendar_state', 'The entry is published or cancelled with the event');
  END IF;
  want := COALESCE((SELECT "kind"::text FROM "SchoolEventAudience" WHERE "eventId" = e."id" AND "kind" IN ('WHOLE_SCHOOL', 'STAFF') LIMIT 1), 'CHOSEN');
  IF c."audienceKind"::text <> want
     OR EXISTS (SELECT COALESCE("sectionId", "gradeId", "classId", "clubId", "houseId", "personId") FROM "SchoolEventAudience"
                  WHERE "eventId" = e."id" AND "kind" NOT IN ('WHOLE_SCHOOL', 'STAFF')
                EXCEPT SELECT COALESCE("sectionId", "gradeId", "classId", "clubId", "houseId", "personId") FROM "CalendarEntryAudience"
                  WHERE "entryId" = c."id")
     OR EXISTS (SELECT COALESCE("sectionId", "gradeId", "classId", "clubId", "houseId", "personId") FROM "CalendarEntryAudience"
                  WHERE "entryId" = c."id"
                EXCEPT SELECT COALESCE("sectionId", "gradeId", "classId", "clubId", "houseId", "personId") FROM "SchoolEventAudience"
                  WHERE "eventId" = e."id") THEN
    PERFORM paideon_activities_refuse('SchoolEvent_calendar_audience', 'The entry and the event have different audiences');
  END IF;
END $$;

CREATE FUNCTION paideon_activities_event_check() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r jsonb := to_jsonb(CASE WHEN TG_OP = 'DELETE' THEN OLD ELSE NEW END); ev uuid; n bigint; wide bigint;
BEGIN
  IF TG_TABLE_NAME IN ('CalendarEntry', 'CalendarEntryAudience') THEN
    FOR ev IN SELECT "id" FROM "SchoolEvent" WHERE "calendarEntryId"
        = (CASE WHEN TG_TABLE_NAME = 'CalendarEntry' THEN r ->> 'id' ELSE r ->> 'entryId' END)::uuid LOOP
      PERFORM paideon_activities_event_entry(ev);
    END LOOP;
    RETURN NULL;
  END IF;
  ev := (CASE WHEN TG_TABLE_NAME = 'SchoolEvent' THEN r ->> 'id' ELSE r ->> 'eventId' END)::uuid;
  IF NOT EXISTS (SELECT 1 FROM "SchoolEvent" WHERE "id" = ev) THEN RETURN NULL; END IF;
  SELECT count(*), count(*) FILTER (WHERE "kind" IN ('WHOLE_SCHOOL', 'STAFF')) INTO n, wide
    FROM "SchoolEventAudience" WHERE "eventId" = ev;
  IF n = 0 OR (wide > 0 AND n > 1) THEN
    PERFORM paideon_activities_refuse('SchoolEvent_audience', 'The whole school or staff stands alone; otherwise choose at least one');
  END IF;
  PERFORM paideon_activities_event_entry(ev);
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "SchoolEvent_complete" AFTER INSERT OR UPDATE ON "SchoolEvent" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_event_check();
CREATE CONSTRAINT TRIGGER "SchoolEventAudience_complete" AFTER INSERT OR UPDATE OR DELETE ON "SchoolEventAudience" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_event_check();
CREATE CONSTRAINT TRIGGER "CalendarEntry_event" AFTER UPDATE ON "CalendarEntry" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_event_check();
CREATE CONSTRAINT TRIGGER "CalendarEntryAudience_event" AFTER INSERT OR UPDATE OR DELETE ON "CalendarEntryAudience" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_event_check();

-- ───── Registrations and consent (ACT-13, ACT-14) ─────
ALTER TABLE "SchoolEventRegistration" ADD CONSTRAINT "SchoolEventRegistration_cancelled" CHECK (
  ("state" = 'CANCELLED') = ("cancelledAt" IS NOT NULL) AND ("cancelledAt" IS NULL) = ("cancelledById" IS NULL));
CREATE UNIQUE INDEX "SchoolEventRegistration_one_current" ON "SchoolEventRegistration"("eventId", "studentId") WHERE "state" = 'REGISTERED';

-- Is the student in the audience of the event?
CREATE FUNCTION paideon_activities_in_audience(p_event uuid, p_student uuid) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT EXISTS (
    SELECT 1 FROM "SchoolEventAudience" a
    LEFT JOIN "ClassMembership" m ON m."studentId" = p_student AND m."endDate" IS NULL
    LEFT JOIN "SchoolClass" c ON c."id" = m."classId"
    WHERE a."eventId" = p_event AND (
         a."kind" = 'WHOLE_SCHOOL'
      OR a."gradeId" = c."gradeId"
      OR a."classId" = c."id"
      OR EXISTS (SELECT 1 FROM "SectionGrade" g WHERE g."sectionId" = a."sectionId" AND g."gradeId" = c."gradeId")
      OR EXISTS (SELECT 1 FROM "SectionStream" t WHERE t."sectionId" = a."sectionId" AND t."streamId" = c."streamId")
      OR EXISTS (SELECT 1 FROM "ClubMembership" cm WHERE cm."clubId" = a."clubId" AND cm."studentId" = p_student AND cm."to" IS NULL)
      OR a."houseId" = paideon_activities_house(p_student)
      OR a."personId" = (SELECT s."personId" FROM "Student" s WHERE s."id" = p_student)))
$$;

-- Eligibility by grade and by house, each only when listed; with neither, the audience.
CREATE FUNCTION paideon_activities_eligible(p_event uuid, p_student uuid) RETURNS boolean LANGUAGE sql STABLE AS $$
  SELECT CASE WHEN NOT EXISTS (SELECT 1 FROM "SchoolEventEligibility" WHERE "eventId" = p_event)
    THEN paideon_activities_in_audience(p_event, p_student)
    ELSE (NOT EXISTS (SELECT 1 FROM "SchoolEventEligibility" WHERE "eventId" = p_event AND "gradeId" IS NOT NULL)
          OR EXISTS (SELECT 1 FROM "SchoolEventEligibility" WHERE "eventId" = p_event AND "gradeId" = paideon_activities_grade(p_student)))
     AND (NOT EXISTS (SELECT 1 FROM "SchoolEventEligibility" WHERE "eventId" = p_event AND "houseId" IS NOT NULL)
          OR EXISTS (SELECT 1 FROM "SchoolEventEligibility" WHERE "eventId" = p_event AND "houseId" = paideon_activities_house(p_student)))
  END
$$;

CREATE FUNCTION paideon_activities_has_consent(p_event uuid, p_student uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "SchoolEventConsent" WHERE "eventId" = p_event AND "studentId" = p_student AND "received") $$;

CREATE FUNCTION paideon_activities_registration() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE e "SchoolEvent"%ROWTYPE;
BEGIN
  -- Locked so that two people cannot take the last place at once.
  SELECT * INTO e FROM "SchoolEvent" WHERE "id" = NEW."eventId" FOR NO KEY UPDATE;
  IF TG_OP = 'UPDATE' THEN
    IF OLD."state" = 'CANCELLED' THEN
      PERFORM paideon_activities_refuse('SchoolEventRegistration_cancelled_fixed', 'Register again instead');
    END IF;
    -- A trip registration without consent can always be taken back.
    IF NEW."state" = 'CANCELLED' AND now() > e."deadline"
       AND NOT (e."kind" = 'TRIP' AND NOT paideon_activities_has_consent(e."id", NEW."studentId")) THEN
      PERFORM paideon_activities_refuse('SchoolEventRegistration_cancel_late', 'The deadline for cancelling has passed');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."state" <> 'REGISTERED' THEN
    PERFORM paideon_activities_refuse('SchoolEventRegistration_new', 'A new registration is registered');
  END IF;
  IF e."state" <> 'APPROVED' OR NOT e."registrationOpen" THEN
    PERFORM paideon_activities_refuse('SchoolEventRegistration_closed', 'Registration is closed');
  END IF;
  IF now() > e."deadline" THEN
    PERFORM paideon_activities_refuse('SchoolEventRegistration_deadline', 'The deadline has passed');
  END IF;
  IF e."places" <= (SELECT count(*) FROM "SchoolEventRegistration" WHERE "eventId" = e."id" AND "state" = 'REGISTERED') THEN
    PERFORM paideon_activities_refuse('SchoolEventRegistration_full', 'The places are full');
  END IF;
  IF NOT paideon_activities_active_student(NEW."studentId") OR NOT paideon_activities_eligible(e."id", NEW."studentId") THEN
    PERFORM paideon_activities_refuse('SchoolEventRegistration_eligible', 'The student is not eligible');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "SchoolEventRegistration_rules" BEFORE INSERT OR UPDATE ON "SchoolEventRegistration" FOR EACH ROW EXECUTE FUNCTION paideon_activities_registration();
CREATE TRIGGER "SchoolEventRegistration_fixed" BEFORE UPDATE ON "SchoolEventRegistration" FOR EACH ROW
  EXECUTE FUNCTION paideon_activities_fixed('eventId', 'studentId', 'registeredById');
CREATE TRIGGER "SchoolEventRegistration_no_delete" BEFORE DELETE ON "SchoolEventRegistration" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();

ALTER TABLE "SchoolEventConsent" ADD CONSTRAINT "SchoolEventConsent_dated" CHECK ("received" = ("date" IS NOT NULL));
CREATE FUNCTION paideon_activities_consent() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' AND NOT EXISTS (SELECT 1 FROM "SchoolEvent" WHERE "id" = NEW."eventId" AND "kind" = 'TRIP') THEN
    PERFORM paideon_activities_refuse('SchoolEventConsent_trip', 'Consent is recorded for trips');
  END IF;
  IF NEW."date" > paideon_activities_today() THEN
    PERFORM paideon_activities_refuse('SchoolEventConsent_date', 'The date is in the future');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "SchoolEventConsent_rules" BEFORE INSERT OR UPDATE ON "SchoolEventConsent" FOR EACH ROW EXECUTE FUNCTION paideon_activities_consent();
CREATE TRIGGER "SchoolEventConsent_fixed" BEFORE UPDATE ON "SchoolEventConsent" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('eventId', 'studentId');
CREATE TRIGGER "SchoolEventConsent_no_delete" BEFORE DELETE ON "SchoolEventConsent" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();

-- A student with a trip event is registered as going only with consent received.
CREATE FUNCTION paideon_activities_trip_consent() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE ev uuid := (to_jsonb(NEW) ->> CASE WHEN TG_TABLE_NAME = 'SchoolEvent' THEN 'id' ELSE 'eventId' END)::uuid;
BEGIN
  IF EXISTS (SELECT 1 FROM "SchoolEvent" e JOIN "SchoolEventRegistration" r ON r."eventId" = e."id"
             WHERE e."id" = ev AND e."kind" = 'TRIP' AND r."state" = 'REGISTERED'
               AND NOT paideon_activities_has_consent(ev, r."studentId")) THEN
    PERFORM paideon_activities_refuse('SchoolEventRegistration_consent', 'A student without consent cannot be marked as going');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "SchoolEventRegistration_consent" AFTER INSERT OR UPDATE ON "SchoolEventRegistration" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_trip_consent();
CREATE CONSTRAINT TRIGGER "SchoolEventConsent_withdrawn" AFTER UPDATE ON "SchoolEventConsent" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_trip_consent();
CREATE CONSTRAINT TRIGGER "SchoolEvent_trip_consent" AFTER UPDATE ON "SchoolEvent" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW WHEN (NEW."kind" = 'TRIP' AND OLD."kind" <> 'TRIP') EXECUTE FUNCTION paideon_activities_trip_consent();

-- ───── Items, entrants and results (ACT-15, ACT-16) ─────
ALTER TABLE "SchoolEventItem" ADD CONSTRAINT "SchoolEventItem_values" CHECK (
  btrim("name") <> '' AND ("houseLimit" IS NULL OR "houseLimit" > 0) AND "placesRecorded" >= 1);
CREATE TRIGGER "SchoolEventItem_fixed" BEFORE UPDATE ON "SchoolEventItem" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('eventId');
CREATE FUNCTION paideon_activities_item() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM "SchoolEventItemResult" WHERE "itemId" = NEW."id" AND "removedAt" IS NULL AND "place" > NEW."placesRecorded") THEN
    PERFORM paideon_activities_refuse('SchoolEventItem_places_used', 'A result already uses a later place');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "SchoolEventItem_places" BEFORE UPDATE ON "SchoolEventItem" FOR EACH ROW EXECUTE FUNCTION paideon_activities_item();

ALTER TABLE "SchoolEventItemEntrant" ADD CONSTRAINT "SchoolEventItemEntrant_removed_pair" CHECK (("removedAt" IS NULL) = ("removedById" IS NULL));
CREATE UNIQUE INDEX "SchoolEventItemEntrant_one_current" ON "SchoolEventItemEntrant"("itemId", "studentId") WHERE "removedAt" IS NULL;
CREATE FUNCTION paideon_activities_entrant() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE i "SchoolEventItem"%ROWTYPE; house uuid;
BEGIN
  IF NEW."removedAt" IS NOT NULL THEN
    PERFORM paideon_activities_refuse('SchoolEventItemEntrant_new', 'A new entrant is current');
  END IF;
  SELECT * INTO i FROM "SchoolEventItem" WHERE "id" = NEW."itemId" FOR NO KEY UPDATE;
  IF NOT EXISTS (SELECT 1 FROM "SchoolEventRegistration" WHERE "eventId" = i."eventId" AND "studentId" = NEW."studentId" AND "state" = 'REGISTERED') THEN
    PERFORM paideon_activities_refuse('SchoolEventItemEntrant_registered', 'An entrant is registered for the event');
  END IF;
  IF EXISTS (SELECT 1 FROM "SchoolEventItemGrade" g WHERE g."itemId" = i."id")
     AND NOT EXISTS (SELECT 1 FROM "SchoolEventItemGrade" g WHERE g."itemId" = i."id" AND g."gradeId" = paideon_activities_grade(NEW."studentId")) THEN
    PERFORM paideon_activities_refuse('SchoolEventItemEntrant_grade', 'The student''s grade is not eligible for the item');
  END IF;
  house := paideon_activities_house(NEW."studentId");
  IF house IS NOT NULL AND i."houseLimit" <= (SELECT count(*) FROM "SchoolEventItemEntrant" x
       WHERE x."itemId" = i."id" AND x."removedAt" IS NULL AND paideon_activities_house(x."studentId") = house) THEN
    PERFORM paideon_activities_refuse('SchoolEventItemEntrant_house_limit', 'The house has all its entrants for this item');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "SchoolEventItemEntrant_rules" BEFORE INSERT ON "SchoolEventItemEntrant" FOR EACH ROW EXECUTE FUNCTION paideon_activities_entrant();
CREATE TRIGGER "SchoolEventItemEntrant_fixed" BEFORE UPDATE ON "SchoolEventItemEntrant" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('itemId', 'studentId');
CREATE TRIGGER "SchoolEventItemEntrant_ended" BEFORE UPDATE ON "SchoolEventItemEntrant" FOR EACH ROW EXECUTE FUNCTION paideon_activities_once('removedAt');
CREATE CONSTRAINT TRIGGER "SchoolEventItemEntrant_kept" AFTER DELETE ON "SchoolEventItemEntrant" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_goes_with('SchoolEventItem', 'itemId');

ALTER TABLE "SchoolEventItemResult" ADD CONSTRAINT "SchoolEventItemResult_values" CHECK (
  "place" >= 1 AND ("removedAt" IS NULL) = ("removedById" IS NULL));
CREATE UNIQUE INDEX "SchoolEventItemResult_one_per_place" ON "SchoolEventItemResult"("itemId", "place") WHERE "removedAt" IS NULL;
CREATE UNIQUE INDEX "SchoolEventItemResult_one_per_student" ON "SchoolEventItemResult"("itemId", "studentId") WHERE "removedAt" IS NULL;
CREATE FUNCTION paideon_activities_result() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE i "SchoolEventItem"%ROWTYPE; e "SchoolEvent"%ROWTYPE;
BEGIN
  IF NEW."removedAt" IS NOT NULL THEN
    PERFORM paideon_activities_refuse('SchoolEventItemResult_new', 'A new result is current');
  END IF;
  SELECT * INTO i FROM "SchoolEventItem" WHERE "id" = NEW."itemId" FOR NO KEY UPDATE;
  SELECT * INTO e FROM "SchoolEvent" WHERE "id" = i."eventId";
  IF e."state" <> 'APPROVED' THEN
    PERFORM paideon_activities_refuse('SchoolEventItemResult_event', 'Results are recorded for an approved event');
  END IF;
  IF NEW."place" > i."placesRecorded" THEN
    PERFORM paideon_activities_refuse('SchoolEventItemResult_place', 'The item records fewer places');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM "ActivityPointsRow" p WHERE p."schoolId" = NEW."schoolId" AND p."eventKind" = e."kind" AND p."removedAt" IS NULL) THEN
    PERFORM paideon_activities_refuse('SchoolEventItemResult_points_table', 'This kind of event has no points table');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "SchoolEventItemResult_rules" BEFORE INSERT ON "SchoolEventItemResult" FOR EACH ROW EXECUTE FUNCTION paideon_activities_result();
CREATE TRIGGER "SchoolEventItemResult_fixed" BEFORE UPDATE ON "SchoolEventItemResult" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('itemId', 'studentId', 'place');
CREATE TRIGGER "SchoolEventItemResult_ended" BEFORE UPDATE ON "SchoolEventItemResult" FOR EACH ROW EXECUTE FUNCTION paideon_activities_once('removedAt');
CREATE TRIGGER "SchoolEventItemResult_no_delete" BEFORE DELETE ON "SchoolEventItemResult" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();

-- A current entrant has a current registration, and a current result is an
-- entrant's, whichever side changes.
CREATE FUNCTION paideon_activities_entries() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE student uuid := (to_jsonb(NEW) ->> 'studentId')::uuid;
BEGIN
  IF EXISTS (SELECT 1 FROM "SchoolEventItemEntrant" x JOIN "SchoolEventItem" i ON i."id" = x."itemId"
             WHERE x."studentId" = student AND x."removedAt" IS NULL AND NOT EXISTS (
               SELECT 1 FROM "SchoolEventRegistration" r WHERE r."eventId" = i."eventId" AND r."studentId" = student AND r."state" = 'REGISTERED')) THEN
    PERFORM paideon_activities_refuse('SchoolEventItemEntrant_registered', 'An entrant is registered for the event');
  END IF;
  IF EXISTS (SELECT 1 FROM "SchoolEventItemResult" r WHERE r."studentId" = student AND r."removedAt" IS NULL AND NOT EXISTS (
               SELECT 1 FROM "SchoolEventItemEntrant" x WHERE x."itemId" = r."itemId" AND x."studentId" = student AND x."removedAt" IS NULL)) THEN
    PERFORM paideon_activities_refuse('SchoolEventItemResult_entrant', 'A place goes to an entrant of the item');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "SchoolEventItemResult_entrant" AFTER INSERT ON "SchoolEventItemResult" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_entries();
CREATE CONSTRAINT TRIGGER "SchoolEventItemEntrant_results" AFTER UPDATE ON "SchoolEventItemEntrant" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_entries();
CREATE CONSTRAINT TRIGGER "SchoolEventRegistration_entries" AFTER UPDATE ON "SchoolEventRegistration" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_activities_entries();

-- ───── Reports (ACT-17) ─────
ALTER TABLE "SchoolEventReport" ADD CONSTRAINT "SchoolEventReport_text" CHECK (btrim("text") <> '');
CREATE FUNCTION paideon_activities_report() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM "SchoolEvent" WHERE "id" = NEW."eventId" AND "state" = 'APPROVED' AND "end" <= now()) THEN
    PERFORM paideon_activities_refuse('SchoolEventReport_event', 'A report follows an approved event that has taken place');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "SchoolEventReport_rules" BEFORE INSERT OR UPDATE ON "SchoolEventReport" FOR EACH ROW EXECUTE FUNCTION paideon_activities_report();
CREATE TRIGGER "SchoolEventReport_fixed" BEFORE UPDATE ON "SchoolEventReport" FOR EACH ROW EXECUTE FUNCTION paideon_activities_fixed('eventId');
CREATE TRIGGER "SchoolEventReport_no_delete" BEFORE DELETE ON "SchoolEventReport" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();

-- ───── Achievements (ACT-18) ─────
ALTER TABLE "StudentAchievement" ADD CONSTRAINT "StudentAchievement_values" CHECK (
  ("awardTypeId" IS NOT NULL OR "competition" IS NOT NULL)
  AND ("competition" IS NULL OR btrim("competition") <> '') AND ("place" IS NULL OR btrim("place") <> '')
  AND ("note" IS NULL OR btrim("note") <> '') AND "version" >= 1);

-- The database numbers the versions and keeps the earlier ones: the API writes
-- only the achievement, with updatedById.
CREATE FUNCTION paideon_activities_achievement() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE ignored text[] := ARRAY['version', 'updatedAt', 'updatedById'];
BEGIN
  IF NEW."date" > paideon_activities_today() THEN
    PERFORM paideon_activities_refuse('StudentAchievement_date', 'The date is in the future');
  END IF;
  IF (TG_OP = 'INSERT' OR NEW."awardTypeId" IS DISTINCT FROM OLD."awardTypeId")
     AND EXISTS (SELECT 1 FROM "ActivityAwardType" t WHERE t."id" = NEW."awardTypeId" AND t."removedAt" IS NOT NULL) THEN
    PERFORM paideon_activities_refuse('StudentAchievement_award_removed', 'This award type is no longer on the list');
  END IF;
  IF TG_OP = 'INSERT' THEN
    NEW."version" := 1;
  ELSIF to_jsonb(NEW) - ignored = to_jsonb(OLD) - ignored THEN
    NEW."version" := OLD."version";
  ELSE
    NEW."version" := OLD."version" + 1;
    INSERT INTO "StudentAchievementVersion" ("id", "schoolId", "achievementId", "version", "studentId", "awardTypeId",
      "competition", "level", "place", "date", "note", "eventId", "changedById", "createdById")
    VALUES (gen_random_uuid(), OLD."schoolId", OLD."id", OLD."version", OLD."studentId", OLD."awardTypeId",
      OLD."competition", OLD."level", OLD."place", OLD."date", OLD."note", OLD."eventId", NEW."updatedById", NEW."updatedById");
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "StudentAchievement_rules" BEFORE INSERT OR UPDATE ON "StudentAchievement" FOR EACH ROW EXECUTE FUNCTION paideon_activities_achievement();
CREATE TRIGGER "StudentAchievement_no_delete" BEFORE DELETE ON "StudentAchievement" FOR EACH ROW EXECUTE FUNCTION paideon_activities_no_delete();
CREATE TRIGGER "StudentAchievementVersion_kept" BEFORE UPDATE OR DELETE ON "StudentAchievementVersion" FOR EACH ROW EXECUTE FUNCTION paideon_activities_kept();


-- ===== Integrity rules: library =====
-- Loads after students.sql, staff.sql and calendar.sql: it reads their tables and
-- uses paideon_calendar_school_day.
--
-- What the database writes itself, so the API must not:
--   * LibraryLoan.copyStatusBefore, reservationId, displacedReservationId and
--     displacedHoldUntil (when the loan is inserted);
--   * LibraryLoan.dueDate and renewalCount at a renewal (insert the renewal only);
--   * LibraryRenewal.previousDueDate;
--   * LibraryFinePeriod rows (when fines are turned on or off);
--   * cancelling a person's reservations, and passing their held copies on, when
--     their student or staff record becomes Left (LIB-82).
--
-- Order the API must follow inside one transaction, because the triggers below
-- read the present state of a row:
--   * issue: insert the loan FIRST, while the copy and its reservation are as
--     they were; then the extra loan; then the reservation (COLLECTED, or back to
--     WAITING if another person's) and the copy (ON_LOAN);
--   * condition record (lost, damaged, repaired, found, withdrawn, restored):
--     insert the event FIRST, while the copy has its old status; then close the
--     loan, free the held reservation, and set the copy's status. If a hold was
--     freed, call paideon_library_release() on another available copy;
--   * return: (damage event,) close the loan, then paideon_library_release() or
--     status DAMAGED, then the fine;
--   * undo: mark the loan UNDONE, then restore the reservation and the copy, and
--     call paideon_library_release(): someone may have reserved since;
--   * a held copy marked not for borrowing: put its reservation back to WAITING,
--     set the copy AVAILABLE, then release another available copy.
-- Also call paideon_library_release() for every new copy (added or imported) and
-- when a copy is made for borrowing. A transaction that would leave a free copy
-- beside a waiting person is refused (LibraryCopy_reservation_waiting).
--
-- Two requests on the same borrower, title, copy, loan or fine wait for each
-- other on a row lock, so a limit is checked and the row saved as one step.
-- A deadlock is possible only in rare crossed cases; PostgreSQL aborts one
-- request, which the API may send again.

-- ───── Helpers ─────
CREATE FUNCTION paideon_library_date(p_time timestamptz) RETURNS date LANGUAGE sql IMMUTABLE AS
  $$ SELECT (p_time AT TIME ZONE 'Asia/Colombo')::date $$;
CREATE FUNCTION paideon_library_today() RETURNS date LANGUAGE sql STABLE AS
  $$ SELECT paideon_library_date(now()) $$;
CREATE FUNCTION paideon_library_refuse(p_constraint text, p_message text) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION '%', p_message USING ERRCODE = 'check_violation', CONSTRAINT = p_constraint;
END $$;
CREATE FUNCTION paideon_library_school_exists(p_school uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "School" WHERE "id" = p_school) $$;
CREATE FUNCTION paideon_library_filled(p_values text[]) RETURNS boolean LANGUAGE sql IMMUTABLE AS
  $$ SELECT p_values IS NOT NULL AND cardinality(p_values) > 0
       AND NOT EXISTS (SELECT 1 FROM unnest(p_values) v WHERE v IS NULL OR btrim(v) = '') $$;

-- The school's settings, or the defaults when it has saved none.
CREATE FUNCTION paideon_library_settings(p_school uuid) RETURNS "LibrarySettings" LANGUAGE plpgsql STABLE AS $$
DECLARE s "LibrarySettings"%ROWTYPE;
BEGIN
  SELECT * INTO s FROM "LibrarySettings" WHERE "schoolId" = p_school;
  IF NOT FOUND THEN
    s."schoolId" := p_school;
    s."studentLoanLimit" := 2;
    s."staffLoanLimit" := 10;
    s."loanLengthDays" := 14;
    s."renewalLimit" := 1;
    s."holdSchoolDays" := 3;
    s."reservationLimit" := 2;
    s."overdueStopsBorrowing" := false;
    s."finesEnabled" := false;
  END IF;
  RETURN s;
END $$;

-- LIB-41: calendar days, then on to a day the school is open.
CREATE FUNCTION paideon_library_due_date(p_school uuid, p_from date) RETURNS date LANGUAGE plpgsql STABLE AS $$
DECLARE d date := p_from + (paideon_library_settings(p_school))."loanLengthDays"; i integer := 0;
BEGIN
  WHILE NOT paideon_calendar_school_day(p_school, NULL, d) AND i < 366 LOOP
    d := d + 1; i := i + 1;
  END LOOP;
  RETURN d;
END $$;

-- LIB-49: the last day to collect is the Nth school day after the hold starts.
CREATE FUNCTION paideon_library_hold_until(p_school uuid, p_from date) RETURNS date LANGUAGE plpgsql STABLE AS $$
DECLARE d date := p_from; n integer := 0; wanted integer := (paideon_library_settings(p_school))."holdSchoolDays";
BEGIN
  WHILE n < wanted AND d < p_from + 730 LOOP
    d := d + 1;
    IF paideon_calendar_school_day(p_school, NULL, d) THEN n := n + 1; END IF;
  END LOOP;
  RETURN d;
END $$;

-- 'NONE' (no student or staff record), 'LEFT' or 'PRESENT' (LIB-80, LIB-81).
CREATE FUNCTION paideon_library_borrower(p_person uuid) RETURNS text LANGUAGE sql STABLE AS $$
  SELECT COALESCE((SELECT CASE WHEN r."state" = 'LEFT' THEN 'LEFT' ELSE 'PRESENT' END FROM (
    SELECT "state"::text AS "state" FROM "Student" WHERE "personId" = p_person
    UNION ALL SELECT "state"::text FROM "StaffMember" WHERE "personId" = p_person) r LIMIT 1), 'NONE')
$$;
CREATE FUNCTION paideon_library_blocked(p_person uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "LibraryBlock" WHERE "borrowerId" = p_person AND "removedAt" IS NULL) $$;

-- LIB-12, LIB-51.
CREATE FUNCTION paideon_library_normal_limit(p_person uuid) RETURNS integer LANGUAGE sql STABLE AS $$
  SELECT CASE WHEN p."personType" = 'STUDENT' THEN s."studentLoanLimit" ELSE s."staffLoanLimit" END
  FROM "Person" p CROSS JOIN LATERAL paideon_library_settings(p."schoolId") s WHERE p."id" = p_person
$$;
CREATE FUNCTION paideon_library_loan_limit(p_person uuid) RETURNS integer LANGUAGE sql STABLE AS $$
  SELECT GREATEST(paideon_library_normal_limit(p_person), (
    SELECT max(t."limit") FROM "LibraryTemporaryLimit" t
    WHERE t."borrowerId" = p_person AND t."endedEarlyAt" IS NULL AND t."endDate" >= paideon_library_today()))
$$;

-- LIB-67, LIB-68, LIB-69, LIB-78: the school days to charge for a loan that ends
-- on p_end. 0 means no fine.
CREATE FUNCTION paideon_library_fine_days(p_loan uuid, p_end date) RETURNS integer LANGUAGE plpgsql STABLE AS $$
DECLARE l "LibraryLoan"%ROWTYPE; late integer; charged integer;
BEGIN
  SELECT * INTO l FROM "LibraryLoan" WHERE "id" = p_loan;
  IF NOT FOUND OR p_end <= l."dueDate" THEN RETURN 0; END IF;
  SELECT count(*), count(*) FILTER (WHERE EXISTS (
           SELECT 1 FROM "LibraryFinePeriod" f WHERE f."schoolId" = l."schoolId"
             AND f."fromDate" <= d.day AND (f."toDate" IS NULL OR f."toDate" >= d.day)))
    INTO late, charged
    FROM (SELECT g::date AS day FROM generate_series((l."dueDate" + 1)::timestamp, p_end::timestamp, '1 day') g) d
    WHERE paideon_calendar_school_day(l."schoolId", NULL, d.day);
  IF late <= COALESCE((paideon_library_settings(l."schoolId"))."fineGraceDays", 0) THEN RETURN 0; END IF;
  RETURN charged;
END $$;

-- The one way a free copy is passed on (LIB-48): to the first person waiting for
-- the title, or back to Available. Returns the reservation now holding it. Call
-- it after a return, a cancelled or expired hold, a repair, find or restore, and
-- for a new copy or one made for borrowing, and after an undo. It does nothing to
-- a copy that is on loan, lost, damaged or withdrawn.
CREATE FUNCTION paideon_library_release(p_copy uuid, p_by uuid DEFAULT NULL) RETURNS uuid LANGUAGE plpgsql AS $$
DECLARE c "LibraryCopy"%ROWTYPE; r uuid;
BEGIN
  SELECT * INTO c FROM "LibraryCopy" WHERE "id" = p_copy;
  IF NOT FOUND THEN RETURN NULL; END IF;
  PERFORM 1 FROM "LibraryTitle" WHERE "id" = c."titleId" FOR NO KEY UPDATE;
  SELECT * INTO c FROM "LibraryCopy" WHERE "id" = p_copy FOR NO KEY UPDATE;
  IF EXISTS (SELECT 1 FROM "LibraryLoan" l WHERE l."copyId" = c."id" AND l."status" = 'OPEN') THEN RETURN NULL; END IF;
  IF c."status" IN ('LOST', 'DAMAGED', 'WITHDRAWN') AND COALESCE((SELECT e."type"::text FROM "LibraryCopyEvent" e
       WHERE e."copyId" = c."id" ORDER BY e."createdAt" DESC, e."id" DESC LIMIT 1), '') NOT IN ('REPAIRED', 'FOUND', 'RESTORED') THEN
    RETURN NULL;
  END IF;
  SELECT "id" INTO r FROM "LibraryReservation" WHERE "heldCopyId" = c."id" AND "status" = 'READY';
  IF r IS NULL AND c."forBorrowing" THEN
    SELECT "id" INTO r FROM "LibraryReservation" WHERE "titleId" = c."titleId" AND "status" = 'WAITING'
      ORDER BY "placedAt", "id" LIMIT 1 FOR NO KEY UPDATE;
    IF r IS NOT NULL THEN
      UPDATE "LibraryReservation" SET "status" = 'READY', "heldCopyId" = c."id",
        "holdUntil" = paideon_library_hold_until(c."schoolId", paideon_library_today()), "updatedAt" = now(), "updatedById" = p_by
        WHERE "id" = r;
    END IF;
  END IF;
  UPDATE "LibraryCopy" SET "status" = (CASE WHEN r IS NULL THEN 'AVAILABLE' ELSE 'ON_HOLD' END)::"LibraryCopyStatus",
    "updatedAt" = now(), "updatedById" = p_by
    WHERE "id" = c."id" AND "status"::text <> CASE WHEN r IS NULL THEN 'AVAILABLE' ELSE 'ON_HOLD' END;
  RETURN r;
END $$;

-- LIB-29: library records are never permanently deleted; they leave only with the school.
CREATE FUNCTION paideon_library_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT paideon_library_school_exists(OLD."schoolId") THEN RETURN OLD; END IF;
  PERFORM paideon_library_refuse(TG_TABLE_NAME || '_kept', 'Library records are never permanently deleted');
  RETURN OLD;
END $$;
DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['LibrarySettings', 'LibraryCategory', 'LibraryShelf', 'LibraryTitle', 'LibraryBarcodeCounter',
    'LibraryBarcode', 'LibraryCopy', 'LibraryLoan', 'LibraryRenewal', 'LibraryExtraLoan', 'LibraryTemporaryLimit',
    'LibraryReservation', 'LibraryCopyEvent', 'LibraryBlock', 'LibraryFine', 'LibraryFinePeriod', 'LibraryFinePayment',
    'LibraryStocktake', 'LibraryStocktakeShelf', 'LibraryStocktakeScan'] LOOP
    EXECUTE format('CREATE TRIGGER %I BEFORE DELETE ON %I FOR EACH ROW EXECUTE FUNCTION paideon_library_kept()', t || '_kept', t);
  END LOOP;
END $$;

-- ───── Settings and fines-on periods (LIB-12 to LIB-14, LIB-49, LIB-59, LIB-70, LIB-74, LIB-78) ─────
ALTER TABLE "LibrarySettings" ADD CONSTRAINT "LibrarySettings_numbers" CHECK (
  "studentLoanLimit" >= 0 AND "staffLoanLimit" >= 0 AND "loanLengthDays" >= 1 AND "renewalLimit" >= 0
  AND "holdSchoolDays" >= 1 AND "reservationLimit" >= 0);
ALTER TABLE "LibrarySettings" ADD CONSTRAINT "LibrarySettings_fine_values" CHECK (
  ("fineDailyAmount" IS NULL OR "fineDailyAmount" > 0) AND ("fineGraceDays" IS NULL OR "fineGraceDays" >= 0)
  AND ("fineMaximumPerLoan" IS NULL OR "fineMaximumPerLoan" > 0));
ALTER TABLE "LibrarySettings" ADD CONSTRAINT "LibrarySettings_fines_need_amounts" CHECK (
  NOT "finesEnabled" OR ("fineDailyAmount" IS NOT NULL AND "fineGraceDays" IS NOT NULL AND "fineMaximumPerLoan" IS NOT NULL));

CREATE UNIQUE INDEX "LibraryFinePeriod_one_open" ON "LibraryFinePeriod"("schoolId") WHERE "toDate" IS NULL;
ALTER TABLE "LibraryFinePeriod" ADD CONSTRAINT "LibraryFinePeriod_dates" CHECK ("toDate" IS NULL OR "toDate" >= "fromDate" - 1);
ALTER TABLE "LibraryFinePeriod" ADD CONSTRAINT "LibraryFinePeriod_no_overlap" EXCLUDE USING gist
  ("schoolId" WITH =, daterange("fromDate", "toDate" + 1) WITH &&);

-- The day fines are turned off is not counted.
CREATE FUNCTION paideon_library_fine_period() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."finesEnabled" AND (TG_OP = 'INSERT' OR NOT OLD."finesEnabled") THEN
    INSERT INTO "LibraryFinePeriod" ("id", "schoolId", "fromDate", "createdById", "updatedById")
    VALUES (gen_random_uuid(), NEW."schoolId", paideon_library_today(), COALESCE(NEW."updatedById", NEW."createdById"),
            COALESCE(NEW."updatedById", NEW."createdById"));
  ELSIF TG_OP = 'UPDATE' AND OLD."finesEnabled" AND NOT NEW."finesEnabled" THEN
    UPDATE "LibraryFinePeriod" SET "toDate" = GREATEST(paideon_library_today() - 1, "fromDate" - 1),
      "updatedAt" = now(), "updatedById" = NEW."updatedById" WHERE "schoolId" = NEW."schoolId" AND "toDate" IS NULL;
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "LibrarySettings_fine_period" AFTER INSERT OR UPDATE ON "LibrarySettings" FOR EACH ROW EXECUTE FUNCTION paideon_library_fine_period();

-- ───── Categories, shelves, titles (LIB-03, LIB-30) ─────
ALTER TABLE "LibraryCategory" ADD CONSTRAINT "LibraryCategory_name_filled" CHECK (btrim("name") <> '');
ALTER TABLE "LibraryShelf" ADD CONSTRAINT "LibraryShelf_name_filled" CHECK (btrim("name") <> '');
CREATE UNIQUE INDEX "LibraryCategory_name" ON "LibraryCategory"("schoolId", lower(btrim("name")));
CREATE UNIQUE INDEX "LibraryShelf_name" ON "LibraryShelf"("schoolId", lower(btrim("name")));

ALTER TABLE "LibraryTitle" ADD CONSTRAINT "LibraryTitle_details" CHECK (btrim("title") <> '' AND paideon_library_filled("authors"));
ALTER TABLE "LibraryTitle" ADD CONSTRAINT "LibraryTitle_year" CHECK ("publicationYear" IS NULL OR "publicationYear" BETWEEN 1 AND 2200);
ALTER TABLE "LibraryTitle" ADD CONSTRAINT "LibraryTitle_review" CHECK (("reviewedAt" IS NULL) = ("reviewedById" IS NULL));

CREATE FUNCTION paideon_library_title() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF (TG_OP = 'INSERT' OR NEW."categoryId" <> OLD."categoryId")
     AND EXISTS (SELECT 1 FROM "LibraryCategory" WHERE "id" = NEW."categoryId" AND "archived") THEN
    PERFORM paideon_library_refuse('LibraryTitle_category_archived', 'An archived category cannot be newly chosen');
  END IF;
  IF NEW."coverId" IS NOT NULL AND (TG_OP = 'INSERT' OR NEW."coverId" IS DISTINCT FROM OLD."coverId")
     AND NOT EXISTS (SELECT 1 FROM "StoredFile" WHERE "id" = NEW."coverId" AND "schoolId" = NEW."schoolId"
                     AND "contentType" IN ('image/jpeg', 'image/png')) THEN
    PERFORM paideon_library_refuse('LibraryTitle_cover', 'A cover is a JPG or PNG image');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryTitle_rules" BEFORE INSERT OR UPDATE ON "LibraryTitle" FOR EACH ROW EXECUTE FUNCTION paideon_library_title();

-- ───── Barcodes (LIB-23) ─────
ALTER TABLE "LibraryBarcodeCounter" ADD CONSTRAINT "LibraryBarcodeCounter_range" CHECK ("lastNumber" BETWEEN 0 AND 9999999);
CREATE FUNCTION paideon_library_counter() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."lastNumber" < OLD."lastNumber" OR NEW."schoolId" <> OLD."schoolId" THEN
    PERFORM paideon_library_refuse('LibraryBarcodeCounter_forward', 'Barcode numbers are never reused');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryBarcodeCounter_forward" BEFORE UPDATE ON "LibraryBarcodeCounter" FOR EACH ROW EXECUTE FUNCTION paideon_library_counter();

-- Creates the next number of the school.
CREATE FUNCTION paideon_library_new_barcode(p_school uuid, p_by uuid) RETURNS "LibraryBarcode" LANGUAGE plpgsql AS $$
DECLARE n integer; b "LibraryBarcode"%ROWTYPE;
BEGIN
  INSERT INTO "LibraryBarcodeCounter" ("id", "schoolId", "lastNumber", "createdById", "updatedById")
  VALUES (gen_random_uuid(), p_school, 1, p_by, p_by)
  ON CONFLICT ("schoolId") DO UPDATE SET "lastNumber" = "LibraryBarcodeCounter"."lastNumber" + 1, "updatedAt" = now(), "updatedById" = p_by
  RETURNING "lastNumber" INTO n;
  INSERT INTO "LibraryBarcode" ("id", "schoolId", "number", "issuedById", "createdById", "updatedById")
  SELECT gen_random_uuid(), p_school, s."code" || '-BK-' || lpad(n::text, 7, '0'), p_by, p_by, p_by FROM "School" s WHERE s."id" = p_school
  RETURNING * INTO b;
  RETURN b;
END $$;

CREATE FUNCTION paideon_library_barcode() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE n integer; prefix text;
BEGIN
  SELECT "code" || '-BK-' INTO prefix FROM "School" WHERE "id" = NEW."schoolId";
  n := substring(NEW."number" FROM '[0-9]{7}$')::integer;
  IF n IS NULL OR n < 1 OR NEW."number" IS DISTINCT FROM prefix || lpad(n::text, 7, '0')
     OR NOT EXISTS (SELECT 1 FROM "LibraryBarcodeCounter" c WHERE c."schoolId" = NEW."schoolId" AND c."lastNumber" >= n) THEN
    PERFORM paideon_library_refuse('LibraryBarcode_issued', 'That barcode number was not issued to this school');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryBarcode_issued" BEFORE INSERT ON "LibraryBarcode" FOR EACH ROW EXECUTE FUNCTION paideon_library_barcode();
CREATE TRIGGER "LibraryBarcode_fixed" BEFORE UPDATE ON "LibraryBarcode" FOR EACH ROW EXECUTE FUNCTION paideon_no_change();

-- ───── Copies (LIB-02, LIB-26, LIB-28, LIB-31, and the status table) ─────
CREATE FUNCTION paideon_library_copy() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE latest text;
BEGIN
  -- Copy changes and reservations of one title happen one after another.
  PERFORM 1 FROM "LibraryTitle" WHERE "id" = NEW."titleId" FOR NO KEY UPDATE;
  IF (TG_OP = 'INSERT' OR NEW."shelfId" <> OLD."shelfId")
     AND EXISTS (SELECT 1 FROM "LibraryShelf" WHERE "id" = NEW."shelfId" AND "archived") THEN
    PERFORM paideon_library_refuse('LibraryCopy_shelf_archived', 'An archived shelf cannot be newly chosen');
  END IF;
  IF TG_OP = 'INSERT' THEN
    IF NEW."status" NOT IN ('AVAILABLE', 'ON_HOLD') THEN
      PERFORM paideon_library_refuse('LibraryCopy_status_change', 'A new copy starts as Available');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."titleId" <> OLD."titleId" OR NEW."barcodeId" <> OLD."barcodeId" OR NEW."schoolId" <> OLD."schoolId" THEN
    PERFORM paideon_library_refuse('LibraryCopy_fixed', 'A copy keeps its title and barcode');
  END IF;
  IF NEW."status" = OLD."status" THEN RETURN NEW; END IF;
  SELECT "type"::text INTO latest FROM "LibraryCopyEvent" WHERE "copyId" = NEW."id" ORDER BY "createdAt" DESC, "id" DESC LIMIT 1;
  IF NOT (
    (OLD."status" IN ('AVAILABLE', 'ON_HOLD') AND NEW."status" IN ('AVAILABLE', 'ON_HOLD', 'ON_LOAN', 'LOST', 'DAMAGED', 'WITHDRAWN'))
    OR (OLD."status" = 'ON_LOAN' AND NEW."status" IN ('AVAILABLE', 'ON_HOLD', 'DAMAGED', 'LOST'))
    -- An undone paper issue puts a withdrawn copy back.
    OR (OLD."status" = 'ON_LOAN' AND NEW."status" = 'WITHDRAWN' AND EXISTS (SELECT 1 FROM (
          SELECT "status"::text AS s, "copyStatusBefore"::text AS b FROM "LibraryLoan" WHERE "copyId" = NEW."id"
          ORDER BY "createdAt" DESC, "id" DESC LIMIT 1) l WHERE l.s = 'UNDONE' AND l.b = 'WITHDRAWN'))
    -- A paper issue of a copy recorded as damaged, lost or withdrawn (LIB-77).
    OR (OLD."status" IN ('DAMAGED', 'LOST', 'WITHDRAWN') AND NEW."status" = 'ON_LOAN')
    OR (OLD."status" = 'DAMAGED' AND NEW."status" IN ('AVAILABLE', 'ON_HOLD') AND latest = 'REPAIRED')
    OR (OLD."status" = 'LOST' AND NEW."status" IN ('AVAILABLE', 'ON_HOLD') AND latest = 'FOUND')
    OR (OLD."status" = 'WITHDRAWN' AND NEW."status" IN ('AVAILABLE', 'ON_HOLD') AND latest = 'RESTORED')
    OR (OLD."status" IN ('DAMAGED', 'LOST') AND NEW."status" = 'WITHDRAWN')
  ) THEN
    PERFORM paideon_library_refuse('LibraryCopy_status_change', format('A copy cannot go from %s to %s that way', OLD."status", NEW."status"));
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryCopy_rules" BEFORE INSERT OR UPDATE ON "LibraryCopy" FOR EACH ROW EXECUTE FUNCTION paideon_library_copy();

-- Status, open loan, hold and condition records agree when the transaction ends.
CREATE FUNCTION paideon_library_copy_check(p_copy uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE c "LibraryCopy"%ROWTYPE;
BEGIN
  SELECT * INTO c FROM "LibraryCopy" WHERE "id" = p_copy;
  IF NOT FOUND THEN RETURN; END IF;
  IF (c."status" = 'ON_LOAN') <> EXISTS (SELECT 1 FROM "LibraryLoan" WHERE "copyId" = c."id" AND "status" = 'OPEN') THEN
    PERFORM paideon_library_refuse('LibraryCopy_on_loan', 'A copy is On loan exactly while it has an open loan');
  END IF;
  IF (c."status" = 'ON_HOLD') <> EXISTS (SELECT 1 FROM "LibraryReservation" WHERE "heldCopyId" = c."id" AND "status" = 'READY') THEN
    PERFORM paideon_library_refuse('LibraryCopy_on_hold', 'A copy is On hold exactly while a reservation is ready for it');
  END IF;
  IF c."status" = 'ON_HOLD' AND NOT c."forBorrowing" THEN
    PERFORM paideon_library_refuse('LibraryCopy_hold_not_for_borrowing', 'Only a copy that is for borrowing is held');
  END IF;
  IF c."status" IN ('LOST', 'DAMAGED', 'WITHDRAWN') AND c."status"::text IS DISTINCT FROM
     (SELECT "type"::text FROM "LibraryCopyEvent" WHERE "copyId" = c."id" ORDER BY "createdAt" DESC, "id" DESC LIMIT 1) THEN
    PERFORM paideon_library_refuse('LibraryCopy_no_record', 'A lost, damaged or withdrawn copy has that record');
  END IF;
  IF c."status" = 'AVAILABLE' AND c."forBorrowing"
     AND EXISTS (SELECT 1 FROM "LibraryReservation" WHERE "titleId" = c."titleId" AND "status" = 'WAITING') THEN
    PERFORM paideon_library_refuse('LibraryCopy_reservation_waiting', 'An available copy is held for the first person waiting (LIB-48)');
  END IF;
END $$;
CREATE FUNCTION paideon_library_copy_consistent() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE other uuid;
BEGIN
  IF NOT paideon_library_school_exists(NEW."schoolId") THEN RETURN NULL; END IF;
  IF TG_TABLE_NAME = 'LibraryCopy' THEN
    PERFORM paideon_library_copy_check(NEW."id");
  ELSIF TG_TABLE_NAME = 'LibraryLoan' THEN
    PERFORM paideon_library_copy_check(NEW."copyId");
  ELSE
    IF TG_OP = 'UPDATE' AND OLD."heldCopyId" IS NOT NULL THEN PERFORM paideon_library_copy_check(OLD."heldCopyId"); END IF;
    IF NEW."heldCopyId" IS NOT NULL THEN PERFORM paideon_library_copy_check(NEW."heldCopyId"); END IF;
    FOR other IN SELECT "id" FROM "LibraryCopy" WHERE "titleId" = NEW."titleId" AND "status" = 'AVAILABLE' LOOP
      PERFORM paideon_library_copy_check(other);
    END LOOP;
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "LibraryCopy_consistent" AFTER INSERT OR UPDATE ON "LibraryCopy" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_library_copy_consistent();
CREATE CONSTRAINT TRIGGER "LibraryLoan_copy" AFTER INSERT OR UPDATE ON "LibraryLoan" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_library_copy_consistent();
CREATE CONSTRAINT TRIGGER "LibraryReservation_copy" AFTER INSERT OR UPDATE ON "LibraryReservation" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_library_copy_consistent();

-- ───── Import ─────
ALTER TABLE "LibraryImport" ADD CONSTRAINT "LibraryImport_confirmed" CHECK (
  ("status" = 'CONFIRMED') = ("confirmedAt" IS NOT NULL) AND ("confirmedAt" IS NULL) = ("confirmedById" IS NULL));
ALTER TABLE "LibraryImportRow" ADD CONSTRAINT "LibraryImportRow_position" CHECK ("position" >= 1);
CREATE FUNCTION paideon_library_import() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF OLD."status" = 'CONFIRMED' AND paideon_library_school_exists(OLD."schoolId") THEN
      PERFORM paideon_library_refuse('LibraryImport_kept', 'A confirmed import is kept');
    END IF;
    RETURN OLD;
  END IF;
  IF OLD."status" = 'CONFIRMED' THEN
    PERFORM paideon_library_refuse('LibraryImport_confirmed_once', 'An import is confirmed once');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryImport_rules" BEFORE UPDATE OR DELETE ON "LibraryImport" FOR EACH ROW EXECUTE FUNCTION paideon_library_import();

-- ───── Loans ─────
-- LIB-27, LIB-77: a copy has at most one open loan.
CREATE UNIQUE INDEX "LibraryLoan_one_open" ON "LibraryLoan"("copyId") WHERE "status" = 'OPEN';
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_due" CHECK ("dueDate" >= paideon_library_date("issuedAt"));
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_returned" CHECK (
  ("status" = 'RETURNED') = ("returnedAt" IS NOT NULL) AND ("returnedAt" IS NULL) = ("returnedById" IS NULL)
  AND ("returnedAt" IS NULL OR paideon_library_date("returnedAt") >= paideon_library_date("issuedAt")));
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_undone" CHECK (
  ("status" = 'UNDONE') = ("undoneAt" IS NOT NULL) AND ("undoneAt" IS NULL) = ("undoneById" IS NULL));
ALTER TABLE "LibraryLoan" ADD CONSTRAINT "LibraryLoan_override" CHECK (
  "overriddenRules" IS NOT NULL
  AND (cardinality("overriddenRules") = 0) = ("overrideReason" IS NULL)
  AND ("overrideReason" IS NULL OR (btrim("overrideReason") <> '' AND "enteredLater"))
  AND "overriddenRules" <@ ARRAY['LIB-12', 'LIB-27', 'LIB-31', 'LIB-46', 'LIB-53']);

CREATE FUNCTION paideon_library_loan_new() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE c "LibraryCopy"%ROWTYPE; title_id uuid; issued date := paideon_library_date(NEW."issuedAt"); borrower text;
  rules text[] := COALESCE(NEW."overriddenRules", '{}');
BEGIN
  PERFORM 1 FROM "Person" WHERE "id" = NEW."borrowerId" FOR NO KEY UPDATE;
  SELECT "titleId" INTO title_id FROM "LibraryCopy" WHERE "id" = NEW."copyId";
  PERFORM 1 FROM "LibraryTitle" WHERE "id" = title_id FOR NO KEY UPDATE;
  SELECT * INTO c FROM "LibraryCopy" WHERE "id" = NEW."copyId" FOR NO KEY UPDATE;

  IF NEW."status" <> 'OPEN' OR NEW."renewalCount" <> 0 THEN
    PERFORM paideon_library_refuse('LibraryLoan_new', 'A loan starts open and not renewed');
  END IF;
  IF issued > paideon_library_today() THEN
    PERFORM paideon_library_refuse('LibraryLoan_date', 'A date cannot be in the future');
  END IF;
  IF issued < paideon_library_today() AND NOT NEW."enteredLater" THEN
    PERFORM paideon_library_refuse('LibraryLoan_date', 'A loan with an earlier date is marked as entered later');
  END IF;
  borrower := paideon_library_borrower(NEW."borrowerId");
  IF borrower = 'NONE' THEN
    PERFORM paideon_library_refuse('LibraryLoan_no_record', 'A borrower has a full or short borrower record');
  END IF;
  IF borrower = 'LEFT' THEN
    PERFORM paideon_library_refuse('LibraryLoan_borrower_left', 'The borrower has left the school');
  END IF;
  IF c."status" = 'ON_LOAN' THEN
    PERFORM paideon_library_refuse('LibraryLoan_one_open', 'The copy already has an open loan');
  END IF;

  -- What an undo restores.
  NEW."copyStatusBefore" := c."status";
  SELECT "id" INTO NEW."reservationId" FROM "LibraryReservation"
    WHERE "titleId" = c."titleId" AND "borrowerId" = NEW."borrowerId" AND "status" IN ('WAITING', 'READY');
  NEW."displacedReservationId" := NULL;
  NEW."displacedHoldUntil" := NULL;
  SELECT "id", "holdUntil" INTO NEW."displacedReservationId", NEW."displacedHoldUntil" FROM "LibraryReservation"
    WHERE "heldCopyId" = c."id" AND "status" = 'READY' AND "borrowerId" <> NEW."borrowerId";

  IF paideon_library_blocked(NEW."borrowerId") AND NOT 'LIB-46' = ANY (rules) THEN
    PERFORM paideon_library_refuse('LibraryLoan_blocked', 'The borrower is blocked');
  END IF;
  IF (paideon_library_settings(NEW."schoolId"))."overdueStopsBorrowing" AND NOT 'LIB-53' = ANY (rules)
     AND EXISTS (SELECT 1 FROM "LibraryLoan" WHERE "borrowerId" = NEW."borrowerId" AND "status" = 'OPEN' AND "dueDate" < issued) THEN
    PERFORM paideon_library_refuse('LibraryLoan_overdue', 'Overdue books stop borrowing at this school');
  END IF;
  IF (c."status" IN ('LOST', 'DAMAGED', 'WITHDRAWN') OR NEW."displacedReservationId" IS NOT NULL) AND NOT 'LIB-27' = ANY (rules) THEN
    PERFORM paideon_library_refuse('LibraryLoan_copy_not_available', 'The copy is not available for this borrower');
  END IF;
  IF NOT c."forBorrowing" AND NOT 'LIB-31' = ANY (rules) THEN
    PERFORM paideon_library_refuse('LibraryLoan_not_for_borrowing', 'The copy is not for borrowing');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryLoan_new" BEFORE INSERT ON "LibraryLoan" FOR EACH ROW EXECUTE FUNCTION paideon_library_loan_new();

-- LIB-12, LIB-15, LIB-50: checked at the end, after the extra loan is recorded.
CREATE FUNCTION paideon_library_loan_limit_check() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF EXISTS (SELECT 1 FROM "LibraryLoan" WHERE "id" = NEW."id" AND "status" = 'OPEN' AND NOT 'LIB-12' = ANY ("overriddenRules"))
     AND NOT EXISTS (SELECT 1 FROM "LibraryExtraLoan" WHERE "loanId" = NEW."id")
     AND (SELECT count(*) FROM "LibraryLoan" WHERE "borrowerId" = NEW."borrowerId" AND "status" = 'OPEN')
         > paideon_library_loan_limit(NEW."borrowerId") THEN
    PERFORM paideon_library_refuse('LibraryLoan_limit', 'This borrower has reached the loan limit');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "LibraryLoan_limit" AFTER INSERT ON "LibraryLoan" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_library_loan_limit_check();

-- A loan ends once: returned, lost or undone (LIB-40, LIB-54).
CREATE FUNCTION paideon_library_loan_change() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE same text[] := ARRAY['updatedAt', 'updatedById'];
BEGIN
  IF (to_jsonb(NEW) - same) = (to_jsonb(OLD) - same) THEN RETURN NEW; END IF;
  IF OLD."status" <> 'OPEN' THEN
    PERFORM paideon_library_refuse('LibraryLoan_closed', 'A closed loan does not change');
  END IF;
  IF (to_jsonb(NEW) - (same || ARRAY['status', 'dueDate', 'renewalCount', 'returnedAt', 'returnedById', 'undoneAt', 'undoneById', 'enteredLater']))
     <> (to_jsonb(OLD) - (same || ARRAY['status', 'dueDate', 'renewalCount', 'returnedAt', 'returnedById', 'undoneAt', 'undoneById', 'enteredLater']))
     OR (OLD."enteredLater" AND NOT NEW."enteredLater") THEN
    PERFORM paideon_library_refuse('LibraryLoan_fixed', 'The record of an issue does not change');
  END IF;
  -- Only a renewal, through its own trigger, moves the due date.
  IF (NEW."dueDate" <> OLD."dueDate" OR NEW."renewalCount" <> OLD."renewalCount") AND pg_trigger_depth() < 2 THEN
    PERFORM paideon_library_refuse('LibraryLoan_fixed', 'The due date changes only by a renewal');
  END IF;
  IF NEW."status" = 'RETURNED' THEN
    IF paideon_library_date(NEW."returnedAt") > paideon_library_today()
       OR (paideon_library_date(NEW."returnedAt") < paideon_library_today() AND NOT NEW."enteredLater") THEN
      PERFORM paideon_library_refuse('LibraryLoan_date', 'A return date is not in the future, and an earlier one is marked as entered later');
    END IF;
  END IF;
  IF NEW."status" = 'UNDONE' AND (paideon_library_date(OLD."createdAt") <> paideon_library_today() OR OLD."renewalCount" <> 0) THEN
    PERFORM paideon_library_refuse('LibraryLoan_undo', 'Only an unchanged issue entered today can be undone');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryLoan_change" BEFORE UPDATE ON "LibraryLoan" FOR EACH ROW EXECUTE FUNCTION paideon_library_loan_change();

-- A loan closes as lost only with the lost record.
CREATE FUNCTION paideon_library_loan_lost() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."status" = 'LOST' AND paideon_library_school_exists(NEW."schoolId")
     AND NOT EXISTS (SELECT 1 FROM "LibraryCopyEvent" WHERE "loanId" = NEW."id" AND "type" = 'LOST') THEN
    PERFORM paideon_library_refuse('LibraryLoan_lost_record', 'A loan closes as lost when its copy is marked lost');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "LibraryLoan_lost_record" AFTER UPDATE ON "LibraryLoan" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_library_loan_lost();

-- ───── Renewals (LIB-14, LIB-16, LIB-44, LIB-45, LIB-46, LIB-81) ─────
ALTER TABLE "LibraryRenewal" ADD CONSTRAINT "LibraryRenewal_due" CHECK ("newDueDate" >= paideon_library_date("renewedAt"));
ALTER TABLE "LibraryRenewal" ADD CONSTRAINT "LibraryRenewal_override" CHECK (
  "overriddenRules" IS NOT NULL
  AND (cardinality("overriddenRules") = 0) = ("overrideReason" IS NULL)
  AND ("overrideReason" IS NULL OR (btrim("overrideReason") <> '' AND "enteredLater"))
  AND "overriddenRules" <@ ARRAY['LIB-14', 'LIB-16', 'LIB-45', 'LIB-46']);

CREATE FUNCTION paideon_library_renewal() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE l "LibraryLoan"%ROWTYPE; title_id uuid; renewed date := paideon_library_date(NEW."renewedAt");
  rules text[] := COALESCE(NEW."overriddenRules", '{}');
BEGIN
  SELECT c."titleId" INTO title_id FROM "LibraryLoan" x JOIN "LibraryCopy" c ON c."id" = x."copyId" WHERE x."id" = NEW."loanId";
  PERFORM 1 FROM "LibraryTitle" WHERE "id" = title_id FOR NO KEY UPDATE;
  SELECT * INTO l FROM "LibraryLoan" WHERE "id" = NEW."loanId" FOR NO KEY UPDATE;
  IF l."status" IS DISTINCT FROM 'OPEN' THEN
    PERFORM paideon_library_refuse('LibraryRenewal_no_open_loan', 'The loan is not open');
  END IF;
  IF renewed > paideon_library_today() OR renewed < paideon_library_date(l."issuedAt")
     OR (renewed < paideon_library_today() AND NOT NEW."enteredLater") THEN
    PERFORM paideon_library_refuse('LibraryRenewal_date', 'A renewal date is between the issue and today, and an earlier one is marked as entered later');
  END IF;
  IF paideon_library_borrower(l."borrowerId") = 'LEFT' THEN
    PERFORM paideon_library_refuse('LibraryRenewal_borrower_left', 'The borrower has left the school');
  END IF;
  IF paideon_library_blocked(l."borrowerId") AND NOT 'LIB-46' = ANY (rules) THEN
    PERFORM paideon_library_refuse('LibraryRenewal_blocked', 'The borrower is blocked');
  END IF;
  IF l."renewalCount" >= (paideon_library_settings(l."schoolId"))."renewalLimit" AND NOT 'LIB-14' = ANY (rules) THEN
    PERFORM paideon_library_refuse('LibraryRenewal_limit', 'No renewals are left');
  END IF;
  IF EXISTS (SELECT 1 FROM "LibraryReservation" WHERE "titleId" = title_id AND "status" = 'WAITING') AND NOT 'LIB-16' = ANY (rules) THEN
    PERFORM paideon_library_refuse('LibraryRenewal_title_reserved', 'A reservation is waiting for the title');
  END IF;
  IF renewed > l."dueDate" AND NOT 'LIB-45' = ANY (rules) THEN
    PERFORM paideon_library_refuse('LibraryRenewal_overdue', 'An overdue loan cannot be renewed');
  END IF;
  NEW."previousDueDate" := l."dueDate";
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryRenewal_rules" BEFORE INSERT ON "LibraryRenewal" FOR EACH ROW EXECUTE FUNCTION paideon_library_renewal();
CREATE FUNCTION paideon_library_renewal_apply() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  UPDATE "LibraryLoan" SET "dueDate" = NEW."newDueDate", "renewalCount" = "renewalCount" + 1,
    "enteredLater" = "enteredLater" OR NEW."enteredLater", "updatedAt" = now(), "updatedById" = NEW."renewedById"
    WHERE "id" = NEW."loanId";
  RETURN NULL;
END $$;
CREATE TRIGGER "LibraryRenewal_apply" AFTER INSERT ON "LibraryRenewal" FOR EACH ROW EXECUTE FUNCTION paideon_library_renewal_apply();
CREATE TRIGGER "LibraryRenewal_fixed" BEFORE UPDATE ON "LibraryRenewal" FOR EACH ROW EXECUTE FUNCTION paideon_no_change();

ALTER TABLE "LibraryExtraLoan" ADD CONSTRAINT "LibraryExtraLoan_reason" CHECK (btrim("reason") <> '');
CREATE TRIGGER "LibraryExtraLoan_fixed" BEFORE UPDATE ON "LibraryExtraLoan" FOR EACH ROW EXECUTE FUNCTION paideon_no_change();

-- ───── Temporary limits (LIB-51) ─────
ALTER TABLE "LibraryTemporaryLimit" ADD CONSTRAINT "LibraryTemporaryLimit_values" CHECK (
  "limit" > 0 AND btrim("reason") <> '' AND "endDate" >= paideon_library_date("createdAt")
  AND ("endedEarlyAt" IS NULL) = ("endedEarlyById" IS NULL));
-- At most one in force for a person.
ALTER TABLE "LibraryTemporaryLimit" ADD CONSTRAINT "LibraryTemporaryLimit_one_in_force" EXCLUDE USING gist
  ("schoolId" WITH =, "borrowerId" WITH =, daterange(paideon_library_date("createdAt"), "endDate", '[]') WITH &&)
  WHERE ("endedEarlyAt" IS NULL);

CREATE FUNCTION paideon_library_temporary_limit() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE same text[] := ARRAY['updatedAt', 'updatedById', 'endedEarlyAt', 'endedEarlyById'];
BEGIN
  IF TG_OP = 'INSERT' THEN
    PERFORM 1 FROM "Person" WHERE "id" = NEW."borrowerId" FOR NO KEY UPDATE;
    IF paideon_library_borrower(NEW."borrowerId") = 'NONE' THEN
      PERFORM paideon_library_refuse('LibraryTemporaryLimit_no_record', 'A borrower has a full or short borrower record');
    END IF;
    IF NEW."endedEarlyAt" IS NOT NULL THEN
      PERFORM paideon_library_refuse('LibraryTemporaryLimit_fixed', 'A new limit has not been ended');
    END IF;
    IF NEW."limit" <= paideon_library_normal_limit(NEW."borrowerId") THEN
      PERFORM paideon_library_refuse('LibraryTemporaryLimit_higher', 'A temporary limit is higher than the normal limit');
    END IF;
    RETURN NEW;
  END IF;
  IF (to_jsonb(NEW) - same) <> (to_jsonb(OLD) - same)
     OR (OLD."endedEarlyAt" IS NOT NULL AND NEW."endedEarlyAt" IS DISTINCT FROM OLD."endedEarlyAt")
     OR (OLD."endedEarlyAt" IS NULL AND NEW."endedEarlyAt" IS NOT NULL AND OLD."endDate" < paideon_library_today()) THEN
    PERFORM paideon_library_refuse('LibraryTemporaryLimit_fixed', 'A limit in force can only be ended, once');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryTemporaryLimit_rules" BEFORE INSERT OR UPDATE ON "LibraryTemporaryLimit" FOR EACH ROW EXECUTE FUNCTION paideon_library_temporary_limit();

-- ───── Reservations (LIB-47 to LIB-49, LIB-72 to LIB-75, LIB-81) ─────
CREATE UNIQUE INDEX "LibraryReservation_one_active" ON "LibraryReservation"("borrowerId", "titleId") WHERE "status" IN ('WAITING', 'READY');
CREATE UNIQUE INDEX "LibraryReservation_copy_held_once" ON "LibraryReservation"("heldCopyId") WHERE "status" = 'READY';
ALTER TABLE "LibraryReservation" ADD CONSTRAINT "LibraryReservation_hold" CHECK (
  ("status" <> 'READY' OR ("heldCopyId" IS NOT NULL AND "holdUntil" IS NOT NULL))
  AND ("status" <> 'WAITING' OR ("heldCopyId" IS NULL AND "holdUntil" IS NULL)));

CREATE FUNCTION paideon_library_reservation() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE borrower text;
BEGIN
  IF TG_OP = 'INSERT' THEN
    PERFORM 1 FROM "Person" WHERE "id" = NEW."borrowerId" FOR NO KEY UPDATE;
  END IF;
  PERFORM 1 FROM "LibraryTitle" WHERE "id" = NEW."titleId" FOR NO KEY UPDATE;
  IF NEW."heldCopyId" IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "LibraryCopy" WHERE "id" = NEW."heldCopyId" AND "titleId" = NEW."titleId") THEN
    PERFORM paideon_library_refuse('LibraryReservation_copy_of_title', 'A held copy is a copy of the reserved title');
  END IF;
  IF TG_OP = 'INSERT' THEN
    IF NEW."status" <> 'WAITING' THEN
      PERFORM paideon_library_refuse('LibraryReservation_new', 'A new reservation joins the queue');
    END IF;
    borrower := paideon_library_borrower(NEW."borrowerId");
    IF borrower = 'NONE' THEN
      PERFORM paideon_library_refuse('LibraryReservation_no_record', 'A borrower has a full or short borrower record');
    END IF;
    IF borrower = 'LEFT' THEN
      PERFORM paideon_library_refuse('LibraryReservation_borrower_left', 'The borrower has left the school');
    END IF;
    IF paideon_library_blocked(NEW."borrowerId") THEN
      PERFORM paideon_library_refuse('LibraryReservation_blocked', 'The borrower is blocked');
    END IF;
    IF EXISTS (SELECT 1 FROM "LibraryLoan" l JOIN "LibraryCopy" c ON c."id" = l."copyId"
               WHERE l."borrowerId" = NEW."borrowerId" AND l."status" = 'OPEN' AND c."titleId" = NEW."titleId") THEN
      PERFORM paideon_library_refuse('LibraryReservation_on_loan', 'The person has the title on loan');
    END IF;
    IF EXISTS (SELECT 1 FROM "LibraryReservation" WHERE "borrowerId" = NEW."borrowerId" AND "titleId" = NEW."titleId" AND "status" IN ('WAITING', 'READY')) THEN
      PERFORM paideon_library_refuse('LibraryReservation_one_active', 'The person already has an active reservation for the title');
    END IF;
    IF (SELECT count(*) FROM "LibraryReservation" WHERE "borrowerId" = NEW."borrowerId" AND "status" IN ('WAITING', 'READY'))
       >= (paideon_library_settings(NEW."schoolId"))."reservationLimit" THEN
      PERFORM paideon_library_refuse('LibraryReservation_limit', 'The person is at the reservation limit');
    END IF;
    IF EXISTS (SELECT 1 FROM "LibraryCopy" WHERE "titleId" = NEW."titleId" AND "forBorrowing" AND "status" = 'AVAILABLE') THEN
      PERFORM paideon_library_refuse('LibraryReservation_title_available', 'A copy of the title is available');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM "LibraryCopy" WHERE "titleId" = NEW."titleId" AND "forBorrowing" AND "status" NOT IN ('LOST', 'WITHDRAWN')) THEN
      PERFORM paideon_library_refuse('LibraryReservation_not_reservable', 'The title has no copy for borrowing');
    END IF;
    RETURN NEW;
  END IF;
  IF NEW."titleId" <> OLD."titleId" OR NEW."borrowerId" <> OLD."borrowerId" OR NEW."placedAt" <> OLD."placedAt"
     OR NEW."placedById" <> OLD."placedById" THEN
    PERFORM paideon_library_refuse('LibraryReservation_fixed', 'A reservation keeps its title, borrower and place in the queue');
  END IF;
  IF NEW."status" <> OLD."status" AND NOT (
       (OLD."status" = 'WAITING' AND NEW."status" IN ('READY', 'COLLECTED', 'CANCELLED'))
       OR (OLD."status" = 'READY' AND NEW."status" IN ('WAITING', 'COLLECTED', 'CANCELLED', 'EXPIRED'))
       OR (OLD."status" = 'COLLECTED' AND NEW."status" IN ('WAITING', 'READY'))) THEN
    PERFORM paideon_library_refuse('LibraryReservation_transition', format('A reservation cannot go from %s to %s', OLD."status", NEW."status"));
  END IF;
  IF NEW."status" = 'EXPIRED' AND OLD."status" <> 'EXPIRED' AND OLD."holdUntil" >= paideon_library_today() THEN
    PERFORM paideon_library_refuse('LibraryReservation_transition', 'A hold expires after its last day');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryReservation_rules" BEFORE INSERT OR UPDATE ON "LibraryReservation" FOR EACH ROW EXECUTE FUNCTION paideon_library_reservation();

-- Collected means a loan collected it; only undoing that loan reopens it.
CREATE FUNCTION paideon_library_reservation_collected() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE r "LibraryReservation"%ROWTYPE;
BEGIN
  SELECT * INTO r FROM "LibraryReservation" WHERE "id" = NEW."id";
  IF NOT FOUND THEN RETURN NULL; END IF;
  IF r."status" = 'COLLECTED' AND NOT EXISTS (SELECT 1 FROM "LibraryLoan" WHERE "reservationId" = r."id" AND "status" <> 'UNDONE') THEN
    PERFORM paideon_library_refuse('LibraryReservation_collected', 'A reservation is collected by a loan');
  END IF;
  IF TG_OP = 'UPDATE' AND OLD."status" = 'COLLECTED' AND r."status" <> 'COLLECTED'
     AND NOT EXISTS (SELECT 1 FROM "LibraryLoan" WHERE "reservationId" = r."id" AND "status" = 'UNDONE') THEN
    PERFORM paideon_library_refuse('LibraryReservation_collected', 'A collected reservation reopens only when the loan is undone');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "LibraryReservation_collected" AFTER INSERT OR UPDATE ON "LibraryReservation" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_library_reservation_collected();

-- LIB-82: reservations end when the person leaves (also when a return is cancelled).
CREATE FUNCTION paideon_library_leaving() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE held uuid[]; copy uuid;
BEGIN
  PERFORM 1 FROM "Person" WHERE "id" = NEW."personId" FOR NO KEY UPDATE;
  SELECT COALESCE(array_agg("heldCopyId" ORDER BY "placedAt") FILTER (WHERE "status" = 'READY'), '{}') INTO held
    FROM "LibraryReservation" WHERE "borrowerId" = NEW."personId" AND "status" IN ('WAITING', 'READY');
  UPDATE "LibraryReservation" SET "status" = 'CANCELLED', "updatedAt" = now(), "updatedById" = NEW."updatedById"
    WHERE "borrowerId" = NEW."personId" AND "status" IN ('WAITING', 'READY');
  FOREACH copy IN ARRAY held LOOP
    PERFORM paideon_library_release(copy, NEW."updatedById");
  END LOOP;
  RETURN NULL;
END $$;
CREATE TRIGGER "Student_library_leaving" AFTER UPDATE ON "Student" FOR EACH ROW
  WHEN (NEW."state" = 'LEFT' AND OLD."state" IS DISTINCT FROM NEW."state") EXECUTE FUNCTION paideon_library_leaving();
CREATE TRIGGER "StaffMember_library_leaving" AFTER UPDATE ON "StaffMember" FOR EACH ROW
  WHEN (NEW."state" = 'LEFT' AND OLD."state" IS DISTINCT FROM NEW."state") EXECUTE FUNCTION paideon_library_leaving();

-- ───── Condition records (LIB-19, LIB-28, LIB-54 to LIB-56, LIB-76) ─────
ALTER TABLE "LibraryCopyEvent" ADD CONSTRAINT "LibraryCopyEvent_restore_reason" CHECK ("type" <> 'RESTORED' OR btrim(COALESCE("note", '')) <> '');
ALTER TABLE "LibraryCopyEvent" ADD CONSTRAINT "LibraryCopyEvent_replacement" CHECK (
  ("replacementNote" IS NULL) = ("replacementRecordedAt" IS NULL)
  AND ("replacementNote" IS NULL) = ("replacementRecordedById" IS NULL)
  AND ("replacementNote" IS NULL OR ("type" = 'LOST' AND btrim("replacementNote") <> ''))
  AND ("replacementCopyId" IS NULL OR ("replacementNote" IS NOT NULL AND "replacementCopyId" <> "copyId")));

CREATE FUNCTION paideon_library_event() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE c "LibraryCopy"%ROWTYPE; open_loan uuid; title_id uuid;
  same text[] := ARRAY['updatedAt', 'updatedById', 'replacementNote', 'replacementCopyId', 'replacementRecordedAt', 'replacementRecordedById'];
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF (to_jsonb(NEW) - same) <> (to_jsonb(OLD) - same) OR (OLD."replacementNote" IS NOT NULL AND NEW."replacementNote" IS NULL) THEN
      PERFORM paideon_library_refuse('LibraryCopyEvent_fixed', 'A condition record is kept; only the replacement is added');
    END IF;
    RETURN NEW;
  END IF;
  SELECT "titleId" INTO title_id FROM "LibraryCopy" WHERE "id" = NEW."copyId";
  PERFORM 1 FROM "LibraryTitle" WHERE "id" = title_id FOR NO KEY UPDATE;
  SELECT * INTO c FROM "LibraryCopy" WHERE "id" = NEW."copyId" FOR NO KEY UPDATE;
  SELECT "id" INTO open_loan FROM "LibraryLoan" WHERE "copyId" = NEW."copyId" AND "status" = 'OPEN';

  IF NEW."type" = 'WITHDRAWN' AND c."status" = 'ON_LOAN' THEN
    PERFORM paideon_library_refuse('LibraryCopyEvent_on_loan', 'A copy on loan cannot be withdrawn');
  END IF;
  IF NOT ((NEW."type" IN ('LOST', 'DAMAGED') AND c."status" IN ('AVAILABLE', 'ON_HOLD', 'ON_LOAN'))
          OR (NEW."type" = 'REPAIRED' AND c."status" = 'DAMAGED')
          OR (NEW."type" = 'FOUND' AND c."status" = 'LOST')
          OR (NEW."type" = 'RESTORED' AND c."status" = 'WITHDRAWN')
          OR (NEW."type" = 'WITHDRAWN' AND c."status" IN ('AVAILABLE', 'ON_HOLD', 'DAMAGED', 'LOST'))) THEN
    PERFORM paideon_library_refuse('LibraryCopyEvent_status', format('A %s copy cannot be recorded as %s', c."status", NEW."type"));
  END IF;
  -- The loan it happened during: the open one, or the one just closed by a return.
  IF c."status" = 'ON_LOAN' AND NEW."loanId" IS NULL THEN
    NEW."loanId" := open_loan;
  END IF;
  IF NEW."loanId" IS NOT NULL AND (NEW."type" NOT IN ('LOST', 'DAMAGED') OR c."status" <> 'ON_LOAN'
       OR NOT EXISTS (SELECT 1 FROM "LibraryLoan" WHERE "id" = NEW."loanId" AND "copyId" = NEW."copyId")) THEN
    PERFORM paideon_library_refuse('LibraryCopyEvent_loan', 'That loan is not the one this happened during');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryCopyEvent_rules" BEFORE INSERT OR UPDATE ON "LibraryCopyEvent" FOR EACH ROW EXECUTE FUNCTION paideon_library_event();

CREATE FUNCTION paideon_library_event_applied() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE c "LibraryCopy"%ROWTYPE; loan text;
BEGIN
  IF NOT paideon_library_school_exists(NEW."schoolId") THEN RETURN NULL; END IF;
  SELECT * INTO c FROM "LibraryCopy" WHERE "id" = NEW."copyId";
  IF NEW."loanId" IS NOT NULL THEN
    SELECT "status"::text INTO loan FROM "LibraryLoan" WHERE "id" = NEW."loanId";
    -- Lost while on loan closes the loan as lost; damage is recorded at the return.
    IF loan <> (CASE NEW."type" WHEN 'LOST' THEN 'LOST' ELSE 'RETURNED' END) THEN
      PERFORM paideon_library_refuse('LibraryCopyEvent_status', 'A copy on loan is marked damaged only as it is returned, and a lost one closes its loan');
    END IF;
  END IF;
  IF NEW."id" = (SELECT "id" FROM "LibraryCopyEvent" WHERE "copyId" = NEW."copyId" ORDER BY "createdAt" DESC, "id" DESC LIMIT 1)
     AND NOT (CASE WHEN NEW."type" IN ('LOST', 'DAMAGED', 'WITHDRAWN') THEN c."status"::text = NEW."type"::text
                   ELSE c."status" IN ('AVAILABLE', 'ON_HOLD') END) THEN
    PERFORM paideon_library_refuse('LibraryCopyEvent_applied', 'The copy takes the status of what happened to it');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "LibraryCopyEvent_applied" AFTER INSERT ON "LibraryCopyEvent" DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION paideon_library_event_applied();

-- ───── Borrowing blocks (LIB-20, LIB-57, LIB-58) ─────
ALTER TABLE "LibraryBlock" ADD CONSTRAINT "LibraryBlock_removal" CHECK (
  ("removedAt" IS NULL) = ("removedById" IS NULL) AND ("removedAt" IS NULL) = ("removalReason" IS NULL)
  AND ("removalReason" IS NULL OR btrim("removalReason") <> ''));
CREATE FUNCTION paideon_library_block() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE same text[] := ARRAY['updatedAt', 'updatedById', 'removedAt', 'removedById', 'removalReason'];
BEGIN
  IF TG_OP = 'INSERT' THEN
    PERFORM 1 FROM "Person" WHERE "id" = NEW."borrowerId" FOR NO KEY UPDATE;
    IF paideon_library_borrower(NEW."borrowerId") = 'NONE' THEN
      PERFORM paideon_library_refuse('LibraryBlock_no_record', 'A borrower has a full or short borrower record');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM "LibraryCopyEvent" WHERE "id" = NEW."copyEventId" AND "type" IN ('LOST', 'DAMAGED')) THEN
      PERFORM paideon_library_refuse('LibraryBlock_record', 'A block names a lost or damaged record');
    END IF;
    IF NEW."removedAt" IS NOT NULL THEN
      PERFORM paideon_library_refuse('LibraryBlock_fixed', 'A new block is not removed');
    END IF;
    RETURN NEW;
  END IF;
  IF (to_jsonb(NEW) - same) <> (to_jsonb(OLD) - same) OR (OLD."removedAt" IS NOT NULL AND (to_jsonb(NEW) - 'updatedAt') <> (to_jsonb(OLD) - 'updatedAt')) THEN
    PERFORM paideon_library_refuse('LibraryBlock_fixed', 'A block is only removed, once');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryBlock_rules" BEFORE INSERT OR UPDATE ON "LibraryBlock" FOR EACH ROW EXECUTE FUNCTION paideon_library_block();

-- ───── Fines (LIB-18, LIB-59, LIB-61, LIB-69, LIB-70, LIB-79) ─────
ALTER TABLE "LibraryFine" ADD CONSTRAINT "LibraryFine_values" CHECK (
  "lateSchoolDays" > 0 AND "dailyAmount" > 0 AND "amount" > 0 AND "amount" <= "lateSchoolDays" * "dailyAmount");
ALTER TABLE "LibraryFine" ADD CONSTRAINT "LibraryFine_cancel" CHECK (
  ("cancelledAmount" IS NULL) = ("cancelReason" IS NULL) AND ("cancelledAmount" IS NULL) = ("cancelledById" IS NULL)
  AND ("cancelledAmount" IS NULL) = ("cancelledAt" IS NULL)
  AND ("cancelledAmount" IS NULL OR ("cancelledAmount" > 0 AND "cancelledAmount" <= "amount" AND btrim("cancelReason") <> '')));

CREATE FUNCTION paideon_library_fine() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE s "LibrarySettings"%ROWTYPE; l "LibraryLoan"%ROWTYPE; ended date; days integer;
  same text[] := ARRAY['updatedAt', 'updatedById', 'cancelledAmount', 'cancelReason', 'cancelledById', 'cancelledAt'];
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF (to_jsonb(NEW) - same) <> (to_jsonb(OLD) - same)
       OR (OLD."cancelledAmount" IS NOT NULL AND (to_jsonb(NEW) - 'updatedAt') <> (to_jsonb(OLD) - 'updatedAt')) THEN
      PERFORM paideon_library_refuse('LibraryFine_fixed', 'A fine does not change; what is owed is cancelled once');
    END IF;
    IF NEW."cancelledAmount" IS NOT NULL AND OLD."cancelledAmount" IS NULL AND NEW."cancelledAmount" IS DISTINCT FROM
       NEW."amount" - COALESCE((SELECT sum("amount") FROM "LibraryFinePayment" WHERE "fineId" = NEW."id" AND "cancelledAt" IS NULL), 0) THEN
      PERFORM paideon_library_refuse('LibraryFine_cancel_owed', 'Cancelling cancels what is still owed');
    END IF;
    RETURN NEW;
  END IF;
  SELECT * INTO l FROM "LibraryLoan" WHERE "id" = NEW."loanId";
  s := paideon_library_settings(NEW."schoolId");
  IF NOT s."finesEnabled" THEN
    PERFORM paideon_library_refuse('LibraryFine_fines_off', 'No fine is created while fines are off');
  END IF;
  ended := CASE l."status"
    WHEN 'RETURNED' THEN paideon_library_date(l."returnedAt")
    WHEN 'LOST' THEN (SELECT paideon_library_date(e."createdAt") FROM "LibraryCopyEvent" e
                      WHERE e."loanId" = l."id" AND e."type" = 'LOST' ORDER BY e."createdAt" DESC LIMIT 1) END;
  IF ended IS NULL THEN
    PERFORM paideon_library_refuse('LibraryFine_loan', 'A fine is created when the copy is returned or marked lost');
  END IF;
  days := paideon_library_fine_days(l."id", ended);
  IF days = 0 OR NEW."lateSchoolDays" <> days OR NEW."dailyAmount" <> s."fineDailyAmount"
     OR NEW."amount" <> LEAST(days * s."fineDailyAmount", s."fineMaximumPerLoan") THEN
    PERFORM paideon_library_refuse('LibraryFine_amount', format('The fine is not the one the rules give: %s days', days));
  END IF;
  IF NEW."cancelledAmount" IS NOT NULL THEN
    PERFORM paideon_library_refuse('LibraryFine_fixed', 'A new fine is not cancelled');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryFine_rules" BEFORE INSERT OR UPDATE ON "LibraryFine" FOR EACH ROW EXECUTE FUNCTION paideon_library_fine();

ALTER TABLE "LibraryFinePayment" ADD CONSTRAINT "LibraryFinePayment_amount" CHECK ("amount" > 0);
CREATE FUNCTION paideon_library_payment() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE f "LibraryFine"%ROWTYPE; paid numeric;
BEGIN
  SELECT * INTO f FROM "LibraryFine" WHERE "id" = NEW."fineId" FOR NO KEY UPDATE;
  SELECT COALESCE(sum("amount"), 0) INTO paid FROM "LibraryFinePayment" WHERE "fineId" = NEW."fineId" AND "cancelledAt" IS NULL;
  IF NEW."cancelledAt" IS NOT NULL THEN
    PERFORM paideon_library_refuse('LibraryFinePayment_fixed', 'A new payment is not cancelled');
  END IF;
  IF NEW."amount" > f."amount" - paid - COALESCE(f."cancelledAmount", 0) THEN
    PERFORM paideon_library_refuse('LibraryFinePayment_too_large', 'The payment is more than the amount owed');
  END IF;
  IF paideon_library_date(NEW."paidAt") > paideon_library_today() THEN
    PERFORM paideon_library_refuse('LibraryFinePayment_date', 'A date cannot be in the future');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryFinePayment_rules" BEFORE INSERT ON "LibraryFinePayment" FOR EACH ROW EXECUTE FUNCTION paideon_library_payment();
-- A payment never changes. Finance marks it cancelled, once, when the money is
-- taken off again there (FIN-19, FIN-21); finance.sql guards that.
CREATE FUNCTION paideon_library_payment_fixed() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE same text[] := ARRAY['updatedAt', 'updatedById', 'cancelledAt'];
BEGIN
  IF (to_jsonb(NEW) - same) <> (to_jsonb(OLD) - same)
     OR (OLD."cancelledAt" IS NOT NULL AND NEW."cancelledAt" IS DISTINCT FROM OLD."cancelledAt") THEN
    PERFORM paideon_library_refuse('LibraryFinePayment_fixed', 'A payment does not change');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryFinePayment_fixed" BEFORE UPDATE ON "LibraryFinePayment" FOR EACH ROW EXECUTE FUNCTION paideon_library_payment_fixed();

-- ───── Stocktake (LIB-62) ─────
ALTER TABLE "LibraryStocktake" ADD CONSTRAINT "LibraryStocktake_finished" CHECK (("finishedAt" IS NULL) = ("finishedById" IS NULL));
CREATE FUNCTION paideon_library_stocktake() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."finishedAt" IS NOT NULL THEN
    PERFORM paideon_library_refuse('LibraryStocktake_finished_once', 'The stocktake is finished');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryStocktake_rules" BEFORE UPDATE ON "LibraryStocktake" FOR EACH ROW EXECUTE FUNCTION paideon_library_stocktake();

CREATE FUNCTION paideon_library_stocktake_open() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE finished timestamptz;
BEGIN
  SELECT "finishedAt" INTO finished FROM "LibraryStocktake" WHERE "id" = NEW."stocktakeId" FOR SHARE;
  IF finished IS NOT NULL THEN
    PERFORM paideon_library_refuse('LibraryStocktakeScan_finished', 'The stocktake is finished');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryStocktakeShelf_open" BEFORE INSERT ON "LibraryStocktakeShelf" FOR EACH ROW EXECUTE FUNCTION paideon_library_stocktake_open();
CREATE TRIGGER "LibraryStocktakeScan_open" BEFORE INSERT ON "LibraryStocktakeScan" FOR EACH ROW EXECUTE FUNCTION paideon_library_stocktake_open();
ALTER TABLE "LibraryStocktakeScan" ADD CONSTRAINT "LibraryStocktakeScan_barcode" CHECK (btrim("barcode") <> '');
CREATE TRIGGER "LibraryStocktakeScan_fixed" BEFORE UPDATE ON "LibraryStocktakeScan" FOR EACH ROW EXECUTE FUNCTION paideon_no_change();


-- ===== Integrity rules: finance =====
-- ═════════════════════════ Finance (FIN-01 to FIN-42) ═════════════════════════
--
-- Loaded after library.sql.
--
-- What the database writes by itself (the API must not write these):
--   * for a new school: "School fund", the "Library fine" charge type, the
--     settings and the two number counters
--   * receipt number and text, expense number, expense state (waiting or recorded)
--   * on a charge: fund and period (copied from the charge type)
--   * on a concession: kind and value (copied from the type)
--   * credit applied to a newly issued charge (FIN-17)
--   * money taken off charges again when a charge is cancelled, a concession
--     lowers a charge, a payment is cancelled or a refund is paid
--   * library fines: the charge, the payment and receipt for money taken at the
--     library, and the library's record of money taken at the accounts office
--
-- Order the API follows, each in one transaction:
--   payment:      insert FinanceReceipt (kind PAYMENT), insert FinancePayment,
--                 SELECT paideon_finance_apply(payment, chosen charges or NULL)
--   other income: insert FinanceReceipt (kind OTHER_INCOME), insert FinanceOtherIncome
--   concession:   insert FinanceConcession, then its FinanceConcessionChargeType rows
--   fee amounts:  delete the rows of the charge type and year, insert the new ones

-- ───── Helpers ─────
-- Days and months are those of the school (Sri Lanka).
CREATE FUNCTION paideon_finance_date(p_time timestamptz) RETURNS date LANGUAGE sql IMMUTABLE AS
  $$ SELECT (p_time AT TIME ZONE 'Asia/Colombo')::date $$;
CREATE FUNCTION paideon_finance_today() RETURNS date LANGUAGE sql STABLE AS
  $$ SELECT paideon_finance_date(now()) $$;
CREATE FUNCTION paideon_finance_refuse(p_constraint text, p_message text) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  RAISE EXCEPTION '%', p_message USING ERRCODE = 'check_violation', CONSTRAINT = p_constraint;
END $$;
CREATE FUNCTION paideon_finance_school_exists(p_school uuid) RETURNS boolean LANGUAGE sql STABLE AS
  $$ SELECT EXISTS (SELECT 1 FROM "School" WHERE "id" = p_school) $$;
-- True when only the named columns differ.
CREATE FUNCTION paideon_finance_only(p_old jsonb, p_new jsonb, p_columns text[]) RETURNS boolean LANGUAGE sql IMMUTABLE AS
  $$ SELECT (p_new - (p_columns || ARRAY['updatedAt', 'updatedById'])) = (p_old - (p_columns || ARRAY['updatedAt', 'updatedById'])) $$;

-- ───── A new school (FIN-02, FIN-03, FIN-39) ─────
CREATE FUNCTION paideon_finance_setup(p_school uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE fund uuid := gen_random_uuid();
BEGIN
  IF EXISTS (SELECT 1 FROM "FinanceSettings" WHERE "schoolId" = p_school) THEN RETURN; END IF;
  INSERT INTO "FinanceFund" ("id", "schoolId", "name") VALUES (fund, p_school, 'School fund');
  INSERT INTO "FinanceSettings" ("id", "schoolId", "libraryFineFundId") VALUES (gen_random_uuid(), p_school, fund);
  INSERT INTO "FinanceChargeType" ("id", "schoolId", "name", "fundId", "period", "system")
    VALUES (gen_random_uuid(), p_school, 'Library fine', fund, 'ONCE', true);
  INSERT INTO "FinanceCounter" ("id", "schoolId", "kind") VALUES
    (gen_random_uuid(), p_school, 'RECEIPT'), (gen_random_uuid(), p_school, 'EXPENSE');
END $$;
CREATE FUNCTION paideon_finance_new_school() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  PERFORM paideon_finance_setup(NEW."id");
  RETURN NULL;
END $$;
CREATE TRIGGER "School_finance_setup" AFTER INSERT ON "School" FOR EACH ROW EXECUTE FUNCTION paideon_finance_new_school();

-- ───── Nothing is deleted (FIN-41), except with the whole school ─────
CREATE FUNCTION paideon_finance_kept() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF paideon_finance_school_exists(OLD."schoolId") THEN
    PERFORM paideon_finance_refuse(TG_TABLE_NAME || '_kept', 'Finance records are never permanently deleted');
  END IF;
  RETURN OLD;
END $$;
DO $$
DECLARE t text;
BEGIN
  FOREACH t IN ARRAY ARRAY['FinanceSettings', 'FinanceCounter', 'FinanceCharge', 'FinanceConcession',
    'FinanceConcessionChargeType', 'FinanceReceipt', 'FinancePayment', 'FinancePaymentAllocation',
    'FinanceOtherIncome', 'FinanceRefund', 'FinanceExpense', 'FinanceMonthClosing'] LOOP
    EXECUTE format('CREATE TRIGGER %I BEFORE DELETE ON %I FOR EACH ROW EXECUTE FUNCTION paideon_finance_kept()', t || '_kept', t);
  END LOOP;
END $$;

-- ───── Funds, lists and settings (FIN-02, FIN-03, FIN-11, FIN-39) ─────
ALTER TABLE "FinanceFund" ADD CONSTRAINT "FinanceFund_text" CHECK (btrim("name") <> '');
ALTER TABLE "FinanceChargeType" ADD CONSTRAINT "FinanceChargeType_text" CHECK (btrim("name") <> '');
ALTER TABLE "FinanceIncomeCategory" ADD CONSTRAINT "FinanceIncomeCategory_text" CHECK (btrim("name") <> '');
ALTER TABLE "FinanceExpenseCategory" ADD CONSTRAINT "FinanceExpenseCategory_text" CHECK (btrim("name") <> '');
ALTER TABLE "FinanceConcessionType" ADD CONSTRAINT "FinanceConcessionType_values" CHECK (
  btrim("name") <> '' AND "value" > 0 AND ("kind" <> 'PERCENTAGE' OR "value" <= 100));
CREATE UNIQUE INDEX "FinanceFund_name" ON "FinanceFund"("schoolId", lower(btrim("name")));
CREATE UNIQUE INDEX "FinanceChargeType_name" ON "FinanceChargeType"("schoolId", "fundId", lower(btrim("name")));
CREATE UNIQUE INDEX "FinanceChargeType_one_system" ON "FinanceChargeType"("schoolId") WHERE "system";
CREATE UNIQUE INDEX "FinanceConcessionType_name" ON "FinanceConcessionType"("schoolId", lower(btrim("name")));
CREATE UNIQUE INDEX "FinanceIncomeCategory_name" ON "FinanceIncomeCategory"("schoolId", lower(btrim("name")));
CREATE UNIQUE INDEX "FinanceExpenseCategory_name" ON "FinanceExpenseCategory"("schoolId", lower(btrim("name")));

ALTER TABLE "FinanceSettings" ADD CONSTRAINT "FinanceSettings_values" CHECK (
  "receiptMinDigits" BETWEEN 1 AND 10
  AND ("receiptPrefix" IS NULL OR (btrim("receiptPrefix") <> '' AND length("receiptPrefix") <= 20))
  AND ("expenseApprovalLimit" IS NULL OR "expenseApprovalLimit" >= 0));

CREATE FUNCTION paideon_finance_settings_fund() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF (SELECT "state" FROM "FinanceFund" WHERE "id" = NEW."libraryFineFundId" FOR SHARE) = 'RETIRED' THEN
    PERFORM paideon_finance_refuse('FinanceSettings_fund_retired', 'The fund for library fines is a fund in use');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceSettings_fund" BEFORE INSERT OR UPDATE OF "libraryFineFundId" ON "FinanceSettings"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_settings_fund();
-- The Library fine charge type follows the chosen fund.
CREATE FUNCTION paideon_finance_settings_moved() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  UPDATE "FinanceChargeType" SET "fundId" = NEW."libraryFineFundId", "updatedAt" = now(), "updatedById" = NEW."updatedById"
   WHERE "schoolId" = NEW."schoolId" AND "system";
  RETURN NULL;
END $$;
CREATE TRIGGER "FinanceSettings_moved" AFTER UPDATE OF "libraryFineFundId" ON "FinanceSettings"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_settings_moved();

CREATE FUNCTION paideon_finance_fund() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."state" = 'RETIRED' AND OLD."state" <> 'RETIRED'
     AND EXISTS (SELECT 1 FROM "FinanceSettings" WHERE "libraryFineFundId" = NEW."id") THEN
    PERFORM paideon_finance_refuse('FinanceFund_library_fines', 'Choose another fund for library fines first');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceFund_rules" BEFORE UPDATE ON "FinanceFund" FOR EACH ROW EXECUTE FUNCTION paideon_finance_fund();

CREATE FUNCTION paideon_finance_charge_type() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE fine_fund uuid;
BEGIN
  IF TG_OP = 'DELETE' THEN
    IF OLD."system" AND paideon_finance_school_exists(OLD."schoolId") THEN
      PERFORM paideon_finance_refuse('FinanceChargeType_system', 'The Library fine charge type cannot be removed');
    END IF;
    RETURN OLD;
  END IF;
  SELECT "libraryFineFundId" INTO fine_fund FROM "FinanceSettings" WHERE "schoolId" = NEW."schoolId";
  IF TG_OP = 'UPDATE' AND NEW."system" <> OLD."system" THEN
    PERFORM paideon_finance_refuse('FinanceChargeType_system', 'Only Paideon makes the Library fine charge type');
  END IF;
  IF NEW."system" THEN
    IF NEW."name" <> 'Library fine' OR NEW."period" <> 'ONCE' OR NEW."state" <> 'ACTIVE' OR NEW."fundId" IS DISTINCT FROM fine_fund THEN
      PERFORM paideon_finance_refuse('FinanceChargeType_system', 'The Library fine charge type cannot be changed or retired');
    END IF;
    RETURN NEW;
  END IF;
  IF lower(btrim(NEW."name")) = 'library fine' THEN
    PERFORM paideon_finance_refuse('FinanceChargeType_system', 'Library fine is the name of the type Paideon makes');
  END IF;
  IF TG_OP = 'INSERT' OR NEW."fundId" <> OLD."fundId" THEN
    IF (SELECT "state" FROM "FinanceFund" WHERE "id" = NEW."fundId") = 'RETIRED' THEN
      PERFORM paideon_finance_refuse('FinanceChargeType_fund_retired', 'The fund is retired');
    END IF;
  END IF;
  IF TG_OP = 'UPDATE' AND NEW."period" <> OLD."period"
     AND (EXISTS (SELECT 1 FROM "FinanceCharge" WHERE "chargeTypeId" = NEW."id")
          OR EXISTS (SELECT 1 FROM "FinanceFeeAmount" WHERE "chargeTypeId" = NEW."id")) THEN
    PERFORM paideon_finance_refuse('FinanceChargeType_period_used', 'How often a used charge type is charged does not change');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceChargeType_rules" BEFORE INSERT OR UPDATE OR DELETE ON "FinanceChargeType"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_charge_type();

-- ───── Fee schedule (FIN-04) ─────
ALTER TABLE "FinanceFeeAmount" ADD CONSTRAINT "FinanceFeeAmount_amount" CHECK ("amount" > 0);
-- One amount for each level: empty values count as equal.
CREATE UNIQUE INDEX "FinanceFeeAmount_level" ON "FinanceFeeAmount"("chargeTypeId", "yearId", "termId", "gradeId", "streamId")
  NULLS NOT DISTINCT;
CREATE FUNCTION paideon_finance_fee_row() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE t "FinanceChargeType"%ROWTYPE;
BEGIN
  SELECT * INTO t FROM "FinanceChargeType" WHERE "id" = NEW."chargeTypeId" FOR SHARE;
  IF t."system" OR t."state" = 'RETIRED' THEN
    PERFORM paideon_finance_refuse('FinanceFeeAmount_type', 'This charge type has no fee schedule');
  END IF;
  IF (t."period" = 'EACH_TERM') <> (NEW."termId" IS NOT NULL) THEN
    PERFORM paideon_finance_refuse('FinanceFeeAmount_term', 'A term charge type, and no other, has an amount for each term');
  END IF;
  IF NEW."termId" IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Term" WHERE "id" = NEW."termId" AND "academicYearId" = NEW."yearId") THEN
    PERFORM paideon_finance_refuse('FinanceFeeAmount_term', 'The term is not a term of that year');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceFeeAmount_rules" BEFORE INSERT OR UPDATE ON "FinanceFeeAmount" FOR EACH ROW EXECUTE FUNCTION paideon_finance_fee_row();

-- The most specific amount: stream in a grade, then stream of any grade, then
-- grade, then the whole school. NULL when there is none.
CREATE FUNCTION paideon_finance_fee(p_school uuid, p_type uuid, p_year uuid, p_term uuid, p_grade uuid, p_stream uuid)
RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT "amount" FROM "FinanceFeeAmount"
   WHERE "schoolId" = p_school AND "chargeTypeId" = p_type AND "yearId" = p_year AND "termId" IS NOT DISTINCT FROM p_term
     AND ("gradeId" IS NULL OR "gradeId" = p_grade) AND ("streamId" IS NULL OR "streamId" = p_stream)
   ORDER BY ("streamId" IS NOT NULL)::int * 2 + ("gradeId" IS NOT NULL)::int DESC
   LIMIT 1
$$;
-- The amount for one student, by the class the student has in that year, else the
-- present class.
CREATE FUNCTION paideon_finance_student_fee(p_student uuid, p_type uuid, p_year uuid, p_term uuid)
RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT paideon_finance_fee(s."schoolId", p_type, p_year, p_term, c."gradeId", c."streamId")
    FROM "Student" s
    LEFT JOIN LATERAL (
      SELECT k."gradeId", k."streamId" FROM "ClassMembership" m JOIN "SchoolClass" k ON k."id" = m."classId"
       WHERE m."studentId" = s."id"
       ORDER BY (k."academicYearId" = p_year) DESC, (m."endDate" IS NULL) DESC, m."startDate" DESC
       LIMIT 1) c ON true
   WHERE s."id" = p_student
$$;

-- ───── What a charge, a payment and a student stand at (FIN-13, FIN-36) ─────
-- The separate concession lines of a charge. Together they never exceed it.
CREATE FUNCTION paideon_finance_concession_lines(p_charge uuid)
RETURNS TABLE ("concessionId" uuid, "amount" numeric) LANGUAGE sql STABLE AS $$
  WITH c AS (
    SELECT h."studentId", h."chargeTypeId", h."amount", h."createdAt", COALESCE(t."endDate", y."endDate") AS period_end
      FROM "FinanceCharge" h
      JOIN "AcademicYear" y ON y."id" = h."yearId"
      LEFT JOIN "Term" t ON t."id" = h."termId"
     WHERE h."id" = p_charge AND h."state" = 'OPEN' AND h."source" <> 'LIBRARY_FINE'
  ), covering AS (
    SELECT n."id", n."decidedAt", c."amount" AS whole,
           LEAST(c."amount", CASE n."kind" WHEN 'PERCENTAGE' THEN round(c."amount" * n."value" / 100, 2) ELSE n."value" END) AS reduction
      FROM c
      JOIN "FinanceConcession" n ON n."studentId" = c."studentId"
      LEFT JOIN "Term" st ON st."id" = n."startsInTermId"
      LEFT JOIN "AcademicYear" sy ON sy."id" = n."startsInYearId"
     WHERE n."state" IN ('APPROVED', 'ENDED')
       AND c.period_end >= COALESCE(st."startDate", sy."startDate")
       AND (n."endsOn" IS NULL OR paideon_finance_date(c."createdAt") <= n."endsOn")
       AND (n."appliesToOpen" OR c."createdAt" >= n."decidedAt")
       AND (NOT EXISTS (SELECT 1 FROM "FinanceConcessionChargeType" x WHERE x."concessionId" = n."id")
            OR EXISTS (SELECT 1 FROM "FinanceConcessionChargeType" x
                        WHERE x."concessionId" = n."id" AND x."chargeTypeId" = c."chargeTypeId"))
  ), capped AS (
    SELECT v."id", v."decidedAt",
           LEAST(v.reduction, v.whole - COALESCE(sum(v.reduction) OVER (ORDER BY v."decidedAt", v."id"
             ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING), 0)) AS line
      FROM covering v
  )
  SELECT "id", line FROM capped WHERE line > 0 ORDER BY "decidedAt", "id"
$$;
CREATE FUNCTION paideon_finance_to_pay(p_charge uuid) RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT CASE WHEN h."state" = 'CANCELLED' THEN 0
              ELSE h."amount" - COALESCE(h."waivedAmount", 0)
                   - COALESCE((SELECT sum(l."amount") FROM paideon_finance_concession_lines(h."id") l), 0) END
    FROM "FinanceCharge" h WHERE h."id" = p_charge
$$;
-- Money of valid payments that is on a charge now.
CREATE FUNCTION paideon_finance_paid(p_charge uuid) RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT COALESCE(sum(a."amount"), 0) FROM "FinancePaymentAllocation" a JOIN "FinancePayment" p ON p."id" = a."paymentId"
   WHERE a."chargeId" = p_charge AND a."releasedAt" IS NULL AND p."state" = 'VALID'
$$;
CREATE FUNCTION paideon_finance_unpaid(p_charge uuid) RETURNS numeric LANGUAGE sql STABLE AS
  $$ SELECT GREATEST(paideon_finance_to_pay(p_charge) - paideon_finance_paid(p_charge), 0) $$;
-- Of one payment: what is on charges, and what has been refunded.
CREATE FUNCTION paideon_finance_used(p_payment uuid) RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT COALESCE(sum("amount"), 0) FROM "FinancePaymentAllocation" WHERE "paymentId" = p_payment AND "releasedAt" IS NULL
$$;
CREATE FUNCTION paideon_finance_refunded(p_payment uuid) RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT COALESCE(sum("amount"), 0) FROM "FinanceRefund" WHERE "paymentId" = p_payment AND "state" = 'PAID'
$$;
CREATE FUNCTION paideon_finance_promised(p_payment uuid) RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT COALESCE(sum("amount"), 0) FROM "FinanceRefund" WHERE "paymentId" = p_payment AND "state" IN ('PROPOSED', 'APPROVED')
$$;
-- Credit: valid payments, less what is on charges, less refunds paid.
CREATE FUNCTION paideon_finance_credit(p_student uuid) RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT COALESCE((SELECT sum(p."amount" - paideon_finance_used(p."id")) FROM "FinancePayment" p
                    WHERE p."studentId" = p_student AND p."state" = 'VALID'), 0)
       - COALESCE((SELECT sum("amount") FROM "FinanceRefund" WHERE "studentId" = p_student AND "state" = 'PAID'), 0)
$$;
-- Credit held back for refunds that are proposed or approved.
CREATE FUNCTION paideon_finance_reserved(p_student uuid) RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT COALESCE((SELECT sum("amount") FROM "FinanceRefund"
                    WHERE "studentId" = p_student AND "paymentId" IS NULL AND "state" IN ('PROPOSED', 'APPROVED')), 0)
       + COALESCE((SELECT sum(LEAST(paideon_finance_promised(p."id"),
                                    GREATEST(p."amount" - paideon_finance_used(p."id") - paideon_finance_refunded(p."id"), 0)))
                     FROM "FinancePayment" p WHERE p."studentId" = p_student AND p."state" = 'VALID'), 0)
$$;
-- Spent from a budget: recorded expenses dated in the academic year (FIN-31).
CREATE FUNCTION paideon_finance_spent(p_fund uuid, p_year uuid, p_category uuid) RETURNS numeric LANGUAGE sql STABLE AS $$
  SELECT COALESCE(sum(e."amount"), 0) FROM "FinanceExpense" e JOIN "AcademicYear" y ON y."id" = p_year
   WHERE e."fundId" = p_fund AND e."categoryId" = p_category AND e."state" = 'RECORDED'
     AND e."date" BETWEEN y."startDate" AND y."endDate"
$$;

-- Everything that moves money of one student waits on the same rows. Library
-- fines come first, as the library desk locks the fine before anything else.
CREATE FUNCTION paideon_finance_lock(p_student uuid) RETURNS void LANGUAGE plpgsql AS $$
BEGIN
  PERFORM 1 FROM "LibraryFine" f
    WHERE f."id" IN (SELECT "libraryFineId" FROM "FinanceCharge" WHERE "studentId" = p_student AND "libraryFineId" IS NOT NULL)
    ORDER BY f."id" FOR NO KEY UPDATE;
  PERFORM 1 FROM "Student" WHERE "id" = p_student FOR NO KEY UPDATE;
END $$;

-- ───── Closed months (FIN-33) ─────
CREATE FUNCTION paideon_finance_month_key(p_school uuid, p_month date) RETURNS bigint LANGUAGE sql IMMUTABLE AS
  $$ SELECT hashtextextended('paideon_finance_month:' || p_school::text || ':' || (EXTRACT(YEAR FROM p_month) * 100 + EXTRACT(MONTH FROM p_month))::text, 0) $$;
-- Refuses a date in a closed month, and keeps the month from closing until the
-- transaction ends.
CREATE FUNCTION paideon_finance_check_month(p_school uuid, p_date date, p_constraint text) RETURNS void LANGUAGE plpgsql AS $$
DECLARE first date := date_trunc('month', p_date)::date;
BEGIN
  PERFORM pg_advisory_xact_lock_shared(paideon_finance_month_key(p_school, first));
  IF EXISTS (SELECT 1 FROM "FinanceMonthClosing" WHERE "schoolId" = p_school AND "month" = first AND "state" = 'CLOSED') THEN
    PERFORM paideon_finance_refuse(p_constraint, 'The date is in a closed month');
  END IF;
END $$;

-- ───── Taking money off charges, and applying credit ─────
-- Takes p_take off one allocation: the row is marked released and what stays on
-- the charge is written as a new row.
CREATE FUNCTION paideon_finance_release(p_allocation uuid, p_take numeric, p_by uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE a "FinancePaymentAllocation"%ROWTYPE;
BEGIN
  SELECT * INTO a FROM "FinancePaymentAllocation" WHERE "id" = p_allocation;
  PERFORM set_config('paideon.finance_release', 'on', true);
  UPDATE "FinancePaymentAllocation" SET "releasedAt" = clock_timestamp(), "updatedAt" = now(), "updatedById" = p_by
   WHERE "id" = p_allocation;
  PERFORM set_config('paideon.finance_release', 'off', true);
  IF a."amount" > p_take THEN
    INSERT INTO "FinancePaymentAllocation" ("id", "schoolId", "paymentId", "chargeId", "amount", "createdById", "updatedById")
      VALUES (gen_random_uuid(), a."schoolId", a."paymentId", a."chargeId", a."amount" - p_take, p_by, p_by);
  END IF;
END $$;

-- After a charge, concession, payment or refund changes: nothing stays on a
-- charge beyond what is to be paid, and no money is used twice.
CREATE FUNCTION paideon_finance_settle(p_student uuid, p_by uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE r record; a record; over numeric;
BEGIN
  -- 1. A charge holding more than is to be paid (cancelled: anything).
  FOR r IN SELECT h."id", paideon_finance_paid(h."id") - paideon_finance_to_pay(h."id") AS surplus
             FROM "FinanceCharge" h
            WHERE h."studentId" = p_student AND paideon_finance_paid(h."id") > paideon_finance_to_pay(h."id") LOOP
    over := r.surplus;
    FOR a IN SELECT x."id", x."amount" FROM "FinancePaymentAllocation" x JOIN "FinancePayment" p ON p."id" = x."paymentId"
              WHERE x."chargeId" = r."id" AND x."releasedAt" IS NULL AND p."state" = 'VALID'
              ORDER BY p."date" DESC, x."createdAt" DESC, x."id" DESC LOOP
      EXIT WHEN over <= 0;
      PERFORM paideon_finance_release(a."id", LEAST(a."amount", over), p_by);
      over := over - LEAST(a."amount", over);
    END LOOP;
  END LOOP;
  -- 2. A payment holding on charges money that has been refunded from it.
  FOR r IN SELECT p."id", paideon_finance_used(p."id") + paideon_finance_refunded(p."id") - p."amount" AS surplus
             FROM "FinancePayment" p
            WHERE p."studentId" = p_student AND p."state" = 'VALID'
              AND paideon_finance_used(p."id") + paideon_finance_refunded(p."id") > p."amount" LOOP
    over := r.surplus;
    FOR a IN SELECT x."id", x."amount" FROM "FinancePaymentAllocation" x JOIN "FinanceCharge" h ON h."id" = x."chargeId"
              WHERE x."paymentId" = r."id" AND x."releasedAt" IS NULL
              ORDER BY h."dueDate" DESC, x."createdAt" DESC, x."id" DESC LOOP
      EXIT WHEN over <= 0;
      PERFORM paideon_finance_release(a."id", LEAST(a."amount", over), p_by);
      over := over - LEAST(a."amount", over);
    END LOOP;
  END LOOP;
  -- 3. Credit below nothing: a refund of credit whose payment was then cancelled.
  over := -paideon_finance_credit(p_student);
  IF over > 0 THEN
    FOR a IN SELECT x."id", x."amount" FROM "FinancePaymentAllocation" x
               JOIN "FinanceCharge" h ON h."id" = x."chargeId"
               JOIN "FinancePayment" p ON p."id" = x."paymentId"
              WHERE p."studentId" = p_student AND p."state" = 'VALID' AND x."releasedAt" IS NULL
              ORDER BY h."dueDate" DESC, x."createdAt" DESC, x."id" DESC LOOP
      EXIT WHEN over <= 0;
      PERFORM paideon_finance_release(a."id", LEAST(a."amount", over), p_by);
      over := over - LEAST(a."amount", over);
    END LOOP;
  END IF;
END $$;

-- FIN-17: credit goes to a newly issued charge, the oldest payment first.
CREATE FUNCTION paideon_finance_apply_credit(p_charge uuid) RETURNS void LANGUAGE plpgsql AS $$
DECLARE h "FinanceCharge"%ROWTYPE; p record; free numeric; take numeric;
BEGIN
  SELECT * INTO h FROM "FinanceCharge" WHERE "id" = p_charge;
  free := paideon_finance_credit(h."studentId") - paideon_finance_reserved(h."studentId");
  FOR p IN SELECT y."id", y."amount" - paideon_finance_used(y."id") - paideon_finance_refunded(y."id")
                  - paideon_finance_promised(y."id") AS rest
             FROM "FinancePayment" y WHERE y."studentId" = h."studentId" AND y."state" = 'VALID'
            ORDER BY y."date", y."createdAt", y."id" LOOP
    take := LEAST(p.rest, free, paideon_finance_unpaid(p_charge));
    IF take > 0 THEN
      INSERT INTO "FinancePaymentAllocation" ("id", "schoolId", "paymentId", "chargeId", "amount", "createdById", "updatedById")
        VALUES (gen_random_uuid(), h."schoolId", p."id", p_charge, take, h."createdById", h."createdById");
      free := free - take;
    END IF;
  END LOOP;
END $$;

-- FIN-16: a new payment goes to the chosen charges, or to all open ones, the
-- oldest due date first. The rest stays as credit.
CREATE FUNCTION paideon_finance_apply(p_payment uuid, p_charges uuid[] DEFAULT NULL) RETURNS void LANGUAGE plpgsql AS $$
DECLARE p "FinancePayment"%ROWTYPE; h record; rest numeric; take numeric;
BEGIN
  SELECT * INTO p FROM "FinancePayment" WHERE "id" = p_payment;
  PERFORM paideon_finance_lock(p."studentId");
  IF p_charges IS NOT NULL AND EXISTS (
    SELECT 1 FROM unnest(p_charges) c("id") WHERE NOT EXISTS (
      SELECT 1 FROM "FinanceCharge" x WHERE x."id" = c."id" AND x."studentId" = p."studentId" AND x."state" = 'OPEN')) THEN
    PERFORM paideon_finance_refuse('FinancePayment_charge', 'A chosen charge is not an open charge of the student');
  END IF;
  rest := p."amount" - paideon_finance_used(p_payment) - paideon_finance_refunded(p_payment);
  FOR h IN SELECT x."id" FROM "FinanceCharge" x
            WHERE x."studentId" = p."studentId" AND x."state" = 'OPEN' AND (p_charges IS NULL OR x."id" = ANY (p_charges))
            ORDER BY x."dueDate", x."createdAt", x."id" LOOP
    take := LEAST(rest, paideon_finance_unpaid(h."id"));
    IF take > 0 THEN
      INSERT INTO "FinancePaymentAllocation" ("id", "schoolId", "paymentId", "chargeId", "amount", "atReceipt", "createdById", "updatedById")
        VALUES (gen_random_uuid(), p."schoolId", p_payment, h."id", take, true, p."recordedById", p."recordedById");
      rest := rest - take;
    END IF;
  END LOOP;
END $$;

-- ───── Charges (FIN-05 to FIN-10, FIN-22) ─────
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_amount" CHECK ("amount" > 0);
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_source_fields" CHECK (
  ("source" = 'LIBRARY_FINE') = ("libraryFineId" IS NOT NULL)
  AND ("source" = 'LIBRARY_FINE' OR ("yearId" IS NOT NULL AND "issuedById" IS NOT NULL))
  AND ("source" <> 'INDIVIDUAL' OR ("note" IS NOT NULL AND btrim("note") <> '')));
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_term" CHECK (("period" = 'EACH_TERM') = ("termId" IS NOT NULL));
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_cancel" CHECK (
  ("state" = 'CANCELLED') = ("cancelReason" IS NOT NULL) AND ("state" = 'CANCELLED') = ("cancelledById" IS NOT NULL)
  AND ("state" = 'CANCELLED') = ("cancelledAt" IS NOT NULL) AND ("cancelReason" IS NULL OR btrim("cancelReason") <> ''));
ALTER TABLE "FinanceCharge" ADD CONSTRAINT "FinanceCharge_waived" CHECK (
  "waivedAmount" IS NULL OR ("source" = 'LIBRARY_FINE' AND "waivedAmount" > 0 AND "waivedAmount" < "amount"));
-- FIN-07. A cancelled charge may be issued again; each library fine is its own.
CREATE UNIQUE INDEX "FinanceCharge_once" ON "FinanceCharge"("studentId", "chargeTypeId")
  WHERE "state" = 'OPEN' AND "period" = 'ONCE' AND "source" <> 'LIBRARY_FINE';
CREATE UNIQUE INDEX "FinanceCharge_each_year" ON "FinanceCharge"("studentId", "chargeTypeId", "yearId")
  WHERE "state" = 'OPEN' AND "period" = 'EACH_YEAR';
CREATE UNIQUE INDEX "FinanceCharge_each_term" ON "FinanceCharge"("studentId", "chargeTypeId", "yearId", "termId")
  WHERE "state" = 'OPEN' AND "period" = 'EACH_TERM';

CREATE FUNCTION paideon_finance_charge() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE t "FinanceChargeType"%ROWTYPE; f "LibraryFine"%ROWTYPE; fee numeric;
BEGIN
  IF TG_OP = 'INSERT' THEN
    PERFORM paideon_finance_lock(NEW."studentId");
    SELECT * INTO t FROM "FinanceChargeType" WHERE "id" = NEW."chargeTypeId" FOR SHARE;
    NEW."period" := t."period";
    NEW."fundId" := t."fundId";
    IF NEW."state" <> 'OPEN' OR NEW."waivedAmount" IS NOT NULL THEN
      PERFORM paideon_finance_refuse('FinanceCharge_fixed', 'A new charge is open');
    END IF;
    IF (NEW."source" = 'LIBRARY_FINE') <> t."system" THEN
      PERFORM paideon_finance_refuse('FinanceCharge_library_type', 'Library fine is the type of library fines and of nothing else');
    END IF;
    IF NEW."source" = 'LIBRARY_FINE' THEN
      SELECT * INTO f FROM "LibraryFine" WHERE "id" = NEW."libraryFineId";
      IF NEW."issuedById" IS NOT NULL OR NEW."amount" <> f."amount" OR NOT EXISTS (
           SELECT 1 FROM "LibraryLoan" l JOIN "Student" s ON s."personId" = l."borrowerId"
            WHERE l."id" = f."loanId" AND s."id" = NEW."studentId") THEN
        PERFORM paideon_finance_refuse('FinanceCharge_fine', 'The charge is not the one of that library fine');
      END IF;
      RETURN NEW;
    END IF;
    IF (SELECT "state" FROM "Student" WHERE "id" = NEW."studentId") IS DISTINCT FROM 'ACTIVE' THEN
      PERFORM paideon_finance_refuse('FinanceCharge_student', 'Only an Active student is charged');
    END IF;
    IF t."state" = 'RETIRED' OR (SELECT "state" FROM "FinanceFund" WHERE "id" = t."fundId") = 'RETIRED' THEN
      PERFORM paideon_finance_refuse('FinanceCharge_retired', 'The charge type or its fund is retired');
    END IF;
    IF (t."period" = 'EACH_TERM') <> (NEW."termId" IS NOT NULL) THEN
      PERFORM paideon_finance_refuse('FinanceCharge_term', 'A term charge, and no other, is for a term');
    END IF;
    IF NEW."termId" IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "Term" WHERE "id" = NEW."termId" AND "academicYearId" = NEW."yearId") THEN
      PERFORM paideon_finance_refuse('FinanceCharge_term', 'The term is not a term of that year');
    END IF;
    IF NEW."source" = 'ISSUED' THEN
      fee := paideon_finance_student_fee(NEW."studentId", NEW."chargeTypeId", NEW."yearId", NEW."termId");
      IF fee IS NULL OR fee <> NEW."amount" THEN
        PERFORM paideon_finance_refuse('FinanceCharge_schedule', 'The amount is not the one of the fee schedule');
      END IF;
    END IF;
    RETURN NEW;
  END IF;
  -- Only the state, or the waived part of a library fine, changes.
  IF NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), ARRAY['state', 'cancelReason', 'cancelledById', 'cancelledAt', 'waivedAmount']) THEN
    PERFORM paideon_finance_refuse('FinanceCharge_fixed', 'A charge is never edited');
  END IF;
  IF OLD."state" = 'CANCELLED' AND NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), ARRAY[]::text[]) THEN
    PERFORM paideon_finance_refuse('FinanceCharge_state', 'The charge is cancelled');
  END IF;
  IF OLD."state" = 'OPEN' AND NEW."state" = 'CANCELLED' THEN
    PERFORM paideon_finance_lock(NEW."studentId");
    NEW."cancelledAt" := COALESCE(NEW."cancelledAt", now());
    IF NEW."source" = 'LIBRARY_FINE' THEN
      IF NOT EXISTS (SELECT 1 FROM "LibraryFine" WHERE "id" = NEW."libraryFineId" AND "cancelledAmount" = "amount") THEN
        PERFORM paideon_finance_refuse('FinanceCharge_library_fine', 'A library fine is cancelled in the Library');
      END IF;
    ELSIF NEW."cancelledById" IS NOT DISTINCT FROM NEW."issuedById" THEN
      PERFORM paideon_finance_refuse('FinanceCharge_own', 'The person who issued a charge does not cancel it');
    END IF;
  END IF;
  IF NEW."waivedAmount" IS DISTINCT FROM OLD."waivedAmount" THEN
    IF OLD."waivedAmount" IS NOT NULL OR NOT EXISTS (
         SELECT 1 FROM "LibraryFine" WHERE "id" = NEW."libraryFineId" AND "cancelledAmount" = NEW."waivedAmount") THEN
      PERFORM paideon_finance_refuse('FinanceCharge_library_fine', 'A library fine is cancelled in the Library');
    END IF;
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceCharge_rules" BEFORE INSERT OR UPDATE ON "FinanceCharge" FOR EACH ROW EXECUTE FUNCTION paideon_finance_charge();

CREATE FUNCTION paideon_finance_charge_after() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    PERFORM paideon_finance_apply_credit(NEW."id");
  ELSIF NEW."state" <> OLD."state" OR NEW."waivedAmount" IS DISTINCT FROM OLD."waivedAmount" THEN
    PERFORM paideon_finance_settle(NEW."studentId", NEW."updatedById");
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "FinanceCharge_money" AFTER INSERT OR UPDATE ON "FinanceCharge" FOR EACH ROW EXECUTE FUNCTION paideon_finance_charge_after();

-- ───── Concessions (FIN-11 to FIN-14, FIN-35) ─────
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_values" CHECK (
  btrim("reason") <> '' AND num_nonnulls("startsInTermId", "startsInYearId") = 1);
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_decided" CHECK (
  ("state" = 'PROPOSED') = ("decidedById" IS NULL) AND ("state" = 'PROPOSED') = ("decidedAt" IS NULL)
  AND ("state" = 'DECLINED') = ("declineReason" IS NOT NULL) AND ("declineReason" IS NULL OR btrim("declineReason") <> '')
  AND ("state" = 'ENDED') = ("endedById" IS NOT NULL) AND ("state" = 'ENDED') = ("endedAt" IS NOT NULL)
  AND ("state" = 'ENDED') = ("endReason" IS NOT NULL) AND ("endReason" IS NULL OR btrim("endReason") <> '')
  AND ("state" <> 'ENDED' OR "endsOn" IS NOT NULL));
ALTER TABLE "FinanceConcession" ADD CONSTRAINT "FinanceConcession_own" CHECK ("decidedById" IS DISTINCT FROM "proposedById");

CREATE FUNCTION paideon_finance_concession() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE t "FinanceConcessionType"%ROWTYPE; starts date; moved text[];
BEGIN
  IF TG_OP = 'INSERT' THEN
    SELECT * INTO t FROM "FinanceConcessionType" WHERE "id" = NEW."typeId" FOR SHARE;
    IF t."state" = 'RETIRED' THEN
      PERFORM paideon_finance_refuse('FinanceConcession_type', 'The concession type is retired');
    END IF;
    NEW."kind" := t."kind";
    NEW."value" := t."value";
    IF NEW."state" <> 'PROPOSED' THEN
      PERFORM paideon_finance_refuse('FinanceConcession_state', 'A concession is proposed first');
    END IF;
    IF (SELECT "state" FROM "Student" WHERE "id" = NEW."studentId") IS DISTINCT FROM 'ACTIVE' THEN
      PERFORM paideon_finance_refuse('FinanceConcession_student', 'The student is not Active');
    END IF;
    SELECT COALESCE((SELECT "startDate" FROM "Term" WHERE "id" = NEW."startsInTermId"),
                    (SELECT "startDate" FROM "AcademicYear" WHERE "id" = NEW."startsInYearId")) INTO starts;
    IF NEW."endsOn" < starts THEN
      PERFORM paideon_finance_refuse('FinanceConcession_dates', 'The end is before the start');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."state" = 'PROPOSED' AND NEW."state" IN ('APPROVED', 'DECLINED') THEN
    moved := ARRAY['state', 'decidedById', 'decidedAt', 'declineReason'];
    NEW."decidedAt" := COALESCE(NEW."decidedAt", now());
    IF NEW."decidedById" IS NOT DISTINCT FROM NEW."proposedById" THEN
      PERFORM paideon_finance_refuse('FinanceConcession_own', 'Nobody approves what they proposed');
    END IF;
    PERFORM paideon_finance_lock(NEW."studentId");
  ELSIF OLD."state" = 'APPROVED' AND NEW."state" = 'ENDED' THEN
    moved := ARRAY['state', 'endsOn', 'endedById', 'endedAt', 'endReason'];
    NEW."endedAt" := COALESCE(NEW."endedAt", now());
    IF NEW."endsOn" IS NULL OR NEW."endsOn" < paideon_finance_today() OR NEW."endsOn" > OLD."endsOn" THEN
      PERFORM paideon_finance_refuse('FinanceConcession_dates', 'It ends today or later, and no later than was approved');
    END IF;
  ELSIF NEW."state" = OLD."state" THEN
    moved := ARRAY[]::text[];
  ELSE
    PERFORM paideon_finance_refuse('FinanceConcession_state', 'The concession is not in a state that allows this');
  END IF;
  IF NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), moved) THEN
    PERFORM paideon_finance_refuse('FinanceConcession_fixed', 'A concession does not change after it is proposed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceConcession_rules" BEFORE INSERT OR UPDATE ON "FinanceConcession" FOR EACH ROW EXECUTE FUNCTION paideon_finance_concession();
CREATE FUNCTION paideon_finance_concession_after() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."state" = 'PROPOSED' AND NEW."state" = 'APPROVED' THEN
    PERFORM paideon_finance_settle(NEW."studentId", NEW."decidedById");
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "FinanceConcession_money" AFTER UPDATE ON "FinanceConcession" FOR EACH ROW EXECUTE FUNCTION paideon_finance_concession_after();

CREATE FUNCTION paideon_finance_concession_charge_type() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'UPDATE' THEN
    PERFORM paideon_finance_refuse('FinanceConcessionChargeType_fixed', 'The charge types of a concession do not change');
  END IF;
  IF (SELECT "state" FROM "FinanceConcession" WHERE "id" = NEW."concessionId" FOR SHARE) <> 'PROPOSED' THEN
    PERFORM paideon_finance_refuse('FinanceConcessionChargeType_fixed', 'The concession has been decided');
  END IF;
  IF (SELECT "system" FROM "FinanceChargeType" WHERE "id" = NEW."chargeTypeId") THEN
    PERFORM paideon_finance_refuse('FinanceConcessionChargeType_library', 'A library fine has no concession');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceConcessionChargeType_rules" BEFORE INSERT OR UPDATE ON "FinanceConcessionChargeType"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_concession_charge_type();

-- ───── Receipt and expense numbers (FIN-18, FIN-28) ─────
CREATE FUNCTION paideon_finance_counter() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW."last" <> 0 THEN
      PERFORM paideon_finance_refuse('FinanceCounter_fixed', 'A counter starts at nothing');
    END IF;
  -- Moved only by the trigger that numbers a record, so no number is skipped.
  ELSIF pg_trigger_depth() < 2 OR NEW."last" <> OLD."last" + 1 OR NEW."kind" <> OLD."kind" OR NEW."schoolId" <> OLD."schoolId" THEN
    PERFORM paideon_finance_refuse('FinanceCounter_fixed', 'Numbers run without gaps');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceCounter_rules" BEFORE INSERT OR UPDATE ON "FinanceCounter" FOR EACH ROW EXECUTE FUNCTION paideon_finance_counter();

CREATE FUNCTION paideon_finance_next(p_school uuid, p_kind "FinanceCounterKind") RETURNS integer LANGUAGE plpgsql AS $$
DECLARE n integer;
BEGIN
  PERFORM paideon_finance_setup(p_school);
  UPDATE "FinanceCounter" SET "last" = "last" + 1, "updatedAt" = now()
   WHERE "schoolId" = p_school AND "kind" = p_kind RETURNING "last" INTO n;
  RETURN n;
END $$;

CREATE FUNCTION paideon_finance_receipt() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE n integer; s "FinanceSettings"%ROWTYPE;
BEGIN
  IF TG_OP = 'INSERT' THEN
    n := paideon_finance_next(NEW."schoolId", 'RECEIPT');
    SELECT * INTO s FROM "FinanceSettings" WHERE "schoolId" = NEW."schoolId";
    NEW."number" := n;
    NEW."text" := COALESCE(s."receiptPrefix", '') || lpad(n::text, GREATEST(s."receiptMinDigits", length(n::text)), '0');
    NEW."state" := 'VALID';
    RETURN NEW;
  END IF;
  IF NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), ARRAY['state'])
     OR (OLD."state" = 'CANCELLED' AND NEW."state" <> 'CANCELLED') THEN
    PERFORM paideon_finance_refuse('FinanceReceipt_fixed', 'A receipt is never edited');
  END IF;
  IF NEW."state" = 'CANCELLED' AND OLD."state" = 'VALID'
     AND NOT EXISTS (SELECT 1 FROM "FinancePayment" WHERE "receiptId" = NEW."id" AND "state" = 'CANCELLED')
     AND NOT EXISTS (SELECT 1 FROM "FinanceOtherIncome" WHERE "receiptId" = NEW."id" AND "state" = 'CANCELLED') THEN
    PERFORM paideon_finance_refuse('FinanceReceipt_fixed', 'A receipt is cancelled with its payment or income');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceReceipt_rules" BEFORE INSERT OR UPDATE ON "FinanceReceipt" FOR EACH ROW EXECUTE FUNCTION paideon_finance_receipt();
ALTER TABLE "FinanceReceipt" ADD CONSTRAINT "FinanceReceipt_number" CHECK ("number" > 0);
-- No number is used up by a receipt that stands for nothing.
CREATE FUNCTION paideon_finance_receipt_used() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF paideon_finance_school_exists(NEW."schoolId")
     AND (SELECT count(*) FROM "FinancePayment" WHERE "receiptId" = NEW."id" AND NEW."kind" = 'PAYMENT')
       + (SELECT count(*) FROM "FinanceOtherIncome" WHERE "receiptId" = NEW."id" AND NEW."kind" = 'OTHER_INCOME') <> 1 THEN
    PERFORM paideon_finance_refuse('FinanceReceipt_used', 'A receipt is for one payment or one item of other income');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "FinanceReceipt_used" AFTER INSERT ON "FinanceReceipt" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_receipt_used();

-- ───── Payments and other income (FIN-15, FIN-19, FIN-20, FIN-33, FIN-35) ─────
ALTER TABLE "FinancePayment" ADD CONSTRAINT "FinancePayment_values" CHECK ("amount" > 0 AND btrim("payerName") <> '');
ALTER TABLE "FinancePayment" ADD CONSTRAINT "FinancePayment_bank_slip" CHECK (
  ("method" = 'BANK_DEPOSIT') = ("bankSlip" IS NOT NULL) AND ("bankSlip" IS NULL OR btrim("bankSlip") <> ''));
ALTER TABLE "FinancePayment" ADD CONSTRAINT "FinancePayment_cancel" CHECK (
  ("state" = 'CANCELLED') = ("cancelReason" IS NOT NULL) AND ("state" = 'CANCELLED') = ("cancelledById" IS NOT NULL)
  AND ("state" = 'CANCELLED') = ("cancelledAt" IS NOT NULL) AND ("cancelReason" IS NULL OR btrim("cancelReason") <> ''));
ALTER TABLE "FinancePayment" ADD CONSTRAINT "FinancePayment_own" CHECK ("cancelledById" IS DISTINCT FROM "recordedById");
ALTER TABLE "FinanceOtherIncome" ADD CONSTRAINT "FinanceOtherIncome_values" CHECK ("amount" > 0 AND btrim("payerName") <> '');
ALTER TABLE "FinanceOtherIncome" ADD CONSTRAINT "FinanceOtherIncome_cancel" CHECK (
  ("state" = 'CANCELLED') = ("cancelReason" IS NOT NULL) AND ("state" = 'CANCELLED') = ("cancelledById" IS NOT NULL)
  AND ("state" = 'CANCELLED') = ("cancelledAt" IS NOT NULL) AND ("cancelReason" IS NULL OR btrim("cancelReason") <> ''));
ALTER TABLE "FinanceOtherIncome" ADD CONSTRAINT "FinanceOtherIncome_own" CHECK ("cancelledById" IS DISTINCT FROM "recordedById");

CREATE FUNCTION paideon_finance_payment() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE others numeric; returned numeric;
BEGIN
  IF TG_OP = 'INSERT' THEN
    PERFORM paideon_finance_check_month(NEW."schoolId", NEW."date", 'FinancePayment_month_closed');
    PERFORM paideon_finance_lock(NEW."studentId");
    IF NEW."date" > paideon_finance_today() THEN
      PERFORM paideon_finance_refuse('FinancePayment_date', 'A date cannot be in the future');
    END IF;
    IF NEW."state" <> 'VALID' THEN
      PERFORM paideon_finance_refuse('FinancePayment_state', 'A new payment is valid');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM "FinanceReceipt" WHERE "id" = NEW."receiptId" AND "kind" = 'PAYMENT' AND "state" = 'VALID') THEN
      PERFORM paideon_finance_refuse('FinancePayment_receipt', 'A payment has a receipt for a payment');
    END IF;
    RETURN NEW;
  END IF;
  IF NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), ARRAY['state', 'cancelReason', 'cancelledById', 'cancelledAt']) THEN
    PERFORM paideon_finance_refuse('FinancePayment_fixed', 'A payment is never edited');
  END IF;
  IF OLD."state" = 'CANCELLED' AND NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), ARRAY[]::text[]) THEN
    PERFORM paideon_finance_refuse('FinancePayment_state', 'The payment is cancelled');
  END IF;
  IF OLD."state" = 'VALID' AND NEW."state" = 'CANCELLED' THEN
    NEW."cancelledAt" := COALESCE(NEW."cancelledAt", now());
    -- The cancellation is dated today: both months must be open.
    PERFORM paideon_finance_check_month(NEW."schoolId", NEW."date", 'FinancePayment_month_closed');
    PERFORM paideon_finance_check_month(NEW."schoolId", paideon_finance_date(NEW."cancelledAt"), 'FinancePayment_month_closed');
    PERFORM paideon_finance_lock(NEW."studentId");
    SELECT COALESCE(sum("amount"), 0) INTO others FROM "FinancePayment"
     WHERE "studentId" = NEW."studentId" AND "state" = 'VALID' AND "id" <> NEW."id";
    SELECT COALESCE(sum("amount"), 0) INTO returned FROM "FinanceRefund"
     WHERE "studentId" = NEW."studentId" AND "state" = 'PAID';
    IF returned > others THEN
      PERFORM paideon_finance_refuse('FinancePayment_refunded', 'Money of this payment has been refunded');
    END IF;
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinancePayment_rules" BEFORE INSERT OR UPDATE ON "FinancePayment" FOR EACH ROW EXECUTE FUNCTION paideon_finance_payment();
CREATE FUNCTION paideon_finance_payment_cancelled() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."state" = 'VALID' AND NEW."state" = 'CANCELLED' THEN
    UPDATE "FinanceReceipt" SET "state" = 'CANCELLED', "updatedAt" = now(), "updatedById" = NEW."cancelledById"
     WHERE "id" = NEW."receiptId";
    UPDATE "LibraryFinePayment" SET "cancelledAt" = NEW."cancelledAt", "updatedAt" = now(), "updatedById" = NEW."cancelledById"
     WHERE "cancelledAt" IS NULL AND "id" IN (SELECT "libraryFinePaymentId" FROM "FinancePaymentAllocation" WHERE "paymentId" = NEW."id");
    PERFORM paideon_finance_settle(NEW."studentId", NEW."cancelledById");
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "FinancePayment_money" AFTER UPDATE ON "FinancePayment" FOR EACH ROW EXECUTE FUNCTION paideon_finance_payment_cancelled();

CREATE FUNCTION paideon_finance_other_income() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    PERFORM paideon_finance_check_month(NEW."schoolId", NEW."date", 'FinanceOtherIncome_month_closed');
    IF NEW."date" > paideon_finance_today() THEN
      PERFORM paideon_finance_refuse('FinanceOtherIncome_date', 'A date cannot be in the future');
    END IF;
    IF NEW."state" <> 'VALID' THEN
      PERFORM paideon_finance_refuse('FinanceOtherIncome_state', 'A new item is valid');
    END IF;
    IF (SELECT "state" FROM "FinanceFund" WHERE "id" = NEW."fundId") = 'RETIRED'
       OR (SELECT "state" FROM "FinanceIncomeCategory" WHERE "id" = NEW."categoryId") = 'RETIRED' THEN
      PERFORM paideon_finance_refuse('FinanceOtherIncome_retired', 'The fund or the category is retired');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM "FinanceReceipt" WHERE "id" = NEW."receiptId" AND "kind" = 'OTHER_INCOME' AND "state" = 'VALID') THEN
      PERFORM paideon_finance_refuse('FinanceOtherIncome_receipt', 'Other income has a receipt for other income');
    END IF;
    RETURN NEW;
  END IF;
  IF NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), ARRAY['state', 'cancelReason', 'cancelledById', 'cancelledAt']) THEN
    PERFORM paideon_finance_refuse('FinanceOtherIncome_fixed', 'Other income is never edited');
  END IF;
  IF OLD."state" = 'CANCELLED' AND NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), ARRAY[]::text[]) THEN
    PERFORM paideon_finance_refuse('FinanceOtherIncome_state', 'It is cancelled');
  END IF;
  IF OLD."state" = 'VALID' AND NEW."state" = 'CANCELLED' THEN
    NEW."cancelledAt" := COALESCE(NEW."cancelledAt", now());
    PERFORM paideon_finance_check_month(NEW."schoolId", NEW."date", 'FinanceOtherIncome_month_closed');
    PERFORM paideon_finance_check_month(NEW."schoolId", paideon_finance_date(NEW."cancelledAt"), 'FinanceOtherIncome_month_closed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceOtherIncome_rules" BEFORE INSERT OR UPDATE ON "FinanceOtherIncome" FOR EACH ROW EXECUTE FUNCTION paideon_finance_other_income();
CREATE FUNCTION paideon_finance_income_cancelled() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."state" = 'VALID' AND NEW."state" = 'CANCELLED' THEN
    UPDATE "FinanceReceipt" SET "state" = 'CANCELLED', "updatedAt" = now(), "updatedById" = NEW."cancelledById"
     WHERE "id" = NEW."receiptId";
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "FinanceOtherIncome_receipt" AFTER UPDATE ON "FinanceOtherIncome" FOR EACH ROW EXECUTE FUNCTION paideon_finance_income_cancelled();

-- ───── What payments paid (FIN-16, FIN-17) ─────
ALTER TABLE "FinancePaymentAllocation" ADD CONSTRAINT "FinancePaymentAllocation_amount" CHECK ("amount" > 0);
CREATE FUNCTION paideon_finance_allocation() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE p "FinancePayment"%ROWTYPE; h "FinanceCharge"%ROWTYPE; mirror uuid;
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF current_setting('paideon.finance_release', true) IS DISTINCT FROM 'on' OR OLD."releasedAt" IS NOT NULL
       OR NEW."releasedAt" IS NULL OR NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), ARRAY['releasedAt']) THEN
      PERFORM paideon_finance_refuse('FinancePaymentAllocation_fixed', 'What a payment paid is not edited');
    END IF;
    RETURN NEW;
  END IF;
  SELECT * INTO p FROM "FinancePayment" WHERE "id" = NEW."paymentId";
  PERFORM paideon_finance_lock(p."studentId");
  SELECT * INTO p FROM "FinancePayment" WHERE "id" = NEW."paymentId";
  SELECT * INTO h FROM "FinanceCharge" WHERE "id" = NEW."chargeId";
  IF NEW."releasedAt" IS NOT NULL OR p."state" <> 'VALID' OR h."state" <> 'OPEN' OR p."studentId" <> h."studentId" THEN
    PERFORM paideon_finance_refuse('FinancePaymentAllocation_charge', 'Money goes from a valid payment to an open charge of the same student');
  END IF;
  IF NEW."amount" > paideon_finance_unpaid(NEW."chargeId") THEN
    PERFORM paideon_finance_refuse('FinancePaymentAllocation_too_much', 'More than is unpaid on the charge');
  END IF;
  IF NEW."amount" > p."amount" - paideon_finance_used(p."id") - paideon_finance_refunded(p."id")
     OR NEW."amount" > paideon_finance_credit(p."studentId") THEN
    PERFORM paideon_finance_refuse('FinancePaymentAllocation_payment', 'More than is left of the payment');
  END IF;
  IF h."libraryFineId" IS NULL THEN
    IF NEW."libraryFinePaymentId" IS NOT NULL THEN
      PERFORM paideon_finance_refuse('FinancePaymentAllocation_library', 'The charge is not a library fine');
    END IF;
  ELSIF NEW."libraryFinePaymentId" IS NULL THEN
    -- The library shows the same money.
    mirror := gen_random_uuid();
    INSERT INTO "LibraryFinePayment" ("id", "schoolId", "fineId", "amount", "paidAt", "recordedById", "fromFinance", "createdById", "updatedById")
      VALUES (mirror, NEW."schoolId", h."libraryFineId", NEW."amount",
              CASE WHEN NEW."atReceipt" AND p."date" < paideon_finance_today()
                   THEN (p."date" + time '12:00') AT TIME ZONE 'Asia/Colombo' ELSE now() END,
              p."recordedById", true, NEW."createdById", NEW."createdById");
    NEW."libraryFinePaymentId" := mirror;
  ELSIF NOT EXISTS (SELECT 1 FROM "LibraryFinePayment" WHERE "id" = NEW."libraryFinePaymentId" AND "fineId" = h."libraryFineId"
                     AND "amount" = NEW."amount" AND "cancelledAt" IS NULL) THEN
    PERFORM paideon_finance_refuse('FinancePaymentAllocation_library', 'The library payment is not this money');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinancePaymentAllocation_rules" BEFORE INSERT OR UPDATE ON "FinancePaymentAllocation"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_allocation();
CREATE FUNCTION paideon_finance_allocation_released() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."libraryFinePaymentId" IS NOT NULL AND OLD."releasedAt" IS NULL AND NEW."releasedAt" IS NOT NULL THEN
    UPDATE "LibraryFinePayment" SET "cancelledAt" = now(), "updatedAt" = now(), "updatedById" = NEW."updatedById"
     WHERE "id" = NEW."libraryFinePaymentId" AND "cancelledAt" IS NULL;
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "FinancePaymentAllocation_library" AFTER UPDATE ON "FinancePaymentAllocation"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_allocation_released();

-- ───── Library fines (FIN-22) ─────
-- A fine of a student becomes a charge. A staff member has no Finance account.
CREATE FUNCTION paideon_finance_fine_made() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE student uuid; kind uuid; fund uuid; year uuid; day date := paideon_finance_today();
BEGIN
  SELECT s."id" INTO student FROM "LibraryLoan" l JOIN "Student" s ON s."personId" = l."borrowerId" WHERE l."id" = NEW."loanId";
  IF student IS NULL THEN RETURN NULL; END IF;
  PERFORM paideon_finance_setup(NEW."schoolId");
  SELECT "id", "fundId" INTO kind, fund FROM "FinanceChargeType" WHERE "schoolId" = NEW."schoolId" AND "system";
  -- The year that has begun most recently, else the first to come.
  SELECT "id" INTO year FROM "AcademicYear" WHERE "schoolId" = NEW."schoolId"
    ORDER BY ("startDate" <= day) DESC, CASE WHEN "startDate" <= day THEN day - "startDate" ELSE "startDate" - day END LIMIT 1;
  INSERT INTO "FinanceCharge" ("id", "schoolId", "studentId", "chargeTypeId", "fundId", "yearId", "period", "amount",
                               "dueDate", "source", "libraryFineId", "createdById", "updatedById")
    VALUES (gen_random_uuid(), NEW."schoolId", student, kind, fund, year, 'ONCE', NEW."amount",
            day, 'LIBRARY_FINE', NEW."id", NEW."createdById", NEW."createdById");
  RETURN NULL;
END $$;
CREATE TRIGGER "LibraryFine_finance_charge" AFTER INSERT ON "LibraryFine" FOR EACH ROW EXECUTE FUNCTION paideon_finance_fine_made();

-- Cancelling what is owed cancels the charge; after a part payment it lowers it.
CREATE FUNCTION paideon_finance_fine_cancelled() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."cancelledAmount" IS NULL AND NEW."cancelledAmount" IS NOT NULL THEN
    UPDATE "FinanceCharge" SET
        "state" = CASE WHEN NEW."cancelledAmount" = "amount" THEN 'CANCELLED'::"FinanceChargeState" ELSE "state" END,
        "cancelReason" = CASE WHEN NEW."cancelledAmount" = "amount" THEN NEW."cancelReason" END,
        "cancelledById" = CASE WHEN NEW."cancelledAmount" = "amount" THEN NEW."cancelledById" END,
        "cancelledAt" = CASE WHEN NEW."cancelledAmount" = "amount" THEN NEW."cancelledAt" END,
        "waivedAmount" = CASE WHEN NEW."cancelledAmount" < "amount" THEN NEW."cancelledAmount" END,
        "updatedAt" = now(), "updatedById" = NEW."cancelledById"
      WHERE "libraryFineId" = NEW."id" AND "state" = 'OPEN';
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "LibraryFine_finance_cancel" AFTER UPDATE ON "LibraryFine" FOR EACH ROW EXECUTE FUNCTION paideon_finance_fine_cancelled();

-- The receipt counter is taken before the fine, in the order the accounts office takes them.
CREATE FUNCTION paideon_finance_desk_order() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NOT NEW."fromFinance" THEN
    PERFORM 1 FROM "FinanceCounter" WHERE "schoolId" = NEW."schoolId" AND "kind" = 'RECEIPT' FOR NO KEY UPDATE;
  END IF;
  RETURN NEW;
END $$;
-- The name sorts before "LibraryFinePayment_rules", so this runs first.
CREATE TRIGGER "LibraryFinePayment_finance_order" BEFORE INSERT ON "LibraryFinePayment"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_desk_order();

-- Money taken at the library is a payment in Finance, with a receipt (LIB-60).
CREATE FUNCTION paideon_finance_desk_payment() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE h "FinanceCharge"%ROWTYPE; payer text; receipt uuid := gen_random_uuid(); payment uuid := gen_random_uuid();
BEGIN
  IF NEW."fromFinance" THEN RETURN NULL; END IF;
  SELECT * INTO h FROM "FinanceCharge" WHERE "libraryFineId" = NEW."fineId";
  IF NOT FOUND THEN RETURN NULL; END IF;
  SELECT x."fullName" INTO payer FROM "Student" s JOIN "Person" x ON x."id" = s."personId" WHERE s."id" = h."studentId";
  INSERT INTO "FinanceReceipt" ("id", "schoolId", "kind", "createdById", "updatedById")
    VALUES (receipt, NEW."schoolId", 'PAYMENT', NEW."recordedById", NEW."recordedById");
  INSERT INTO "FinancePayment" ("id", "schoolId", "studentId", "amount", "date", "method", "payerName", "receiptId",
                                "recordedById", "createdById", "updatedById")
    VALUES (payment, NEW."schoolId", h."studentId", NEW."amount", paideon_finance_date(NEW."paidAt"), 'CASH', payer, receipt,
            NEW."recordedById", NEW."recordedById", NEW."recordedById");
  INSERT INTO "FinancePaymentAllocation" ("id", "schoolId", "paymentId", "chargeId", "amount", "atReceipt",
                                          "libraryFinePaymentId", "createdById", "updatedById")
    VALUES (gen_random_uuid(), NEW."schoolId", payment, h."id", NEW."amount", true, NEW."id", NEW."recordedById", NEW."recordedById");
  RETURN NULL;
END $$;
CREATE TRIGGER "LibraryFinePayment_to_finance" AFTER INSERT ON "LibraryFinePayment"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_desk_payment();

-- A library payment is cancelled only when Finance has taken the money off, and
-- one that says it came from Finance must have come from there.
CREATE FUNCTION paideon_finance_library_match() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."cancelledAt" IS NOT NULL AND OLD."cancelledAt" IS NULL AND EXISTS (
       SELECT 1 FROM "FinancePaymentAllocation" a JOIN "FinancePayment" p ON p."id" = a."paymentId"
        WHERE a."libraryFinePaymentId" = NEW."id" AND a."releasedAt" IS NULL AND p."state" = 'VALID') THEN
    PERFORM paideon_finance_refuse('LibraryFinePayment_in_finance', 'The payment is cancelled in Finance');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "LibraryFinePayment_finance_match" BEFORE UPDATE ON "LibraryFinePayment"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_library_match();
CREATE FUNCTION paideon_finance_library_linked() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF NEW."fromFinance" AND paideon_finance_school_exists(NEW."schoolId")
     AND NOT EXISTS (SELECT 1 FROM "FinancePaymentAllocation" WHERE "libraryFinePaymentId" = NEW."id") THEN
    PERFORM paideon_finance_refuse('LibraryFinePayment_in_finance', 'The money is not recorded in Finance');
  END IF;
  RETURN NULL;
END $$;
CREATE CONSTRAINT TRIGGER "LibraryFinePayment_finance_linked" AFTER INSERT ON "LibraryFinePayment" DEFERRABLE INITIALLY DEFERRED
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_library_linked();

-- ───── Refunds (FIN-21, FIN-35) ─────
ALTER TABLE "FinanceRefund" ADD CONSTRAINT "FinanceRefund_values" CHECK ("amount" > 0 AND btrim("reason") <> '');
ALTER TABLE "FinanceRefund" ADD CONSTRAINT "FinanceRefund_decided" CHECK (
  ("state" IN ('APPROVED', 'PAID', 'DECLINED')) = ("decidedById" IS NOT NULL)
  AND ("state" IN ('APPROVED', 'PAID', 'DECLINED')) = ("decidedAt" IS NOT NULL)
  AND ("state" = 'DECLINED') = ("declineReason" IS NOT NULL) AND ("declineReason" IS NULL OR btrim("declineReason") <> '')
  AND ("state" = 'PAID') = ("paidOn" IS NOT NULL) AND ("state" = 'PAID') = ("paidBy" IS NOT NULL)
  AND ("state" = 'PAID' OR "reference" IS NULL));
ALTER TABLE "FinanceRefund" ADD CONSTRAINT "FinanceRefund_own" CHECK ("decidedById" IS DISTINCT FROM "proposedById");

CREATE FUNCTION paideon_finance_refund() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE p "FinancePayment"%ROWTYPE; paid_in numeric; asked numeric; moved text[];
BEGIN
  PERFORM paideon_finance_lock(NEW."studentId");
  IF NEW."paymentId" IS NOT NULL THEN
    SELECT * INTO p FROM "FinancePayment" WHERE "id" = NEW."paymentId";
  END IF;
  SELECT COALESCE(sum("amount"), 0) INTO paid_in FROM "FinancePayment" WHERE "studentId" = NEW."studentId" AND "state" = 'VALID';
  IF TG_OP = 'INSERT' THEN
    PERFORM paideon_finance_check_month(NEW."schoolId", paideon_finance_today(), 'FinanceRefund_month_closed');
    IF NEW."state" <> 'PROPOSED' THEN
      PERFORM paideon_finance_refuse('FinanceRefund_state', 'A refund is proposed first');
    END IF;
    IF NEW."paymentId" IS NOT NULL AND (p."studentId" <> NEW."studentId" OR p."state" <> 'VALID') THEN
      PERFORM paideon_finance_refuse('FinanceRefund_payment', 'Not a valid payment of the student');
    END IF;
    -- A refund not yet paid of a payment since cancelled counts for nothing.
    SELECT COALESCE(sum(r."amount"), 0) INTO asked FROM "FinanceRefund" r
      LEFT JOIN "FinancePayment" y ON y."id" = r."paymentId"
     WHERE r."studentId" = NEW."studentId"
       AND (r."state" = 'PAID' OR (r."state" IN ('PROPOSED', 'APPROVED') AND (r."paymentId" IS NULL OR y."state" = 'VALID')));
    IF asked + NEW."amount" > paid_in
       OR (NEW."paymentId" IS NOT NULL AND NEW."amount" > p."amount" - paideon_finance_promised(p."id") - paideon_finance_refunded(p."id"))
       OR (NEW."paymentId" IS NULL
           AND NEW."amount" > paideon_finance_credit(NEW."studentId") - paideon_finance_reserved(NEW."studentId")) THEN
      PERFORM paideon_finance_refuse('FinanceRefund_amount', 'More than was paid, or than the credit');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."state" = 'PROPOSED' AND NEW."state" IN ('APPROVED', 'DECLINED', 'CANCELLED') THEN
    moved := CASE WHEN NEW."state" = 'CANCELLED' THEN ARRAY['state'] ELSE ARRAY['state', 'decidedById', 'decidedAt', 'declineReason'] END;
    IF NEW."state" <> 'CANCELLED' THEN
      NEW."decidedAt" := COALESCE(NEW."decidedAt", now());
      IF NEW."decidedById" IS NOT DISTINCT FROM NEW."proposedById" THEN
        PERFORM paideon_finance_refuse('FinanceRefund_own', 'Nobody approves what they proposed');
      END IF;
    END IF;
    IF NEW."state" = 'APPROVED' AND NEW."paymentId" IS NOT NULL AND p."state" <> 'VALID' THEN
      PERFORM paideon_finance_refuse('FinanceRefund_payment', 'The payment has been cancelled');
    END IF;
    PERFORM paideon_finance_check_month(NEW."schoolId", paideon_finance_today(), 'FinanceRefund_month_closed');
  ELSIF OLD."state" = 'APPROVED' AND NEW."state" = 'PAID' THEN
    moved := ARRAY['state', 'paidOn', 'paidBy', 'reference'];
    PERFORM paideon_finance_check_month(NEW."schoolId", NEW."paidOn", 'FinanceRefund_month_closed');
    IF NEW."paidOn" > paideon_finance_today() OR NEW."paidOn" < paideon_finance_date(NEW."decidedAt") THEN
      PERFORM paideon_finance_refuse('FinanceRefund_date', 'Paid after it was approved, and not in the future');
    END IF;
    SELECT COALESCE(sum("amount"), 0) INTO asked FROM "FinanceRefund" WHERE "studentId" = NEW."studentId" AND "state" = 'PAID';
    IF asked + NEW."amount" > paid_in
       OR (NEW."paymentId" IS NOT NULL AND (p."state" <> 'VALID' OR NEW."amount" > p."amount" - paideon_finance_refunded(p."id")))
       OR (NEW."paymentId" IS NULL AND NEW."amount" > paideon_finance_credit(NEW."studentId")) THEN
      PERFORM paideon_finance_refuse('FinanceRefund_amount', 'More than was paid, or than the credit');
    END IF;
  ELSIF NEW."state" = OLD."state" THEN
    moved := ARRAY[]::text[];
  ELSE
    PERFORM paideon_finance_refuse('FinanceRefund_state', 'The refund is not in a state that allows this');
  END IF;
  IF NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), moved) THEN
    PERFORM paideon_finance_refuse('FinanceRefund_fixed', 'A refund does not change after it is proposed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceRefund_rules" BEFORE INSERT OR UPDATE ON "FinanceRefund" FOR EACH ROW EXECUTE FUNCTION paideon_finance_refund();
CREATE FUNCTION paideon_finance_refund_paid() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF OLD."state" = 'APPROVED' AND NEW."state" = 'PAID' THEN
    PERFORM paideon_finance_settle(NEW."studentId", NEW."updatedById");
  END IF;
  RETURN NULL;
END $$;
CREATE TRIGGER "FinanceRefund_money" AFTER UPDATE ON "FinanceRefund" FOR EACH ROW EXECUTE FUNCTION paideon_finance_refund_paid();

-- ───── Expenses (FIN-28 to FIN-30, FIN-33, FIN-35) ─────
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_values" CHECK ("amount" > 0 AND btrim("payee") <> '');
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_decided" CHECK (
  ("state" <> 'WAITING' OR "decidedById" IS NULL) AND ("state" <> 'DECLINED' OR "decidedById" IS NOT NULL)
  AND ("decidedById" IS NULL) = ("decidedAt" IS NULL));
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_cancel" CHECK (
  ("state" = 'CANCELLED') = ("cancelReason" IS NOT NULL) AND ("state" = 'CANCELLED') = ("cancelledById" IS NOT NULL)
  AND ("state" = 'CANCELLED') = ("cancelledAt" IS NOT NULL) AND ("cancelReason" IS NULL OR btrim("cancelReason") <> ''));
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_own" CHECK ("decidedById" IS DISTINCT FROM "recordedById");
ALTER TABLE "FinanceExpense" ADD CONSTRAINT "FinanceExpense_own_cancel" CHECK ("cancelledById" IS DISTINCT FROM "recordedById");

CREATE FUNCTION paideon_finance_expense() RETURNS trigger LANGUAGE plpgsql AS $$
DECLARE n integer; lim numeric; moved text[];
BEGIN
  IF TG_OP = 'INSERT' THEN
    PERFORM paideon_finance_check_month(NEW."schoolId", NEW."date", 'FinanceExpense_month_closed');
    IF NEW."date" > paideon_finance_today() THEN
      PERFORM paideon_finance_refuse('FinanceExpense_date', 'The date paid is not in the future');
    END IF;
    IF (SELECT "state" FROM "FinanceFund" WHERE "id" = NEW."fundId") = 'RETIRED'
       OR (SELECT "state" FROM "FinanceExpenseCategory" WHERE "id" = NEW."categoryId") = 'RETIRED' THEN
      PERFORM paideon_finance_refuse('FinanceExpense_retired', 'The fund or the category is retired');
    END IF;
    IF NEW."billId" IS NOT NULL AND NOT EXISTS (SELECT 1 FROM "StoredFile" WHERE "id" = NEW."billId"
         AND ("contentType" = 'application/pdf' OR "contentType" LIKE 'image/%')) THEN
      PERFORM paideon_finance_refuse('FinanceExpense_bill', 'The bill is a PDF or an image');
    END IF;
    n := paideon_finance_next(NEW."schoolId", 'EXPENSE');
    NEW."number" := 'EXP-' || lpad(n::text, GREATEST(5, length(n::text)), '0');
    SELECT "expenseApprovalLimit" INTO lim FROM "FinanceSettings" WHERE "schoolId" = NEW."schoolId";
    NEW."state" := CASE WHEN lim IS NULL OR NEW."amount" > lim THEN 'WAITING' ELSE 'RECORDED' END;
    IF NEW."decidedById" IS NOT NULL OR NEW."cancelledById" IS NOT NULL THEN
      PERFORM paideon_finance_refuse('FinanceExpense_state', 'A new expense is not decided');
    END IF;
    RETURN NEW;
  END IF;
  IF OLD."state" = 'WAITING' AND NEW."state" IN ('RECORDED', 'DECLINED') THEN
    moved := ARRAY['state', 'decidedById', 'decidedAt'];
    NEW."decidedAt" := COALESCE(NEW."decidedAt", now());
    IF NEW."decidedById" IS NULL OR NEW."decidedById" = NEW."recordedById" THEN
      PERFORM paideon_finance_refuse('FinanceExpense_own', 'Nobody approves what they recorded');
    END IF;
  ELSIF OLD."state" = 'RECORDED' AND NEW."state" = 'CANCELLED' THEN
    moved := ARRAY['state', 'cancelReason', 'cancelledById', 'cancelledAt'];
    NEW."cancelledAt" := COALESCE(NEW."cancelledAt", now());
    -- The cancellation is dated today: that month is open too, as for payments.
    PERFORM paideon_finance_check_month(NEW."schoolId", paideon_finance_date(NEW."cancelledAt"), 'FinanceExpense_month_closed');
  ELSIF NEW."state" = OLD."state" THEN
    moved := ARRAY[]::text[];
  ELSE
    PERFORM paideon_finance_refuse('FinanceExpense_state', 'The expense is not in a state that allows this');
  END IF;
  IF NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), moved) THEN
    PERFORM paideon_finance_refuse('FinanceExpense_fixed', 'An expense is never edited');
  END IF;
  IF NEW."state" <> OLD."state" THEN
    PERFORM paideon_finance_check_month(NEW."schoolId", NEW."date", 'FinanceExpense_month_closed');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceExpense_rules" BEFORE INSERT OR UPDATE ON "FinanceExpense" FOR EACH ROW EXECUTE FUNCTION paideon_finance_expense();

-- ───── Budgets (FIN-31) ─────
ALTER TABLE "FinanceBudget" ADD CONSTRAINT "FinanceBudget_amount" CHECK ("amount" >= 0);

-- ───── Closing a month (FIN-32 to FIN-34) ─────
ALTER TABLE "FinanceMonthClosing" ADD CONSTRAINT "FinanceMonthClosing_first_day" CHECK (EXTRACT(DAY FROM "month") = 1);
ALTER TABLE "FinanceMonthClosing" ADD CONSTRAINT "FinanceMonthClosing_reopened" CHECK (
  ("state" = 'REOPENED') = ("reopenedById" IS NOT NULL) AND ("state" = 'REOPENED') = ("reopenReason" IS NOT NULL)
  AND ("state" = 'REOPENED') = ("reopenedAt" IS NOT NULL) AND ("reopenReason" IS NULL OR btrim("reopenReason") <> ''));
CREATE FUNCTION paideon_finance_closing() RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  IF TG_OP = 'UPDATE' THEN
    IF NEW."month" <> OLD."month" OR NEW."schoolId" <> OLD."schoolId" THEN
      PERFORM paideon_finance_refuse('FinanceMonthClosing_fixed', 'The month of a record does not change');
    END IF;
    IF OLD."state" = 'CLOSED' AND NEW."state" = 'REOPENED' THEN
      NEW."reopenedAt" := COALESCE(NEW."reopenedAt", now());
      IF NOT paideon_finance_only(to_jsonb(OLD), to_jsonb(NEW), ARRAY['state', 'reopenedById', 'reopenReason', 'reopenedAt']) THEN
        PERFORM paideon_finance_refuse('FinanceMonthClosing_fixed', 'Reopening keeps who closed the month');
      END IF;
      PERFORM pg_advisory_xact_lock(paideon_finance_month_key(NEW."schoolId", NEW."month"));
      RETURN NEW;
    END IF;
    IF NOT (OLD."state" = 'REOPENED' AND NEW."state" = 'CLOSED') THEN
      PERFORM paideon_finance_refuse('FinanceMonthClosing_state', 'The month is not in a state that allows this');
    END IF;
  ELSIF NEW."state" <> 'CLOSED' THEN
    PERFORM paideon_finance_refuse('FinanceMonthClosing_state', 'A month is closed first');
  END IF;
  -- Closing, the first time or again.
  PERFORM pg_advisory_xact_lock(paideon_finance_month_key(NEW."schoolId", NEW."month"));
  IF NEW."month" > paideon_finance_today() THEN
    PERFORM paideon_finance_refuse('FinanceMonthClosing_future', 'A month that has not begun is not closed');
  END IF;
  IF EXISTS (SELECT 1 FROM "FinanceExpense" WHERE "schoolId" = NEW."schoolId" AND "state" = 'WAITING'
              AND date_trunc('month', "date")::date = NEW."month")
     OR EXISTS (SELECT 1 FROM "FinanceRefund" WHERE "schoolId" = NEW."schoolId" AND "state" = 'PROPOSED'
              AND date_trunc('month', paideon_finance_date("createdAt"))::date = NEW."month") THEN
    PERFORM paideon_finance_refuse('FinanceMonthClosing_waiting', 'Items dated in the month wait for approval');
  END IF;
  RETURN NEW;
END $$;
CREATE TRIGGER "FinanceMonthClosing_rules" BEFORE INSERT OR UPDATE ON "FinanceMonthClosing"
  FOR EACH ROW EXECUTE FUNCTION paideon_finance_closing();
