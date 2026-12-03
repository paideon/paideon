CREATE TYPE "CalendarDateKind" AS ENUM ('CLOSED','EXTRA_SCHOOL_DAY');
CREATE TABLE "SchoolCalendarSettings" (
 "id" TEXT NOT NULL,
 "schoolId" TEXT NOT NULL,
 "weeklyDays" INTEGER[] NOT NULL DEFAULT ARRAY[1,2,3,4,5],
 "updatedAt" TIMESTAMP(3) NOT NULL,
 CONSTRAINT "SchoolCalendarSettings_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "SchoolCalendarSettings_schoolId_key" ON "SchoolCalendarSettings"("schoolId");
ALTER TABLE "SchoolCalendarSettings"
ADD CONSTRAINT "SchoolCalendarSettings_schoolId_fkey"
FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE CASCADE;

CREATE TABLE "CalendarDate" (
 "id" TEXT NOT NULL,
 "schoolId" TEXT NOT NULL,
 "date" TIMESTAMP(3) NOT NULL,
 "kind" "CalendarDateKind" NOT NULL,
 "name" TEXT NOT NULL,
 "wholeSchool" BOOLEAN NOT NULL DEFAULT true,
 "grades" INTEGER[] NOT NULL,
 "classIds" TEXT[] NOT NULL,
 "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
 "updatedAt" TIMESTAMP(3) NOT NULL,
 CONSTRAINT "CalendarDate_pkey" PRIMARY KEY ("id")
);
CREATE INDEX "CalendarDate_schoolId_date_kind_idx" ON "CalendarDate"("schoolId","date","kind");
ALTER TABLE "CalendarDate"
ADD CONSTRAINT "CalendarDate_schoolId_fkey"
FOREIGN KEY ("schoolId") REFERENCES "School"("id") ON DELETE CASCADE ON UPDATE CASCADE;
