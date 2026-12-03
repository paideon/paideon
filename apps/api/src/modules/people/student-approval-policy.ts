export function approvalMissingDetails(details: {
  hasNameWithInitials: boolean;
  hasPhoto: boolean;
  hasGuardian: boolean;
  hasCurrentClass: boolean;
}) {
  const missing: string[] = [];
  if (!details.hasNameWithInitials) missing.push('name with initials');
  if (!details.hasPhoto) missing.push('photo');
  if (!details.hasGuardian) missing.push('guardian');
  if (!details.hasCurrentClass) missing.push('current class');
  return missing;
}

export function mayDecideStudentApproval(
  approverId: string,
  enteredById: string | null,
  lastEditedById: string | null,
) {
  return approverId !== enteredById && approverId !== lastEditedById;
}
