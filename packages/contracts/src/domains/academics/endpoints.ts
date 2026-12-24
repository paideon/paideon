import { endpoint } from '../../shared/endpoint.ts';
import { ListQuerySchema } from '../../shared/pagination.ts';
import * as A from './assignments.ts';
import * as C from './common.ts';
import * as P from './progress.ts';
import * as S from './subjects.ts';
import * as T from './teaching.ts';

const LIST_READERS = [
  'academics.lists.manage',
  'academics.choices.view',
  'academics.choices.record',
  'academics.own.use',
] as const;
const CHOICE_STAFF = [
  'academics.choices.view',
  'academics.choices.record',
] as const;
const CHOICE_READERS = [
  'academics.choices.view',
  'academics.choices.record',
  'academics.own.use',
] as const;
const GROUP_READERS = [
  'academics.groups.manage',
  'academics.choices.view',
  'academics.assignments.manage',
] as const;
const SYLLABUS_READERS = [
  'academics.syllabus.view',
  'academics.syllabus.manage',
] as const;
const PLAN_READERS = [
  'academics.plans.write',
  'academics.plans.review',
] as const;
const MATERIAL_READERS = [
  'academics.own.use',
  'academics.materials.manage',
  'academics.materials.view',
] as const;
const ASSIGNMENT_READERS = [
  'academics.own.use',
  'academics.assignments.manage',
  'academics.assignments.view',
] as const;

const academicFile = {
  field: 'file',
  maxBytes: C.ACADEMICS_FILE_MAX_BYTES,
  mimeTypes: C.ACADEMICS_FILE_MIME_TYPES,
} as const;
const academicFiles = {
  ...academicFile,
  field: 'files',
  multiple: true,
} as const;

export const academicsEndpoints = {
  // Settings and subject lists
  getAcademicSettings: endpoint({
    method: 'GET',
    path: '/academics/settings',
    capabilities: [
      'academics.settings.manage',
      'academics.lists.manage',
      'academics.plans.write',
      'academics.plans.review',
    ],
    response: S.AcademicSettingsSchema,
  }),
  updateAcademicSettings: endpoint({
    method: 'PATCH',
    path: '/academics/settings',
    capabilities: ['academics.settings.manage'],
    body: S.UpdateAcademicSettingsSchema,
    response: S.AcademicSettingsSchema,
  }),
  listAcademicSubjectLists: endpoint({
    method: 'GET',
    path: '/academics/subject-lists',
    capabilities: LIST_READERS,
    query: S.AcademicSubjectListQuerySchema,
    response: S.AcademicSubjectListsSchema,
  }),
  getAcademicSubjectList: endpoint({
    method: 'GET',
    path: '/academics/subject-lists/{listId}',
    capabilities: LIST_READERS,
    response: S.AcademicSubjectListSchema,
  }),
  createAcademicSubjectList: endpoint({
    method: 'POST',
    path: '/academics/subject-lists',
    capabilities: ['academics.lists.manage'],
    body: S.CreateAcademicSubjectListSchema,
    response: S.AcademicSubjectListSchema,
  }),
  replaceAcademicSubjectList: endpoint({
    method: 'PUT',
    path: '/academics/subject-lists/{listId}',
    capabilities: ['academics.lists.manage'],
    body: S.ReplaceAcademicSubjectListSchema,
    response: S.AcademicSubjectListSchema,
  }),
  copyAcademicSubjectLists: endpoint({
    method: 'POST',
    path: '/academics/subject-lists/copies',
    capabilities: ['academics.lists.manage'],
    body: S.CopyAcademicSubjectListsSchema,
    response: S.AcademicSubjectListCopyResultSchema,
  }),

  // Subject choices
  listAcademicChoices: endpoint({
    method: 'GET',
    path: '/academics/choices',
    capabilities: CHOICE_STAFF,
    query: S.AcademicChoicesQuerySchema,
    response: S.AcademicChoicesListSchema,
  }),
  getAcademicStudentChoices: endpoint({
    method: 'GET',
    path: '/academics/students/{studentId}/choices',
    capabilities: CHOICE_READERS,
    response: S.AcademicStudentChoicesSchema,
  }),
  recordAcademicStudentChoices: endpoint({
    method: 'PUT',
    path: '/academics/students/{studentId}/choices',
    capabilities: ['academics.choices.record'],
    body: S.RecordAcademicChoicesSchema,
    response: S.AcademicChoicesResultSchema,
  }),
  listAcademicChoicePeriods: endpoint({
    method: 'GET',
    path: '/academics/choice-periods',
    capabilities: CHOICE_READERS,
    query: ListQuerySchema,
    response: S.AcademicChoicePeriodsSchema,
  }),
  openAcademicChoicePeriod: endpoint({
    method: 'POST',
    path: '/academics/choice-periods',
    capabilities: ['academics.choices.record'],
    body: S.OpenAcademicChoicePeriodSchema,
    response: S.AcademicChoicePeriodSchema,
  }),
  closeAcademicChoicePeriod: endpoint({
    method: 'POST',
    path: '/academics/choice-periods/{periodId}/close',
    capabilities: ['academics.choices.record'],
    response: S.AcademicChoicePeriodSchema,
  }),
  listAcademicChoiceSubmissions: endpoint({
    method: 'GET',
    path: '/academics/choice-periods/{periodId}/submissions',
    capabilities: CHOICE_STAFF,
    query: S.AcademicSubmissionQuerySchema,
    response: S.AcademicSubmissionsSchema,
  }),
  submitAcademicChoices: endpoint({
    method: 'POST',
    path: '/academics/choice-periods/{periodId}/submissions',
    capabilities: ['academics.own.use'],
    body: S.SubmitAcademicChoicesSchema,
    response: S.AcademicSubmitResultSchema,
  }),
  acceptAcademicChoiceSubmission: endpoint({
    method: 'POST',
    path: '/academics/choice-submissions/{submissionId}/accept',
    capabilities: ['academics.choices.record'],
    response: S.AcademicChoiceSubmissionSchema,
  }),
  returnAcademicChoiceSubmission: endpoint({
    method: 'POST',
    path: '/academics/choice-submissions/{submissionId}/return',
    capabilities: ['academics.choices.record'],
    body: S.ReturnAcademicSubmissionSchema,
    response: S.AcademicChoiceSubmissionSchema,
  }),
  withdrawAcademicChoiceSubmission: endpoint({
    method: 'POST',
    path: '/academics/choice-submissions/{submissionId}/withdraw',
    capabilities: ['academics.own.use'],
    response: S.AcademicChoiceSubmissionSchema,
  }),

  // Groups
  listAcademicGroups: endpoint({
    method: 'GET',
    path: '/academics/groups',
    capabilities: GROUP_READERS,
    query: ListQuerySchema,
    response: S.AcademicGroupsSchema,
  }),
  listAcademicGroupMembers: endpoint({
    method: 'GET',
    path: '/academics/groups/{groupId}/members',
    capabilities: GROUP_READERS,
    query: ListQuerySchema,
    response: S.AcademicGroupMembersSchema,
  }),
  listAcademicUnplacedStudents: endpoint({
    method: 'GET',
    path: '/academics/unplaced-students',
    capabilities: ['academics.groups.manage', 'academics.choices.view'],
    query: S.AcademicUnplacedQuerySchema,
    response: S.AcademicUnplacedSchema,
  }),
  placeAcademicStudents: endpoint({
    method: 'POST',
    path: '/academics/groups/{groupId}/placements',
    capabilities: ['academics.groups.manage'],
    body: S.PlaceAcademicStudentsSchema,
    response: S.AcademicPlacementResultSchema,
  }),
  endAcademicPlacements: endpoint({
    method: 'POST',
    path: '/academics/groups/{groupId}/placements/end',
    capabilities: ['academics.groups.manage'],
    body: S.EndAcademicPlacementsSchema,
    response: S.AcademicPlacementResultSchema,
  }),

  // Syllabus and coverage
  listAcademicSyllabuses: endpoint({
    method: 'GET',
    path: '/academics/syllabuses',
    capabilities: SYLLABUS_READERS,
    query: T.AcademicSyllabusQuerySchema,
    response: T.AcademicSyllabusListSchema,
  }),
  getAcademicSyllabus: endpoint({
    method: 'GET',
    path: '/academics/syllabuses/{syllabusId}',
    capabilities: SYLLABUS_READERS,
    response: T.AcademicSyllabusSchema,
  }),
  createAcademicSyllabus: endpoint({
    method: 'POST',
    path: '/academics/syllabuses',
    capabilities: ['academics.syllabus.manage'],
    body: T.CreateAcademicSyllabusSchema,
    response: T.AcademicSyllabusSchema,
  }),
  replaceAcademicSyllabusContent: endpoint({
    method: 'PUT',
    path: '/academics/syllabuses/{syllabusId}/content',
    capabilities: ['academics.syllabus.manage'],
    body: T.ReplaceAcademicSyllabusContentSchema,
    response: T.AcademicSyllabusSchema,
  }),
  listAcademicCoverage: endpoint({
    method: 'GET',
    path: '/academics/coverage',
    capabilities: ['academics.coverage.update', 'academics.coverage.view'],
    query: T.AcademicCoverageQuerySchema,
    response: T.AcademicCoverageListSchema,
  }),
  recordAcademicCoverage: endpoint({
    method: 'PUT',
    path: '/academics/coverage',
    capabilities: ['academics.coverage.update'],
    body: T.RecordAcademicCoverageSchema,
    response: T.AcademicCoverageResultSchema,
  }),

  // Lesson plans
  listAcademicLessonPlans: endpoint({
    method: 'GET',
    path: '/academics/lesson-plans',
    capabilities: PLAN_READERS,
    query: T.AcademicLessonPlanQuerySchema,
    response: T.AcademicLessonPlanListSchema,
  }),
  listAcademicMissingLessonPlans: endpoint({
    method: 'GET',
    path: '/academics/missing-lesson-plans',
    capabilities: ['academics.plans.review'],
    query: T.AcademicMissingPlanQuerySchema,
    response: T.AcademicMissingPlanListSchema,
  }),
  createAcademicLessonPlan: endpoint({
    method: 'POST',
    path: '/academics/lesson-plans',
    capabilities: ['academics.plans.write'],
    body: T.CreateAcademicLessonPlanSchema,
    response: T.AcademicLessonPlanSchema,
  }),
  updateAcademicLessonPlan: endpoint({
    method: 'PATCH',
    path: '/academics/lesson-plans/{planId}',
    capabilities: ['academics.plans.write'],
    body: T.UpdateAcademicLessonPlanSchema,
    response: T.AcademicLessonPlanSchema,
  }),
  submitAcademicLessonPlan: endpoint({
    method: 'POST',
    path: '/academics/lesson-plans/{planId}/submit',
    capabilities: ['academics.plans.write'],
    response: T.AcademicLessonPlanSchema,
  }),
  acceptAcademicLessonPlan: endpoint({
    method: 'POST',
    path: '/academics/lesson-plans/{planId}/accept',
    capabilities: ['academics.plans.review'],
    response: T.AcademicLessonPlanSchema,
  }),
  returnAcademicLessonPlan: endpoint({
    method: 'POST',
    path: '/academics/lesson-plans/{planId}/return',
    capabilities: ['academics.plans.review'],
    body: T.ReturnAcademicLessonPlanSchema,
    response: T.AcademicLessonPlanSchema,
  }),
  shareAcademicLessonPlan: endpoint({
    method: 'POST',
    path: '/academics/lesson-plans/{planId}/share',
    capabilities: ['academics.plans.write'],
    body: T.ShareAcademicLessonPlanSchema,
    response: T.AcademicLessonPlanSchema,
  }),
  copyAcademicLessonPlan: endpoint({
    method: 'POST',
    path: '/academics/lesson-plans/{planId}/copy',
    capabilities: ['academics.plans.write'],
    body: T.CopyAcademicLessonPlanSchema,
    response: T.AcademicLessonPlanSchema,
  }),
  removeAcademicLessonPlan: endpoint({
    method: 'POST',
    path: '/academics/lesson-plans/{planId}/remove',
    capabilities: ['academics.plans.write'],
    response: null,
  }),
  uploadAcademicLessonPlanFile: endpoint({
    method: 'POST',
    path: '/academics/lesson-plans/{planId}/files',
    capabilities: ['academics.plans.write'],
    upload: academicFile,
    response: T.AcademicLessonPlanSchema,
  }),
  removeAcademicLessonPlanFile: endpoint({
    method: 'POST',
    path: '/academics/lesson-plans/{planId}/files/{fileId}/remove',
    capabilities: ['academics.plans.write'],
    response: T.AcademicLessonPlanSchema,
  }),

  // Learning materials
  listAcademicMaterials: endpoint({
    method: 'GET',
    path: '/academics/materials',
    capabilities: MATERIAL_READERS,
    query: T.AcademicMaterialQuerySchema,
    response: T.AcademicMaterialListSchema,
  }),
  createAcademicMaterial: endpoint({
    method: 'POST',
    path: '/academics/materials',
    capabilities: ['academics.materials.manage'],
    body: T.CreateAcademicMaterialSchema,
    response: T.AcademicMaterialSchema,
  }),
  updateAcademicMaterial: endpoint({
    method: 'PATCH',
    path: '/academics/materials/{materialId}',
    capabilities: ['academics.materials.manage'],
    body: T.UpdateAcademicMaterialSchema,
    response: T.AcademicMaterialSchema,
  }),
  removeAcademicMaterial: endpoint({
    method: 'POST',
    path: '/academics/materials/{materialId}/remove',
    capabilities: ['academics.materials.manage'],
    response: null,
  }),
  uploadAcademicMaterialFile: endpoint({
    method: 'POST',
    path: '/academics/materials/{materialId}/files',
    capabilities: ['academics.materials.manage'],
    upload: academicFile,
    response: T.AcademicMaterialSchema,
  }),
  removeAcademicMaterialFile: endpoint({
    method: 'POST',
    path: '/academics/materials/{materialId}/files/{fileId}/remove',
    capabilities: ['academics.materials.manage'],
    response: T.AcademicMaterialSchema,
  }),
  copyAcademicMaterials: endpoint({
    method: 'POST',
    path: '/academics/materials/copies',
    capabilities: ['academics.materials.manage'],
    body: T.CopyAcademicMaterialsSchema,
    response: T.AcademicMaterialCopyResultSchema,
  }),

  // Assignments
  listAcademicAssignments: endpoint({
    method: 'GET',
    path: '/academics/assignments',
    capabilities: ASSIGNMENT_READERS,
    query: A.AcademicAssignmentQuerySchema,
    response: A.AcademicAssignmentListSchema,
  }),
  getAcademicAssignment: endpoint({
    method: 'GET',
    path: '/academics/assignments/{assignmentId}',
    capabilities: ASSIGNMENT_READERS,
    response: A.AcademicAssignmentSchema,
  }),
  getAcademicAssignmentLoad: endpoint({
    method: 'GET',
    path: '/academics/assignment-load',
    capabilities: ['academics.assignments.manage'],
    query: A.AcademicAssignmentLoadQuerySchema,
    response: A.AcademicAssignmentLoadSchema,
  }),
  createAcademicAssignment: endpoint({
    method: 'POST',
    path: '/academics/assignments',
    capabilities: ['academics.assignments.manage'],
    body: A.CreateAcademicAssignmentSchema,
    response: A.AcademicAssignmentCreatedSchema,
  }),
  updateAcademicAssignment: endpoint({
    method: 'PATCH',
    path: '/academics/assignments/{assignmentId}',
    capabilities: ['academics.assignments.manage'],
    body: A.UpdateAcademicAssignmentSchema,
    response: A.AcademicAssignmentSchema,
  }),
  withdrawAcademicAssignment: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/withdraw',
    capabilities: ['academics.assignments.manage'],
    response: A.AcademicAssignmentSchema,
  }),
  removeAcademicAssignment: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/remove',
    capabilities: ['academics.assignments.manage'],
    response: null,
  }),
  uploadAcademicAssignmentFile: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/files',
    capabilities: ['academics.assignments.manage'],
    upload: academicFile,
    response: A.AcademicAssignmentSchema,
  }),
  removeAcademicAssignmentFile: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/files/{fileId}/remove',
    capabilities: ['academics.assignments.manage'],
    response: A.AcademicAssignmentSchema,
  }),
  setAcademicWorkGroups: endpoint({
    method: 'PUT',
    path: '/academics/assignments/{assignmentId}/work-groups',
    capabilities: ['academics.assignments.manage'],
    body: A.SetAcademicWorkGroupsSchema,
    response: A.AcademicWorkGroupsSchema,
  }),
  listAcademicAssignmentStudents: endpoint({
    method: 'GET',
    path: '/academics/assignments/{assignmentId}/students',
    capabilities: [
      'academics.assignments.manage',
      'academics.assignments.view',
    ],
    query: ListQuerySchema,
    response: A.AcademicWorkListSchema,
  }),
  getAcademicStudentWork: endpoint({
    method: 'GET',
    path: '/academics/assignments/{assignmentId}/students/{studentId}',
    capabilities: ASSIGNMENT_READERS,
    response: A.AcademicStudentWorkSchema,
  }),
  handInAcademicWork: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/handins',
    capabilities: ['academics.own.use'],
    body: A.HandInAcademicWorkSchema,
    upload: academicFiles,
    response: A.AcademicStudentWorkSchema,
  }),
  recordAcademicPaperHandIn: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/students/{studentId}/paper-handin',
    capabilities: ['academics.assignments.manage'],
    body: A.RecordAcademicPaperHandInSchema,
    response: A.AcademicStudentWorkSchema,
  }),
  adjustAcademicStudentWork: endpoint({
    method: 'PUT',
    path: '/academics/assignments/{assignmentId}/students/{studentId}/adjustment',
    capabilities: ['academics.assignments.manage'],
    body: A.AdjustAcademicWorkSchema,
    response: A.AcademicStudentWorkSchema,
  }),
  markAcademicStudentWork: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/students/{studentId}/mark',
    capabilities: ['academics.assignments.manage'],
    body: A.MarkAcademicWorkSchema,
    response: A.AcademicStudentWorkSchema,
  }),
  uploadAcademicFeedbackFile: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/students/{studentId}/feedback-files',
    capabilities: ['academics.assignments.manage'],
    upload: academicFile,
    response: A.AcademicStudentWorkSchema,
  }),
  returnAcademicWork: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/return',
    capabilities: ['academics.assignments.manage'],
    body: A.ReturnAcademicWorkSchema,
    response: A.AcademicReturnResultSchema,
  }),
  askAcademicRedo: endpoint({
    method: 'POST',
    path: '/academics/assignments/{assignmentId}/students/{studentId}/redo',
    capabilities: ['academics.assignments.manage'],
    body: A.AskAcademicRedoSchema,
    response: A.AcademicStudentWorkSchema,
  }),
  printAcademicAssignmentSheet: endpoint({
    method: 'GET',
    path: '/academics/assignments/{assignmentId}/sheet',
    capabilities: ['academics.assignments.manage'],
    response: null,
    download: true,
  }),
  downloadAcademicFile: endpoint({
    method: 'GET',
    path: '/academics/files/{fileId}',
    capabilities: [
      'academics.own.use',
      'academics.assignments.manage',
      'academics.assignments.view',
      'academics.materials.manage',
      'academics.materials.view',
      'academics.plans.write',
      'academics.plans.review',
    ],
    response: null,
    download: true,
  }),

  // Progress and comments
  getAcademicStudentProgress: endpoint({
    method: 'GET',
    path: '/academics/progress/students/{studentId}',
    capabilities: ['academics.own.use', 'academics.progress.view'],
    response: P.AcademicStudentProgressSchema,
  }),
  getAcademicClassProgress: endpoint({
    method: 'GET',
    path: '/academics/progress/classes/{classId}',
    capabilities: ['academics.progress.view'],
    query: ListQuerySchema,
    response: P.AcademicClassProgressSchema,
  }),
  printAcademicProgressReport: endpoint({
    method: 'GET',
    path: '/academics/progress/report',
    capabilities: ['academics.own.use', 'academics.progress.view'],
    query: P.AcademicProgressReportQuerySchema,
    response: null,
    download: true,
  }),
  listAcademicComments: endpoint({
    method: 'GET',
    path: '/academics/comments',
    capabilities: [
      'academics.own.use',
      'academics.comments.view',
      'academics.comments.write',
    ],
    query: P.AcademicCommentQuerySchema,
    response: P.AcademicCommentListSchema,
  }),
  writeAcademicComment: endpoint({
    method: 'POST',
    path: '/academics/comments',
    capabilities: ['academics.comments.write'],
    body: P.WriteAcademicCommentSchema,
    response: P.AcademicCommentSchema,
  }),
  correctAcademicComment: endpoint({
    method: 'PATCH',
    path: '/academics/comments/{commentId}',
    capabilities: ['academics.comments.write'],
    body: P.WriteAcademicCommentSchema,
    response: P.AcademicCommentSchema,
  }),
  withdrawAcademicComment: endpoint({
    method: 'POST',
    path: '/academics/comments/{commentId}/remove',
    capabilities: ['academics.comments.write'],
    response: P.AcademicCommentSchema,
  }),
} as const;
