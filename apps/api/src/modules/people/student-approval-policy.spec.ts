import {
  approvalMissingDetails,
  mayDecideStudentApproval,
} from './student-approval-policy';

describe('student approval policy', () => {
  it('lists incomplete approval details', () => {
    expect(
      approvalMissingDetails({
        hasNameWithInitials: true,
        hasPhoto: false,
        hasGuardian: true,
        hasCurrentClass: false,
      }),
    ).toEqual(['photo', 'current class']);
  });

  it('prevents creator and editor from deciding', () => {
    expect(mayDecideStudentApproval('user-1', 'user-1', null)).toBe(false);
    expect(mayDecideStudentApproval('user-1', null, 'user-1')).toBe(false);
    expect(mayDecideStudentApproval('user-1', null, null)).toBe(true);
  });
});
