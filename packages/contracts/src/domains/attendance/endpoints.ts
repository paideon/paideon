import { endpoint } from '../../shared/endpoint.ts';
import { ListQuerySchema } from '../../shared/pagination.ts';
import * as M from './management.ts';
import * as R from './registers.ts';
import * as V from './reports.ts';

const SAVERS = [
  'attendance.take',
  'attendance.correct',
  'attendance.year.correct',
] as const;
const CORRECTORS = ['attendance.correct', 'attendance.year.correct'] as const;

export const attendanceEndpoints = {
  // Registers
  listAttendanceClasses: endpoint({
    method: 'GET',
    path: '/attendance/classes',
    capabilities: ['attendance.take', 'attendance.view'],
    query: R.AttendanceClassesQuerySchema,
    response: R.AttendanceClassListSchema,
  }),
  getAttendanceRegister: endpoint({
    method: 'GET',
    path: '/attendance/classes/{classId}/registers/{date}',
    capabilities: [
      'attendance.take',
      'attendance.view',
      'attendance.correct',
      'attendance.year.correct',
    ],
    response: R.AttendanceRegisterSchema,
  }),
  saveAttendanceRegister: endpoint({
    method: 'PUT',
    path: '/attendance/classes/{classId}/registers/{date}',
    capabilities: SAVERS,
    body: R.SaveAttendanceRegisterSchema,
    response: R.AttendanceSaveResultSchema,
  }),
  getAttendanceRegisterHistory: endpoint({
    method: 'GET',
    path: '/attendance/classes/{classId}/registers/{date}/history',
    capabilities: CORRECTORS,
    query: ListQuerySchema,
    response: R.AttendanceHistorySchema,
  }),

  // Correction requests
  requestAttendanceCorrections: endpoint({
    method: 'POST',
    path: '/attendance/correction-requests',
    capabilities: ['attendance.take'],
    body: R.RequestAttendanceCorrectionsSchema,
    response: R.AttendanceCorrectionsCreatedSchema,
  }),
  listAttendanceCorrections: endpoint({
    method: 'GET',
    path: '/attendance/correction-requests',
    capabilities: ['attendance.take', 'attendance.requests.decide'],
    query: ListQuerySchema,
    response: R.AttendanceCorrectionListSchema,
  }),
  approveAttendanceCorrection: endpoint({
    method: 'POST',
    path: '/attendance/correction-requests/{requestId}/approve',
    capabilities: ['attendance.requests.decide'],
    response: R.AttendanceCorrectionRequestSchema,
  }),
  rejectAttendanceCorrection: endpoint({
    method: 'POST',
    path: '/attendance/correction-requests/{requestId}/reject',
    capabilities: ['attendance.requests.decide'],
    body: R.RejectAttendanceCorrectionSchema,
    response: R.AttendanceCorrectionRequestSchema,
  }),
  withdrawAttendanceCorrection: endpoint({
    method: 'POST',
    path: '/attendance/correction-requests/{requestId}/withdraw',
    capabilities: ['attendance.take'],
    response: R.AttendanceCorrectionRequestSchema,
  }),

  // Planned excuses and relief
  listAttendancePlannedExcuses: endpoint({
    method: 'GET',
    path: '/attendance/planned-excuses',
    capabilities: ['attendance.excuse'],
    query: M.AttendancePlannedExcuseQuerySchema,
    response: M.AttendancePlannedExcuseListSchema,
  }),
  recordAttendancePlannedExcuse: endpoint({
    method: 'POST',
    path: '/attendance/planned-excuses',
    capabilities: ['attendance.excuse'],
    body: M.RecordAttendancePlannedExcuseSchema,
    response: M.AttendancePlannedExcuseSchema,
  }),
  cancelAttendancePlannedExcuse: endpoint({
    method: 'POST',
    path: '/attendance/planned-excuses/{excuseId}/cancel',
    capabilities: ['attendance.excuse'],
    response: M.AttendancePlannedExcuseSchema,
  }),
  listAttendanceReliefAssignments: endpoint({
    method: 'GET',
    path: '/attendance/relief-assignments',
    capabilities: ['attendance.relief.assign'],
    query: M.AttendanceReliefQuerySchema,
    response: M.AttendanceReliefListSchema,
  }),
  assignAttendanceRelief: endpoint({
    method: 'POST',
    path: '/attendance/relief-assignments',
    capabilities: ['attendance.relief.assign'],
    body: M.AssignAttendanceReliefSchema,
    response: M.AttendanceReliefAssignmentSchema,
  }),
  endAttendanceReliefAssignment: endpoint({
    method: 'POST',
    path: '/attendance/relief-assignments/{assignmentId}/end',
    capabilities: ['attendance.relief.assign'],
    body: M.EndAttendanceReliefSchema,
    response: M.AttendanceReliefAssignmentSchema,
  }),

  // Viewing and reports
  getMyAttendance: endpoint({
    method: 'GET',
    path: '/attendance/me',
    capabilities: ['attendance.own.view'],
    query: V.AttendanceHistoryQuerySchema,
    response: V.AttendanceStudentViewSchema,
  }),
  getStudentAttendance: endpoint({
    method: 'GET',
    path: '/attendance/students/{studentId}',
    capabilities: ['attendance.view'],
    query: V.AttendanceHistoryQuerySchema,
    response: V.AttendanceStudentViewSchema,
  }),
  getAttendanceSummaries: endpoint({
    method: 'GET',
    path: '/attendance/summaries',
    capabilities: ['attendance.summary.view', 'attendance.view'],
    query: V.AttendanceSummaryQuerySchema,
    response: V.AttendanceSummaryListSchema,
  }),
  listAttendanceFlags: endpoint({
    method: 'GET',
    path: '/attendance/flags',
    capabilities: ['attendance.view'],
    query: ListQuerySchema,
    response: V.AttendanceFlagListSchema,
  }),
  getAttendanceClassRegisterReport: endpoint({
    method: 'GET',
    path: '/attendance/reports/class-register',
    capabilities: ['attendance.view'],
    query: V.AttendanceClassRegisterQuerySchema,
    response: V.AttendanceClassRegisterReportSchema,
  }),
  getAttendanceStatistics: endpoint({
    method: 'GET',
    path: '/attendance/reports/statistics',
    capabilities: ['attendance.view'],
    query: V.AttendanceStatisticsQuerySchema,
    response: V.AttendanceStatisticsSchema,
  }),
  getAttendanceDailySummary: endpoint({
    method: 'GET',
    path: '/attendance/reports/daily-summary',
    capabilities: ['attendance.view'],
    query: V.AttendanceDailySummaryQuerySchema,
    response: V.AttendanceDailySummarySchema,
  }),
  getAttendanceLowReport: endpoint({
    method: 'GET',
    path: '/attendance/reports/low-attendance',
    capabilities: ['attendance.view'],
    query: V.AttendanceLowQuerySchema,
    response: V.AttendanceLowListSchema,
  }),
  getAttendanceMissingRegisters: endpoint({
    method: 'GET',
    path: '/attendance/reports/missing-registers',
    capabilities: ['attendance.view'],
    query: V.AttendanceMissingQuerySchema,
    response: V.AttendanceMissingListSchema,
  }),
  exportAttendanceReport: endpoint({
    method: 'GET',
    path: '/attendance/reports/export',
    capabilities: ['attendance.export'],
    query: V.AttendanceExportQuerySchema,
    response: null,
    download: true,
  }),

  // Settings
  getAttendanceSettings: endpoint({
    method: 'GET',
    path: '/attendance/settings',
    capabilities: [
      'attendance.take',
      'attendance.view',
      'attendance.settings.manage',
    ],
    response: M.AttendanceSettingsViewSchema,
  }),
  updateAttendanceSettings: endpoint({
    method: 'PATCH',
    path: '/attendance/settings',
    capabilities: ['attendance.settings.manage'],
    body: M.UpdateAttendanceSettingsSchema,
    response: M.AttendanceSettingsViewSchema,
  }),
};
