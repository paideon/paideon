import { calculateOverdueFine } from './library-fines';

describe('library fine calculation', () => {
  it('counts a grace period in school days', () => {
    expect(
      calculateOverdueFine({
        dueDate: new Date('2026-12-04T00:00:00Z'),
        endDate: new Date('2026-12-10T00:00:00Z'),
        graceDays: 4,
        dailyAmount: 10,
        maximum: 100,
        periods: [{ fromDate: new Date('2026-12-01T00:00:00Z'), toDate: null }],
      }).amount,
    ).toBe(0);
  });

  it('uses closed and extra school dates', () => {
    expect(
      calculateOverdueFine({
        dueDate: new Date('2026-12-04T00:00:00Z'),
        endDate: new Date('2026-12-10T00:00:00Z'),
        graceDays: 0,
        dailyAmount: 10,
        maximum: 100,
        periods: [{ fromDate: new Date('2026-12-01T00:00:00Z'), toDate: null }],
        calendar: {
          weeklyDays: [1, 2, 3, 4, 5],
          dates: [
            {
              date: new Date('2026-12-07T00:00:00Z'),
              kind: 'CLOSED',
              wholeSchool: true,
              grades: [],
              classIds: [],
            },
          ],
        },
      }),
    ).toEqual({ chargedSchoolDays: 3, totalLateSchoolDays: 3, amount: 30 });
  });
});
