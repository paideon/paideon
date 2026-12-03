import {
  BadRequestException,
  Injectable,
  NotFoundException,
} from '@nestjs/common';
import type {
  CalendarDateInputData,
  WeeklySchoolDaysData,
} from '@paideon/contracts';
import { PrismaService } from '../prisma/prisma.service';

const dateOnly = (value: string) => new Date(`${value}T00:00:00.000Z`);

@Injectable()
export class CalendarService {
  constructor(private readonly prisma: PrismaService) {}

  async schoolDays(schoolId: string, from?: string, to?: string) {
    const settings = await this.prisma.schoolCalendarSettings.upsert({
      where: { schoolId },
      update: {},
      create: { schoolId },
    });
    const dates = await this.prisma.calendarDate.findMany({
      where: {
        schoolId,
        ...(from
          ? {
              date: {
                gte: dateOnly(from),
                ...(to ? { lte: dateOnly(to) } : {}),
              },
            }
          : {}),
        ...(!from && to ? { date: { lte: dateOnly(to) } } : {}),
      },
      orderBy: [{ date: 'asc' }, { createdAt: 'asc' }],
    });
    return {
      weeklyDays: settings.weeklyDays,
      dates: dates.map((entry) => ({
        id: entry.id,
        date: entry.date.toISOString().slice(0, 10),
        kind: entry.kind,
        name: entry.name,
        wholeSchool: entry.wholeSchool,
        grades: entry.grades,
        classIds: entry.classIds,
      })),
    };
  }

  async setWeeklyDays(schoolId: string, dto: WeeklySchoolDaysData) {
    await this.prisma.schoolCalendarSettings.upsert({
      where: { schoolId },
      update: { weeklyDays: [...new Set(dto.days)].sort() },
      create: { schoolId, weeklyDays: [...new Set(dto.days)].sort() },
    });
    return this.schoolDays(schoolId);
  }

  async addDate(schoolId: string, dto: CalendarDateInputData) {
    const date = dateOnly(dto.date);
    const existing = await this.prisma.calendarDate.findMany({
      where: { schoolId, date },
    });
    for (const entry of existing) {
      const overlap =
        dto.wholeSchool ||
        entry.wholeSchool ||
        dto.grades.some((grade) => entry.grades.includes(grade)) ||
        dto.classIds.some((classId) => entry.classIds.includes(classId));
      if (overlap)
        throw new BadRequestException({
          statusCode: 409,
          message: 'A class would be covered by two calendar date records.',
          code: 'CALENDAR_DAY_CONFLICT',
        });
    }
    await this.prisma.calendarDate.create({
      data: {
        schoolId,
        date,
        kind: dto.kind,
        name: dto.name,
        wholeSchool: dto.wholeSchool,
        grades: dto.grades,
        classIds: dto.classIds,
      },
    });
    return this.schoolDays(schoolId);
  }

  async removeDate(schoolId: string, id: string) {
    const result = await this.prisma.calendarDate.deleteMany({
      where: { id, schoolId },
    });
    if (result.count !== 1)
      throw new NotFoundException('Calendar date not found.');
  }
}
