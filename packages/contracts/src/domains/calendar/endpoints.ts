import { endpoint } from '../../shared/endpoint.ts';
import { ListQuerySchema } from '../../shared/pagination.ts';
import * as D from './days.ts';
import * as E from './entries.ts';

const ANY_VIEWER = [
  'calendar.view',
  'calendar.view.all',
  'calendar.draft',
  'calendar.publish',
] as const;
const WRITERS = ['calendar.draft', 'calendar.publish'] as const;
const DAY_VIEWERS = [
  'calendar.view',
  'calendar.view.all',
  'calendar.days.manage',
] as const;

export const calendarEndpoints = {
  // Viewing
  listCalendarItems: endpoint({
    method: 'GET',
    path: '/calendar/entries',
    capabilities: ANY_VIEWER,
    query: E.CalendarViewQuerySchema,
    response: E.CalendarViewSchema,
  }),
  getCalendarEntry: endpoint({
    method: 'GET',
    path: '/calendar/entries/{entryId}',
    capabilities: ANY_VIEWER,
    response: E.CalendarEntrySchema,
  }),
  getCalendarUpcoming: endpoint({
    method: 'GET',
    path: '/calendar/upcoming',
    capabilities: ['calendar.view'],
    response: E.CalendarUpcomingSchema,
  }),
  printCalendar: endpoint({
    method: 'GET',
    path: '/calendar/print',
    capabilities: ['calendar.view', 'calendar.view.all'],
    query: E.CalendarPrintQuerySchema,
    response: null,
    download: true,
  }),
  getCalendarLink: endpoint({
    method: 'GET',
    path: '/calendar/link',
    capabilities: ['calendar.view'],
    response: E.CalendarLinkStatusSchema,
  }),
  createCalendarLink: endpoint({
    method: 'POST',
    path: '/calendar/link',
    capabilities: ['calendar.view'],
    response: E.CalendarNewLinkSchema,
  }),
  turnOffCalendarLink: endpoint({
    method: 'POST',
    path: '/calendar/link/turn-off',
    capabilities: ['calendar.view'],
    response: E.CalendarLinkStatusSchema,
  }),
  getCalendarFeed: endpoint({
    method: 'GET',
    path: '/calendar/feeds/{secret}',
    capabilities: [],
    open: true,
    response: null,
    download: true,
  }),

  // Entries
  createCalendarEntry: endpoint({
    method: 'POST',
    path: '/calendar/entries',
    capabilities: WRITERS,
    body: E.CreateCalendarEntrySchema,
    response: E.CalendarEntrySaveResultSchema,
  }),
  updateCalendarEntry: endpoint({
    method: 'PATCH',
    path: '/calendar/entries/{entryId}',
    capabilities: WRITERS,
    body: E.UpdateCalendarEntrySchema,
    response: E.CalendarEntrySaveResultSchema,
  }),
  submitCalendarEntry: endpoint({
    method: 'POST',
    path: '/calendar/entries/{entryId}/submit',
    capabilities: ['calendar.draft'],
    response: E.CalendarEntrySchema,
  }),
  listCalendarApprovals: endpoint({
    method: 'GET',
    path: '/calendar/approvals',
    capabilities: ['calendar.publish'],
    query: ListQuerySchema,
    response: E.CalendarEntryApprovalListSchema,
  }),
  publishCalendarEntry: endpoint({
    method: 'POST',
    path: '/calendar/entries/{entryId}/publish',
    capabilities: ['calendar.publish'],
    body: E.PublishCalendarEntrySchema,
    response: E.CalendarEntrySchema,
  }),
  returnCalendarEntry: endpoint({
    method: 'POST',
    path: '/calendar/entries/{entryId}/return',
    capabilities: ['calendar.publish'],
    body: E.ReturnCalendarEntrySchema,
    response: E.CalendarEntrySchema,
  }),
  cancelCalendarEntry: endpoint({
    method: 'POST',
    path: '/calendar/entries/{entryId}/cancel',
    capabilities: ['calendar.publish'],
    response: E.CalendarEntrySchema,
  }),
  deleteCalendarEntry: endpoint({
    method: 'POST',
    path: '/calendar/entries/{entryId}/delete',
    capabilities: WRITERS,
    response: null,
  }),
  updateCalendarOccurrence: endpoint({
    method: 'PATCH',
    path: '/calendar/entries/{entryId}/occurrences/{date}',
    capabilities: ['calendar.publish'],
    body: E.UpdateCalendarOccurrenceSchema,
    response: E.CalendarEntrySchema,
  }),
  cancelCalendarOccurrence: endpoint({
    method: 'POST',
    path: '/calendar/entries/{entryId}/occurrences/{date}/cancel',
    capabilities: ['calendar.publish'],
    response: E.CalendarEntrySchema,
  }),
  findCalendarClashes: endpoint({
    method: 'POST',
    path: '/calendar/entries/clashes',
    capabilities: WRITERS,
    body: E.CalendarClashCheckSchema,
    response: E.CalendarClashListSchema,
  }),
  addCalendarEntryFile: endpoint({
    method: 'POST',
    path: '/calendar/entries/{entryId}/files',
    capabilities: WRITERS,
    upload: {
      field: 'file',
      maxBytes: E.CALENDAR_FILE_MAX_BYTES,
      mimeTypes: E.CALENDAR_FILE_MIME_TYPES,
    },
    response: E.CalendarEntrySchema,
  }),
  downloadCalendarEntryFile: endpoint({
    method: 'GET',
    path: '/calendar/entries/{entryId}/files/{fileId}',
    capabilities: ANY_VIEWER,
    response: null,
    download: true,
  }),
  removeCalendarEntryFile: endpoint({
    method: 'POST',
    path: '/calendar/entries/{entryId}/files/{fileId}/remove',
    capabilities: WRITERS,
    response: E.CalendarEntrySchema,
  }),
  copyCalendarEntries: endpoint({
    method: 'POST',
    path: '/calendar/copies',
    capabilities: WRITERS,
    body: E.CopyCalendarEntriesSchema,
    response: E.CalendarEntryCopyResultSchema,
  }),

  // School days
  getCalendarSchoolDays: endpoint({
    method: 'GET',
    path: '/calendar/school-days',
    capabilities: DAY_VIEWERS,
    query: D.CalendarSchoolDaysQuerySchema,
    response: D.CalendarSchoolDaysSchema,
  }),
  setCalendarWeeklyDays: endpoint({
    method: 'PUT',
    path: '/calendar/school-days/weekly',
    capabilities: ['calendar.days.manage'],
    body: D.SetCalendarWeeklyDaysSchema,
    response: D.CalendarWeeklyDaysSchema,
  }),
  addCalendarDate: endpoint({
    method: 'POST',
    path: '/calendar/school-days/dates',
    capabilities: ['calendar.days.manage'],
    body: D.AddCalendarDateSchema,
    response: D.CalendarDateResultSchema,
  }),
  removeCalendarDate: endpoint({
    method: 'POST',
    path: '/calendar/school-days/dates/{dateId}/remove',
    capabilities: ['calendar.days.manage'],
    body: D.RemoveCalendarDateSchema,
    response: D.CalendarDateResultSchema,
  }),
  listCalendarNationalHolidays: endpoint({
    method: 'GET',
    path: '/calendar/national-holidays',
    capabilities: ['calendar.days.manage'],
    query: D.CalendarNationalHolidayQuerySchema,
    response: D.CalendarNationalHolidaysSchema,
  }),
  decideCalendarNationalHolidays: endpoint({
    method: 'POST',
    path: '/calendar/national-holidays/decisions',
    capabilities: ['calendar.days.manage'],
    body: D.DecideCalendarNationalHolidaysSchema,
    response: D.CalendarNationalHolidayDecisionResultSchema,
  }),

  // Categories
  listCalendarCategories: endpoint({
    method: 'GET',
    path: '/calendar/categories',
    capabilities: [
      'calendar.view',
      'calendar.view.all',
      'calendar.draft',
      'calendar.publish',
      'calendar.settings.manage',
    ],
    query: D.CalendarCategoryQuerySchema,
    response: D.CalendarCategoryListSchema,
  }),
  createCalendarCategory: endpoint({
    method: 'POST',
    path: '/calendar/categories',
    capabilities: ['calendar.settings.manage'],
    body: D.CreateCalendarCategorySchema,
    response: D.CalendarCategorySchema,
  }),
  updateCalendarCategory: endpoint({
    method: 'PATCH',
    path: '/calendar/categories/{categoryId}',
    capabilities: ['calendar.settings.manage'],
    body: D.UpdateCalendarCategorySchema,
    response: D.CalendarCategorySchema,
  }),
} as const;
