import {
  Controller,
  Get,
  Param,
  Patch,
  Post,
  Put,
  Query,
  UseGuards,
} from '@nestjs/common';
import { z } from 'zod';
import {
  CalendarDateInputSchema,
  WeeklySchoolDaysSchema,
  type CalendarDateInputData,
  type WeeklySchoolDaysData,
} from '@paideon/contracts';
import { JwtAuthGuard } from '../auth/guards/jwt-auth.guard';
import { CapabilityGuard } from '../access/capability.guard';
import { RequireCapability } from '../access/require-capability.decorator';
import { CurrentUser } from '../auth/decorators/current-user.decorator';
import type { JwtPayload } from '../auth/types/jwt-payload.type';
import { ZodBody, ZodQuery } from '../../common/pipes/zod-validation.pipe';
import { CalendarService } from './calendar.service';

const QuerySchema = z.object({
  from: z
    .string()
    .regex(/^\d{4}-\d{2}-\d{2}$/)
    .optional(),
  to: z
    .string()
    .regex(/^\d{4}-\d{2}-\d{2}$/)
    .optional(),
});

@Controller('calendar')
@UseGuards(JwtAuthGuard, CapabilityGuard)
export class CalendarController {
  constructor(private readonly calendar: CalendarService) {}

  @Get('school-days')
  @RequireCapability(
    'calendar.view',
    'calendar.view.all',
    'calendar.days.manage',
  )
  schoolDays(
    @CurrentUser() user: JwtPayload,
    @ZodQuery(QuerySchema) query: { from?: string; to?: string },
  ) {
    return this.calendar.schoolDays(user.schoolId, query.from, query.to);
  }

  @Put('school-days/weekly')
  @RequireCapability('calendar.days.manage')
  setWeekly(
    @CurrentUser() user: JwtPayload,
    @ZodBody(WeeklySchoolDaysSchema) dto: WeeklySchoolDaysData,
  ) {
    return this.calendar.setWeeklyDays(user.schoolId, dto);
  }

  @Post('school-days/dates')
  @RequireCapability('calendar.days.manage')
  addDate(
    @CurrentUser() user: JwtPayload,
    @ZodBody(CalendarDateInputSchema) dto: CalendarDateInputData,
  ) {
    return this.calendar.addDate(user.schoolId, dto);
  }

  @Post('school-days/dates/:id/remove')
  @RequireCapability('calendar.days.manage')
  removeDate(@CurrentUser() user: JwtPayload, @Param('id') id: string) {
    return this.calendar.removeDate(user.schoolId, id);
  }
}
