export type FinesOnPeriod = { fromDate: Date; toDate: Date | null };
export type CalendarSchoolDate = {
  date: Date;
  kind: 'CLOSED' | 'EXTRA_SCHOOL_DAY';
  wholeSchool: boolean;
  grades: number[];
  classIds: string[];
};
export type SchoolCalendar = {
  weeklyDays: number[];
  dates: CalendarSchoolDate[];
  grade?: number;
  classId?: string | null;
};

const day = (value: Date) =>
  new Date(
    Date.UTC(value.getUTCFullYear(), value.getUTCMonth(), value.getUTCDate()),
  );

function covers(entry: CalendarSchoolDate, calendar: SchoolCalendar) {
  if (entry.wholeSchool) return true;
  if (calendar.grade !== undefined && entry.grades.includes(calendar.grade))
    return true;
  return calendar.classId != null && entry.classIds.includes(calendar.classId);
}

function isSchoolDay(date: Date, calendar: SchoolCalendar) {
  const normalized = day(date);
  const entries = calendar.dates.filter(
    (entry) =>
      day(entry.date).getTime() === normalized.getTime() &&
      covers(entry, calendar),
  );
  if (entries.some((entry) => entry.kind === 'EXTRA_SCHOOL_DAY')) return true;
  if (entries.some((entry) => entry.kind === 'CLOSED')) return false;
  const weekday = normalized.getUTCDay() || 7;
  return calendar.weeklyDays.includes(weekday);
}

export function countLateSchoolDays(
  dueDate: Date,
  endDate: Date,
  calendar: SchoolCalendar = { weeklyDays: [1, 2, 3, 4, 5], dates: [] },
) {
  const due = day(dueDate);
  const end = day(endDate);
  let count = 0;
  for (
    let date = due;
    date <= end;
    date = new Date(date.getTime() + 86400000)
  ) {
    if (date > due && isSchoolDay(date, calendar)) count++;
  }
  return count;
}

export function calculateOverdueFine(input: {
  dueDate: Date;
  endDate: Date;
  graceDays: number;
  dailyAmount: number;
  maximum: number;
  periods: FinesOnPeriod[];
  calendar?: SchoolCalendar;
}) {
  const calendar = input.calendar ?? { weeklyDays: [1, 2, 3, 4, 5], dates: [] };
  const totalLateSchoolDays = countLateSchoolDays(
    input.dueDate,
    input.endDate,
    calendar,
  );
  if (totalLateSchoolDays <= input.graceDays) {
    return { chargedSchoolDays: 0, totalLateSchoolDays, amount: 0 };
  }
  const due = day(input.dueDate);
  const end = day(input.endDate);
  let charged = 0;
  for (
    let date = due;
    date <= end;
    date = new Date(date.getTime() + 86400000)
  ) {
    if (date <= due || !isSchoolDay(date, calendar)) continue;
    if (
      input.periods.some((period) => {
        const from = day(period.fromDate);
        const to = period.toDate ? day(period.toDate) : end;
        return date >= from && date <= to;
      })
    )
      charged++;
  }
  return {
    chargedSchoolDays: charged,
    totalLateSchoolDays,
    amount: Math.min(charged * input.dailyAmount, input.maximum),
  };
}
