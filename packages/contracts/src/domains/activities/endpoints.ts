import type { Capability } from '../../access/capabilities.ts';
import { endpoint } from '../../shared/endpoint.ts';
import { ListQuerySchema } from '../../shared/pagination.ts';
import * as C from './clubs.ts';
import {
  ACTIVITY_LOGO_UPLOAD,
  ActivityInChargeSchema,
  SetActivityInChargeSchema,
} from './common.ts';
import * as E from './events.ts';
import * as H from './houses.ts';
import * as R from './records.ts';
import * as S from './setup.ts';

const SETTINGS: readonly Capability[] = ['activities.settings.manage'];
const HOUSE_VIEWERS: readonly Capability[] = [
  'activities.view',
  'activities.houses.place',
];
const CLUB_VIEWERS: readonly Capability[] = [
  'activities.own.use',
  'activities.view',
  'activities.clubs.manage',
  'activities.settings.manage',
];
const CLUB_STAFF: readonly Capability[] = [
  'activities.view',
  'activities.clubs.manage',
];
const CLUB_MANAGE: readonly Capability[] = ['activities.clubs.manage'];
const EVENT_VIEWERS: readonly Capability[] = [
  'activities.own.use',
  'activities.view',
  'activities.events.propose',
  'activities.events.plan',
  'activities.events.approve',
];
const EVENT_WRITERS: readonly Capability[] = [
  'activities.events.propose',
  'activities.events.plan',
];
const PLAN: readonly Capability[] = ['activities.events.plan'];
const APPROVE: readonly Capability[] = ['activities.events.approve'];
const record = ['activities.achievements.record'] as const;

export const activitiesEndpoints = {
  // Settings and options
  getActivitySettings: endpoint({
    method: 'GET',
    path: '/activities/settings',
    capabilities: SETTINGS,
    response: S.ActivitySettingsSchema,
  }),
  updateActivitySettings: endpoint({
    method: 'PATCH',
    path: '/activities/settings',
    capabilities: SETTINGS,
    body: S.UpdateActivitySettingsSchema,
    response: S.ActivitySettingsSchema,
  }),
  listActivityPointReasons: endpoint({
    method: 'GET',
    path: '/activities/point-reasons',
    capabilities: ['activities.settings.manage', 'activities.points.give'],
    query: ListQuerySchema,
    response: S.ActivityOptionListSchema,
  }),
  setActivityPointReasons: endpoint({
    method: 'PUT',
    path: '/activities/point-reasons',
    capabilities: SETTINGS,
    body: S.SetActivityOptionsSchema,
    response: S.ActivityOptionsSavedSchema,
  }),
  getActivityPointsTables: endpoint({
    method: 'GET',
    path: '/activities/points-tables',
    capabilities: ['activities.settings.manage', 'activities.events.plan'],
    response: S.ActivityPointsTableSchema,
  }),
  setActivityPointsTables: endpoint({
    method: 'PUT',
    path: '/activities/points-tables',
    capabilities: SETTINGS,
    body: S.SetActivityPointsTablesSchema,
    response: S.ActivityPointsTableSchema,
  }),
  listActivityAwardTypes: endpoint({
    method: 'GET',
    path: '/activities/award-types',
    capabilities: [
      'activities.settings.manage',
      'activities.achievements.record',
    ],
    query: ListQuerySchema,
    response: S.ActivityOptionListSchema,
  }),
  setActivityAwardTypes: endpoint({
    method: 'PUT',
    path: '/activities/award-types',
    capabilities: SETTINGS,
    body: S.SetActivityOptionsSchema,
    response: S.ActivityOptionsSavedSchema,
  }),
  listActivityPositions: endpoint({
    method: 'GET',
    path: '/activities/positions',
    capabilities: [
      'activities.settings.manage',
      'activities.positions.assign',
      'activities.view',
    ],
    query: ListQuerySchema,
    response: S.ActivityPositionListSchema,
  }),
  setActivityPositions: endpoint({
    method: 'PUT',
    path: '/activities/positions',
    capabilities: SETTINGS,
    body: S.SetActivityPositionsSchema,
    response: S.ActivityPositionSavedSchema,
  }),
  getActivityCertificateTemplate: endpoint({
    method: 'GET',
    path: '/activities/certificate-template',
    capabilities: [
      'activities.settings.manage',
      'activities.certificates.print',
    ],
    response: S.ActivityCertificateTemplateSchema,
  }),
  setActivityCertificateTemplate: endpoint({
    method: 'PUT',
    path: '/activities/certificate-template',
    capabilities: SETTINGS,
    body: S.SetActivityCertificateTemplateSchema,
    upload: ACTIVITY_LOGO_UPLOAD,
    response: S.ActivityCertificateTemplateSchema,
  }),

  // Houses
  listActivityHouses: endpoint({
    method: 'GET',
    path: '/activities/houses',
    capabilities: [
      'activities.own.use',
      'activities.view',
      'activities.settings.manage',
    ],
    query: ListQuerySchema,
    response: H.ActivityHouseListSchema,
  }),
  createActivityHouse: endpoint({
    method: 'POST',
    path: '/activities/houses',
    capabilities: SETTINGS,
    body: H.CreateActivityHouseSchema,
    upload: ACTIVITY_LOGO_UPLOAD,
    response: H.ActivityHouseSchema,
  }),
  updateActivityHouse: endpoint({
    method: 'PATCH',
    path: '/activities/houses/{houseId}',
    capabilities: SETTINGS,
    body: H.UpdateActivityHouseSchema,
    upload: ACTIVITY_LOGO_UPLOAD,
    response: H.ActivityHouseSchema,
  }),
  removeActivityHouse: endpoint({
    method: 'POST',
    path: '/activities/houses/{houseId}/remove',
    capabilities: SETTINGS,
    response: H.ActivityHouseRemovedSchema,
  }),
  setActivityHouseInCharge: endpoint({
    method: 'PUT',
    path: '/activities/houses/{houseId}/in-charge',
    capabilities: SETTINGS,
    body: SetActivityInChargeSchema,
    response: ActivityInChargeSchema,
  }),
  listActivityHouseMembers: endpoint({
    method: 'GET',
    path: '/activities/houses/{houseId}/members',
    capabilities: HOUSE_VIEWERS,
    query: ListQuerySchema,
    response: H.ActivityHouseMemberListSchema,
  }),
  listActivityHouseHistory: endpoint({
    method: 'GET',
    path: '/activities/students/{studentId}/house-history',
    capabilities: HOUSE_VIEWERS,
    query: ListQuerySchema,
    response: H.ActivityHouseHistoryListSchema,
  }),
  suggestActivityPlacements: endpoint({
    method: 'GET',
    path: '/activities/placements/suggestion',
    capabilities: ['activities.houses.place'],
    response: H.ActivityPlacementSuggestionSchema,
  }),
  setActivityPlacements: endpoint({
    method: 'PUT',
    path: '/activities/placements',
    capabilities: ['activities.houses.place'],
    body: H.SetActivityPlacementsSchema,
    response: H.ActivityPlacementsSavedSchema,
  }),
  importActivityPlacements: endpoint({
    method: 'POST',
    path: '/activities/placements/import',
    capabilities: ['activities.houses.place'],
    upload: {
      field: 'file',
      maxBytes: H.ACTIVITY_IMPORT_MAX_BYTES,
      mimeTypes: H.ACTIVITY_IMPORT_MIME_TYPES,
    },
    response: H.ActivityPlacementImportSchema,
  }),
  listActivityPointEntries: endpoint({
    method: 'GET',
    path: '/activities/house-points',
    capabilities: ['activities.view', 'activities.points.give'],
    query: H.ActivityPointQuerySchema,
    response: H.ActivityPointEntryListSchema,
  }),
  giveActivityPoints: endpoint({
    method: 'POST',
    path: '/activities/house-points',
    capabilities: ['activities.points.give'],
    body: H.GiveActivityPointsSchema,
    response: H.ActivityPointEntrySchema,
  }),
  reverseActivityPoints: endpoint({
    method: 'POST',
    path: '/activities/house-points/{entryId}/reverse',
    capabilities: ['activities.points.give'],
    response: H.ActivityPointEntrySchema,
  }),
  getActivityHouseRanking: endpoint({
    method: 'GET',
    path: '/activities/house-ranking',
    capabilities: ['activities.own.use'],
    query: H.ActivityRankingQuerySchema,
    response: H.ActivityRankingSchema,
  }),

  // Clubs
  listActivityClubs: endpoint({
    method: 'GET',
    path: '/activities/clubs',
    capabilities: CLUB_VIEWERS,
    query: C.ActivityClubQuerySchema,
    response: C.ActivityClubListSchema,
  }),
  getActivityClub: endpoint({
    method: 'GET',
    path: '/activities/clubs/{clubId}',
    capabilities: CLUB_VIEWERS,
    response: C.ActivityClubSchema,
  }),
  createActivityClub: endpoint({
    method: 'POST',
    path: '/activities/clubs',
    capabilities: SETTINGS,
    body: C.CreateActivityClubSchema,
    response: C.ActivityClubSchema,
  }),
  updateActivityClub: endpoint({
    method: 'PATCH',
    path: '/activities/clubs/{clubId}',
    capabilities: ['activities.settings.manage', 'activities.clubs.manage'],
    body: C.UpdateActivityClubSchema,
    response: C.ActivityClubSchema,
  }),
  closeActivityClub: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/close',
    capabilities: SETTINGS,
    response: C.ActivityClubSchema,
  }),
  reopenActivityClub: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/reopen',
    capabilities: SETTINGS,
    response: C.ActivityClubSchema,
  }),
  removeActivityClub: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/remove',
    capabilities: SETTINGS,
    response: null,
  }),
  setActivityClubInCharge: endpoint({
    method: 'PUT',
    path: '/activities/clubs/{clubId}/in-charge',
    capabilities: SETTINGS,
    body: SetActivityInChargeSchema,
    response: ActivityInChargeSchema,
  }),
  requestToJoinActivityClub: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/requests',
    capabilities: ['activities.own.use'],
    response: C.ActivityClubRequestSchema,
  }),
  listActivityClubRequests: endpoint({
    method: 'GET',
    path: '/activities/clubs/{clubId}/requests',
    capabilities: CLUB_MANAGE,
    query: C.ActivityClubRequestQuerySchema,
    response: C.ActivityClubRequestListSchema,
  }),
  approveActivityClubRequest: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/requests/{requestId}/approve',
    capabilities: CLUB_MANAGE,
    response: C.ActivityClubRequestSchema,
  }),
  declineActivityClubRequest: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/requests/{requestId}/decline',
    capabilities: CLUB_MANAGE,
    response: C.ActivityClubRequestSchema,
  }),
  addActivityClubMember: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/members',
    capabilities: CLUB_MANAGE,
    body: C.AddActivityClubMemberSchema,
    response: C.ActivityClubMemberSchema,
  }),
  listActivityClubMembers: endpoint({
    method: 'GET',
    path: '/activities/clubs/{clubId}/members',
    capabilities: CLUB_STAFF,
    query: C.ActivityClubMemberQuerySchema,
    response: C.ActivityClubMemberListSchema,
  }),
  endActivityClubMembership: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/members/{studentId}/end',
    capabilities: CLUB_MANAGE,
    response: C.ActivityClubMemberSchema,
  }),
  leaveActivityClub: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/leave',
    capabilities: ['activities.own.use'],
    response: C.ActivityClubMemberSchema,
  }),
  listActivitySessions: endpoint({
    method: 'GET',
    path: '/activities/clubs/{clubId}/sessions',
    capabilities: CLUB_STAFF,
    query: ListQuerySchema,
    response: C.ActivitySessionListSchema,
  }),
  createActivitySession: endpoint({
    method: 'POST',
    path: '/activities/clubs/{clubId}/sessions',
    capabilities: CLUB_MANAGE,
    body: C.CreateActivitySessionSchema,
    response: C.ActivitySessionSchema,
  }),
  updateActivitySession: endpoint({
    method: 'PATCH',
    path: '/activities/sessions/{sessionId}',
    capabilities: CLUB_MANAGE,
    body: C.UpdateActivitySessionSchema,
    response: C.ActivitySessionSchema,
  }),
  markActivityAttendance: endpoint({
    method: 'PUT',
    path: '/activities/sessions/{sessionId}/attendance',
    capabilities: CLUB_MANAGE,
    body: C.MarkActivityAttendanceSchema,
    response: C.ActivitySessionSchema,
  }),
  listActivityClubAttendance: endpoint({
    method: 'GET',
    path: '/activities/clubs/{clubId}/attendance',
    capabilities: CLUB_STAFF,
    query: ListQuerySchema,
    response: C.ActivityClubAttendanceListSchema,
  }),

  // Positions
  listActivityPositionHolders: endpoint({
    method: 'GET',
    path: '/activities/position-holders',
    capabilities: ['activities.view', 'activities.positions.assign'],
    query: C.ActivityPositionHolderQuerySchema,
    response: C.ActivityPositionHolderListSchema,
  }),
  assignActivityPosition: endpoint({
    method: 'POST',
    path: '/activities/position-holders',
    capabilities: ['activities.positions.assign'],
    body: C.AssignActivityPositionSchema,
    response: C.ActivityPositionHolderSchema,
  }),
  endActivityPosition: endpoint({
    method: 'POST',
    path: '/activities/position-holders/{holderId}/end',
    capabilities: ['activities.positions.assign'],
    response: C.ActivityPositionHolderSchema,
  }),

  // Events
  listActivityEvents: endpoint({
    method: 'GET',
    path: '/activities/events',
    capabilities: EVENT_VIEWERS,
    query: E.ActivityEventQuerySchema,
    response: E.ActivityEventListSchema,
  }),
  getActivityEvent: endpoint({
    method: 'GET',
    path: '/activities/events/{eventId}',
    capabilities: EVENT_VIEWERS,
    response: E.ActivityEventSchema,
  }),
  createActivityEvent: endpoint({
    method: 'POST',
    path: '/activities/events',
    capabilities: EVENT_WRITERS,
    body: E.CreateActivityEventSchema,
    response: E.ActivityEventSchema,
  }),
  updateActivityEvent: endpoint({
    method: 'PATCH',
    path: '/activities/events/{eventId}',
    capabilities: EVENT_WRITERS,
    body: E.UpdateActivityEventSchema,
    response: E.ActivityEventSchema,
  }),
  submitActivityEvent: endpoint({
    method: 'POST',
    path: '/activities/events/{eventId}/submit',
    capabilities: EVENT_WRITERS,
    response: E.ActivityEventSchema,
  }),
  approveActivityEvent: endpoint({
    method: 'POST',
    path: '/activities/events/{eventId}/approve',
    capabilities: APPROVE,
    query: E.ApproveActivityEventQuerySchema,
    response: E.ActivityEventApprovedSchema,
  }),
  returnActivityEvent: endpoint({
    method: 'POST',
    path: '/activities/events/{eventId}/return',
    capabilities: APPROVE,
    body: E.ReturnActivityEventSchema,
    response: E.ActivityEventSchema,
  }),
  cancelActivityEvent: endpoint({
    method: 'POST',
    path: '/activities/events/{eventId}/cancel',
    capabilities: ['activities.events.plan', 'activities.events.approve'],
    body: E.CancelActivityEventSchema,
    response: E.ActivityEventSchema,
  }),
  setActivityRegistration: endpoint({
    method: 'PUT',
    path: '/activities/events/{eventId}/registration',
    capabilities: PLAN,
    body: E.SetActivityRegistrationSchema,
    response: E.ActivityEventSchema,
  }),
  listActivityRegistrations: endpoint({
    method: 'GET',
    path: '/activities/events/{eventId}/registrations',
    capabilities: ['activities.events.plan', 'activities.view'],
    query: E.ActivityRegistrationQuerySchema,
    response: E.ActivityRegistrationListSchema,
  }),
  registerActivityEvent: endpoint({
    method: 'POST',
    path: '/activities/events/{eventId}/registrations',
    capabilities: ['activities.own.use', 'activities.events.plan'],
    body: E.RegisterActivityEventSchema,
    response: E.ActivityRegistrationSchema,
  }),
  cancelActivityRegistration: endpoint({
    method: 'POST',
    path: '/activities/events/{eventId}/registrations/{studentId}/cancel',
    capabilities: ['activities.own.use', 'activities.events.plan'],
    response: E.ActivityRegistrationSchema,
  }),
  recordActivityConsents: endpoint({
    method: 'PUT',
    path: '/activities/events/{eventId}/consents',
    capabilities: PLAN,
    body: E.RecordActivityConsentsSchema,
    response: E.ActivityConsentListSchema,
  }),
  listActivityItems: endpoint({
    method: 'GET',
    path: '/activities/events/{eventId}/items',
    capabilities: [
      'activities.own.use',
      'activities.view',
      'activities.events.plan',
    ],
    query: ListQuerySchema,
    response: E.ActivityItemListSchema,
  }),
  createActivityItem: endpoint({
    method: 'POST',
    path: '/activities/events/{eventId}/items',
    capabilities: PLAN,
    body: E.CreateActivityItemSchema,
    response: E.ActivityItemSchema,
  }),
  updateActivityItem: endpoint({
    method: 'PATCH',
    path: '/activities/items/{itemId}',
    capabilities: PLAN,
    body: E.UpdateActivityItemSchema,
    response: E.ActivityItemSchema,
  }),
  removeActivityItem: endpoint({
    method: 'POST',
    path: '/activities/items/{itemId}/remove',
    capabilities: PLAN,
    response: null,
  }),
  setActivityEntrants: endpoint({
    method: 'PUT',
    path: '/activities/items/{itemId}/entrants',
    capabilities: PLAN,
    body: E.SetActivityEntrantsSchema,
    response: E.ActivityItemSchema,
  }),
  recordActivityResults: endpoint({
    method: 'PUT',
    path: '/activities/items/{itemId}/results',
    capabilities: PLAN,
    body: E.RecordActivityResultsSchema,
    response: E.ActivityResultsSavedSchema,
  }),
  getActivityEventReport: endpoint({
    method: 'GET',
    path: '/activities/events/{eventId}/report',
    capabilities: ['activities.events.plan', 'activities.view'],
    response: E.ActivityEventReportSchema,
  }),
  setActivityEventReport: endpoint({
    method: 'PUT',
    path: '/activities/events/{eventId}/report',
    capabilities: PLAN,
    body: E.SetActivityEventReportSchema,
    response: E.ActivityEventReportSchema,
  }),

  // Recognition and records
  listActivityAchievements: endpoint({
    method: 'GET',
    path: '/activities/achievements',
    capabilities: [
      'activities.own.use',
      'activities.view',
      'activities.achievements.record',
    ],
    query: R.ActivityAchievementQuerySchema,
    response: R.ActivityAchievementListSchema,
  }),
  recordActivityAchievement: endpoint({
    method: 'POST',
    path: '/activities/achievements',
    capabilities: record,
    body: R.RecordActivityAchievementSchema,
    response: R.ActivityAchievementSchema,
  }),
  correctActivityAchievement: endpoint({
    method: 'PATCH',
    path: '/activities/achievements/{achievementId}',
    capabilities: record,
    body: R.CorrectActivityAchievementSchema,
    response: R.ActivityAchievementSchema,
  }),
  listActivityAchievementHistory: endpoint({
    method: 'GET',
    path: '/activities/achievements/{achievementId}/history',
    capabilities: ['activities.view', 'activities.achievements.record'],
    query: ListQuerySchema,
    response: R.ActivityAchievementHistorySchema,
  }),
  printActivityCertificates: endpoint({
    method: 'GET',
    path: '/activities/certificate-prints',
    capabilities: ['activities.certificates.print'],
    query: R.ActivityCertificateQuerySchema,
    response: null,
    download: true,
  }),
  getActivityRecord: endpoint({
    method: 'GET',
    path: '/activities/students/{studentId}/record',
    capabilities: ['activities.own.use', 'activities.view'],
    query: R.ActivityRecordQuerySchema,
    response: R.ActivityRecordSchema,
  }),
  printActivityRecord: endpoint({
    method: 'GET',
    path: '/activities/students/{studentId}/record/print',
    capabilities: ['activities.own.use', 'activities.view'],
    query: R.ActivityRecordQuerySchema,
    response: null,
    download: true,
  }),
} as const;
