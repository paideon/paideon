# Paideon Feature Backlog

This backlog is derived from the product notes in `../SMS/05 Modules/`. Those notes are the source of truth; this file is a delivery tracker, not a replacement specification.

All feature work starts unchecked. The previous workspace test, lint, typecheck, and build runs passed, but that does not verify each feature. Module code status below is an initial source inventory only.

Primary references: [module index](../SMS/05%20Modules/Modules.md), [product access rules](../SMS/01%20Product/Access.md), and [API conventions](../SMS/02%20Architecture/API%20conventions.md).

## How to use this backlog

- Keep each feature linked to its source note and cited rule IDs.
- For a detailed feature note, use its stated purpose, prerequisites, steps, access capability, rules, and refusal cases as acceptance criteria.
- Mark a feature complete only after its success and refusal cases pass focused tests and end-to-end verification.
- Where only a module summary exists, write the missing feature-level specification before implementing it. Do not guess unresolved product behavior.
- Add future agreed features under [Upcoming features](#upcoming-features), with acceptance criteria and dependencies before implementation.

## Cross-cutting acceptance gates

- [ ] School endpoints derive the school from its address and the signed-in account; platform-admin school access uses the explicit school route and required capability. Never trust a school ID from a request body or query.
- [ ] Every protected action checks its capability and scope; insufficient access is refused without unintended changes.
- [ ] Changes that require accountability write the actor and time to the activity log.
- [ ] Requests and responses follow shared contracts, validation, date, pagination, and error conventions.
- [ ] Create/return/renew/reserve/payment workflows that require idempotency safely handle repeated requests.
- [ ] Portal flows handle loading, empty, validation, permission-denied, and error states on desktop and phone layouts.

## Detailed feature notes

### Academics — 20 feature notes

**Initial code inventory:** No dedicated API or portal module found in the initial code inventory.

#### [Change academic settings](../SMS/05%20Modules/Academics/Features/Change%20academic%20settings.md)

**Goal:** Set whether subjects outside the stream and weekly lesson plans are allowed or required.

**Who:** School administrators. Capability: academics.settings.manage. See Academics access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-03, ACA-15.
- [ ] **Refusal:** Reject these documented cases: No feature-specific refusal case is listed; verify standard validation and authorization failures.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Extend or excuse work](../SMS/05%20Modules/Academics/Features/Extend%20or%20excuse%20work.md)

**Goal:** Be fair to students who need more time or cannot do the work.

**Who:** Teachers. Capability: academics.assignments.manage. See Academics access.

**Preconditions:** The assignment is released.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-23.
- [ ] **Refusal:** Reject these documented cases: The student is not in the assignment.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Follow an assignment](../SMS/05%20Modules/Academics/Features/Follow%20an%20assignment.md)

**Goal:** See who has handed in work.

**Who:** Teachers see their own with academics.assignments.manage. Coordinators, section heads and leaders see with academics.assignments.view. See Academics access.

**Preconditions:** The assignment is released.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-23.
- [ ] **Refusal:** Reject these documented cases: The class is outside your scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Hand in work](../SMS/05%20Modules/Academics/Features/Hand%20in%20work.md)

**Goal:** Give your work to the teacher online.

**Who:** Students who have an account. Capability: academics.own.use. See Academics access.

**Preconditions:** The assignment is released to you, is handed in online, and you have not left.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-20, ACA-21, ACA-23, ACA-25, ACA-32.
- [ ] **Refusal:** Reject these documented cases: The assignment is not handed in online; It is past the due time and late work is not allowed; The file type or size is not allowed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Maintain a syllabus](../SMS/05%20Modules/Academics/Features/Maintain%20a%20syllabus.md)

**Goal:** Keep what is taught in each subject and grade.

**Who:** Subject coordinators and people given the permission. Capability: academics.syllabus.manage. See Academics access.

**Preconditions:** The subject and grade exist.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-11, ACA-12.
- [ ] **Refusal:** Reject these documented cases: The syllabus already exists; A topic with coverage or plans is removed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Mark and return work](../SMS/05%20Modules/Academics/Features/Mark%20and%20return%20work.md)

**Goal:** Give feedback and release it to students.

**Who:** Teachers. Capability: academics.assignments.manage. See Academics access.

**Preconditions:** Work has been handed in, or marks are to be recorded.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-21, ACA-22, ACA-26, ACA-31.
- [ ] **Refusal:** Reject these documented cases: The mark is above the maximum, or there is no maximum; The work cannot be returned or redone in its state.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Place students in groups](../SMS/05%20Modules/Academics/Features/Place%20students%20in%20groups.md)

**Goal:** Say which students attend which group of a split lesson.

**Who:** Section heads and office staff. Capability: academics.groups.manage. See Academics access.

**Preconditions:** The timetable has a split with groups.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-10.
- [ ] **Refusal:** Reject these documented cases: The group does not take the student's class; The student is already in another group of the split.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Print a progress report](../SMS/05%20Modules/Academics/Features/Print%20a%20progress%20report.md)

**Goal:** Produce a printable summary of progress.

**Who:** Students print their own with academics.own.use. Others use academics.progress.view. See Academics access.

**Preconditions:** The student or class is in your scope.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-29.
- [ ] **Refusal:** Reject these documented cases: The student or class is outside your scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Record subject choices](../SMS/05%20Modules/Academics/Features/Record%20subject%20choices.md)

**Goal:** Record which subjects a student takes.

**Who:** Class teachers, section heads and office staff. Capability: academics.choices.record. See Academics access.

**Preconditions:** The student has a class, and the class's list exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-02, ACA-03, ACA-04, ACA-05, ACA-06, ACA-09.
- [ ] **Refusal:** Reject these documented cases: The choice breaks a blocked pair or passes a group's most; The subject is not on the student's list; The places are full and you did not confirm.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Record syllabus coverage](../SMS/05%20Modules/Academics/Features/Record%20syllabus%20coverage.md)

**Goal:** Show how far each class or group has got.

**Who:** Teachers of the subject. Capability: academics.coverage.update. Others see it with academics.coverage.view. See Academics access.

**Preconditions:** A syllabus exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-11, ACA-13.
- [ ] **Refusal:** Reject these documented cases: The topic is not in a syllabus for the class's subject.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Record work handed in on paper](../SMS/05%20Modules/Academics/Features/Record%20work%20handed%20in%20on%20paper.md)

**Goal:** Keep track of work that was not handed in online.

**Who:** Teachers. Capability: academics.assignments.manage. See Academics access.

**Preconditions:** The assignment is set.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-19, ACA-23.
- [ ] **Refusal:** Reject these documented cases: You do not teach the subject there.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Review lesson plans](../SMS/05%20Modules/Academics/Features/Review%20lesson%20plans.md)

**Goal:** Check that teachers have planned their weeks.

**Who:** Subject coordinators, and section heads where there is no coordinator. Capability: academics.plans.review. See Academics access.

**Preconditions:** Review is required, or a teacher has sent a plan.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-15, ACA-31.
- [ ] **Refusal:** Reject these documented cases: You wrote the plan; The plan is not waiting.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Run a choice period](../SMS/05%20Modules/Academics/Features/Run%20a%20choice%20period.md)

**Goal:** Let students choose their subjects within dates.

**Who:** Class teachers, section heads and office staff. Capability: academics.choices.record. See Academics access.

**Preconditions:** The subject list of the grade exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-06, ACA-07, ACA-31.
- [ ] **Refusal:** Reject these documented cases: The period is closed; A submission is not waiting.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Set an assignment](../SMS/05%20Modules/Academics/Features/Set%20an%20assignment.md)

**Goal:** Give classes homework or a task.

**Who:** Teachers. Capability: academics.assignments.manage. See Academics access.

**Preconditions:** You teach the subject to the class or group.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-17, ACA-18, ACA-21, ACA-24.
- [ ] **Refusal:** Reject these documented cases: You do not teach the subject there; The assignment is for a past academic year; Work has been handed in or marked, so it cannot be deleted.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Set up subject lists](../SMS/05%20Modules/Academics/Features/Set%20up%20subject%20lists.md)

**Goal:** Say which subjects each grade and stream studies, and which are chosen.

**Who:** School administrators. Capability: academics.lists.manage. See Academics access.

**Preconditions:** The grades, streams and subjects are set up in Administration.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-01, ACA-02, ACA-06, ACA-09.
- [ ] **Refusal:** Reject these documented cases: A subject is not offered by the grade; A group's least is above its most.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Share learning materials](../SMS/05%20Modules/Academics/Features/Share%20learning%20materials.md)

**Goal:** Give classes files and links for a subject.

**Who:** Teachers. Capability: academics.materials.manage. Students use academics.own.use, and coordinators and leaders academics.materials.view. See Academics access.

**Preconditions:** You teach the subject to the class or group.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-16.
- [ ] **Refusal:** Reject these documented cases: You do not teach the subject there.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Submit your subject choices](../SMS/05%20Modules/Academics/Features/Submit%20your%20subject%20choices.md)

**Goal:** Choose your own subjects when a choice period is open.

**Who:** Students who have an account. Capability: academics.own.use. See Academics access.

**Preconditions:** A choice period is open for your grade and you have not left.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-03, ACA-06, ACA-07, ACA-32.
- [ ] **Refusal:** Reject these documented cases: The subject is full; The period is closed; You have left.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View academic progress](../SMS/05%20Modules/Academics/Features/View%20academic%20progress.md)

**Goal:** See how a student is doing in each subject.

**Who:** Students see their own with academics.own.use. Teachers and leaders use academics.progress.view. See Academics access.

**Preconditions:** The student has a class.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-27, ACA-28.
- [ ] **Refusal:** Reject these documented cases: The student or class is outside your scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Write academic comments](../SMS/05%20Modules/Academics/Features/Write%20academic%20comments.md)

**Goal:** Note how a student is getting on.

**Who:** Teachers of the student. Capability: academics.comments.write. Others read with academics.comments.view. See Academics access.

**Preconditions:** You are the class teacher or a subject teacher of the student.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-28.
- [ ] **Refusal:** Reject these documented cases: You are not a teacher of the student; You try to change another person's comment.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Write lesson plans](../SMS/05%20Modules/Academics/Features/Write%20lesson%20plans.md)

**Goal:** Plan lessons and share the plans.

**Who:** Teachers. Capability: academics.plans.write. See Academics access.

**Preconditions:** You teach the subject to the class or group.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ACA-14, ACA-15.
- [ ] **Refusal:** Reject these documented cases: The plan is not a draft or returned; You do not teach the subject there.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

### Administration — 23 feature notes

**Initial code inventory:** Partial foundations exist in school, access, and auth code; feature coverage is unverified.

#### [Activate an account](../SMS/05%20Modules/Administration/Features/Activate%20an%20account.md)

**Goal:** Set the first password.

**Who:** The owner of the account, using their school email. See Administration access.

**Preconditions:** The account has been created.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-17, ADM-18, ADM-19, ADM-20.
- [ ] **Refusal:** Reject these documented cases: The link has been used or has expired; The password is not allowed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Change your password](../SMS/05%20Modules/Administration/Features/Change%20your%20password.md)

**Goal:** Replace your password while signed in.

**Who:** Every signed-in person. Capability: admin.account.own. See Administration access.

**Preconditions:** The person is signed in.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-20, ADM-23.
- [ ] **Refusal:** Reject these documented cases: The present password is wrong; The new password is not allowed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Create a school](../SMS/05%20Modules/Administration/Features/Create%20a%20school.md)

**Goal:** Add a school to the platform.

**Who:** A platform admin. Capability: platform.school.create. See Administration access.

**Preconditions:** The school has contacted Paideon.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-01, ADM-03, ADM-04, ADM-11, ADM-17, ADM-21.
- [ ] **Refusal:** Reject these documented cases: The code is not allowed or is already used; There are not two administrators with complete records and different school emails.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Delete school data](../SMS/05%20Modules/Administration/Features/Delete%20school%20data.md)

**Goal:** Permanently delete the data of a school that has left.

**Who:** A platform admin. Capability: platform.school.delete. See Administration access.

**Preconditions:** The school has asked in writing, has received its export and is suspended.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-10, ADM-33.
- [ ] **Refusal:** Reject these documented cases: The school is not suspended or has no finished export; 30 days have not passed; The code entered does not match.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Export school data](../SMS/05%20Modules/Administration/Features/Export%20school%20data.md)

**Goal:** Give a school a full copy of its data.

**Who:** A platform admin. Capability: platform.school.export. See Administration access.

**Preconditions:** The school has asked for its data.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-07, ADM-10.
- [ ] **Refusal:** Reject these documented cases: The caller is not a platform admin.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Give and remove access](../SMS/05%20Modules/Administration/Features/Give%20and%20remove%20access.md)

**Goal:** Decide what a person can do and where.

**Who:** School administrators. Capability: admin.access.manage. See Administration access.

**Preconditions:** The person has an Active record.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-21, ADM-25, ADM-27.
- [ ] **Refusal:** Reject these documented cases: The person is the administrator themselves; The change would leave the school without an administrator; The grant needs a school email and the person has none.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Maintain national holiday lists](../SMS/05%20Modules/Administration/Features/Maintain%20national%20holiday%20lists.md)

**Goal:** Give every school the public holidays of a year without each one typing them.

**Who:** A platform admin. Capability: platform.holidays.manage. See Administration access.

**Preconditions:** The dates have been officially announced.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-34.
- [ ] **Refusal:** Reject these documented cases: A holiday's date is outside the year.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Manage accounts](../SMS/05%20Modules/Administration/Features/Manage%20accounts.md)

**Goal:** Help people with their accounts and stop access when needed.

**Who:** School administrators. Capability: admin.accounts.view, admin.accounts.manage. See Administration access.

**Preconditions:** The account exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-08, ADM-22, ADM-24, ADM-25.
- [ ] **Refusal:** Reject these documented cases: The account is the last administrator's and is being suspended; The administrator is suspending their own account or resetting their own two-factor sign-in; The suspension came from leaving. It is lifted only by undoing the leaving or approving a return.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Manage platform admins](../SMS/05%20Modules/Administration/Features/Manage%20platform%20admins.md)

**Goal:** Control who can run the platform.

**Who:** A platform admin. Capability: platform.admins.manage, platform.activity.view. See Administration access.

**Preconditions:** The first platform admin was created with the server command.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-05, ADM-19, ADM-22, ADM-32.
- [ ] **Refusal:** Reject these documented cases: The change would leave no active platform admin.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Manage presets](../SMS/05%20Modules/Administration/Features/Manage%20presets.md)

**Goal:** Make the school's own shortcuts for access.

**Who:** School administrators. Capability: admin.access.manage. See Administration access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-21, ADM-25, ADM-26.
- [ ] **Refusal:** Reject these documented cases: A preset that Paideon provides is being edited; Applying it would change the administrator's own grants; A preset in use is being deleted. It can be archived.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Request access for a school](../SMS/05%20Modules/Administration/Features/Request%20access%20for%20a%20school.md)

**Goal:** Tell a school how to ask for Paideon.

**Who:** Anyone, without signing in. See Administration access.

**Preconditions:** Nothing.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-01, ADM-02.
- [ ] **Refusal:** Reject these documented cases: No feature-specific refusal case is listed; verify standard validation and authorization failures.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Reset a forgotten password](../SMS/05%20Modules/Administration/Features/Reset%20a%20forgotten%20password.md)

**Goal:** Choose a new password.

**Who:** The owner of the account. See Administration access.

**Preconditions:** The account has been activated.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-19, ADM-20.
- [ ] **Refusal:** Reject these documented cases: The link has been used or has expired; The password is not allowed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Review access](../SMS/05%20Modules/Administration/Features/Review%20access.md)

**Goal:** Check who can do what.

**Who:** School administrators. Capability: admin.access.view. See Administration access.

**Preconditions:** Not applicable.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-28.
- [ ] **Refusal:** Reject these documented cases: The caller lacks the capability.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Set up academic years and terms](../SMS/05%20Modules/Administration/Features/Set%20up%20academic%20years%20and%20terms.md)

**Goal:** Set the school's year and term dates.

**Who:** School administrators. Capability: admin.years.manage. See Administration access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-12, ADM-16.
- [ ] **Refusal:** Reject these documented cases: Years overlap, or terms overlap; A term lies outside its year; A used year or term is being deleted.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Set up classes](../SMS/05%20Modules/Administration/Features/Set%20up%20classes.md)

**Goal:** Create the classes of an academic year.

**Who:** School administrators. Capability: admin.structure.manage. See Administration access.

**Preconditions:** The year and grades are set up.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-13, ADM-16.
- [ ] **Refusal:** Reject these documented cases: The name is already used in that grade and year; The class would belong to two sections; A used class is being deleted.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Set up grades, streams and sections](../SMS/05%20Modules/Administration/Features/Set%20up%20grades%2C%20streams%20and%20sections.md)

**Goal:** Describe the school's lasting structure.

**Who:** School administrators. Capability: admin.structure.manage. See Administration access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-13, ADM-16.
- [ ] **Refusal:** Reject these documented cases: A name is already used; A section change would put a class in two sections; A used item is being deleted.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Set up subjects and rooms](../SMS/05%20Modules/Administration/Features/Set%20up%20subjects%20and%20rooms.md)

**Goal:** List the school's subjects and rooms.

**Who:** School administrators. Capability: admin.subjects.manage. See Administration access.

**Preconditions:** The grades are set up.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-14, ADM-16.
- [ ] **Refusal:** Reject these documented cases: A name or short code is already used; A used item is being deleted.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Set up the school profile](../SMS/05%20Modules/Administration/Features/Set%20up%20the%20school%20profile.md)

**Goal:** Set the school's identity.

**Who:** School administrators. Capability: admin.profile.manage. See Administration access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-03, ADM-11.
- [ ] **Refusal:** Reject these documented cases: The name in English is empty, or the logo file is not allowed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Set up two-factor sign-in](../SMS/05%20Modules/Administration/Features/Set%20up%20two-factor%20sign-in.md)

**Goal:** Add the second step.

**Who:** Every signed-in person. Capability: admin.account.own. See Administration access.

**Preconditions:** The person is signed in and has an authenticator app.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-21, ADM-22.
- [ ] **Refusal:** Reject these documented cases: The code is wrong; A person who needs two-factor sign-in is turning it off.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Sign in](../SMS/05%20Modules/Administration/Features/Sign%20in.md)

**Goal:** Open a session.

**Who:** A person with an activated account. Signing out and managing one's own sessions needs the own-account capability. Capability: admin.account.own. See Administration access.

**Preconditions:** The account is activated, and neither the account nor the school is suspended.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-21, ADM-22, ADM-23.
- [ ] **Refusal:** Reject these documented cases: The email, password or code is wrong. The message does not say which, or whether the account exists; There have been five wrong attempts and the wait has not ended.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Support a school as platform admin](../SMS/05%20Modules/Administration/Features/Support%20a%20school%20as%20platform%20admin.md)

**Goal:** Work in a school's records to help it.

**Who:** A platform admin. Capability: platform.school.access, platform.school.view. See Administration access.

**Preconditions:** The platform admin is signed in with two-factor sign-in.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-05, ADM-06, ADM-07, ADM-08.
- [ ] **Refusal:** Reject these documented cases: Anything that rules protecting records do not allow, such as approving your own entry.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Suspend a school](../SMS/05%20Modules/Administration/Features/Suspend%20a%20school.md)

**Goal:** Stop a school from signing in without losing anything.

**Who:** A platform admin. Capability: platform.school.suspend, platform.school.view. See Administration access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-09.
- [ ] **Refusal:** Reject these documented cases: No reason is given; A suspension is being lifted while a deletion is scheduled. Cancel the deletion first (ADM-33).
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View the activity log](../SMS/05%20Modules/Administration/Features/View%20the%20activity%20log.md)

**Goal:** See what has been done in the school.

**Who:** The principal and school administrators. Capability: admin.activity.view. See Administration access.

**Preconditions:** Not applicable.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ADM-07, ADM-08, ADM-29, ADM-30, ADM-31.
- [ ] **Refusal:** Reject these documented cases: Restricted details are not shown to a person who cannot see the record.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

### Attendance — 12 feature notes

**Initial code inventory:** No dedicated end-to-end module found in the initial code inventory.

#### [Assign a relief class teacher](../SMS/05%20Modules/Attendance/Features/Assign%20a%20relief%20class%20teacher.md)

**Goal:** Let another teacher take a register while the class teacher is away.

**Who:** Section heads and office staff. Capability: attendance.relief.assign. See Attendance access.

**Preconditions:** The teacher is Active and has an account.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-18.
- [ ] **Refusal:** Reject these documented cases: You choose yourself; The person is not an Active teacher with an account.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Change attendance settings](../SMS/05%20Modules/Attendance/Features/Change%20attendance%20settings.md)

**Goal:** Set the school's attendance times and flags.

**Who:** School administrators. Capability: attendance.settings.manage. See Attendance access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-20, ATT-31.
- [ ] **Refusal:** Reject these documented cases: The times are not in order.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Correct a register](../SMS/05%20Modules/Attendance/Features/Correct%20a%20register.md)

**Goal:** Enter or change marks directly after the closing time.

**Who:** Section heads and office staff. Capability: attendance.correct. Ended years need attendance.year.correct. See Attendance access.

**Preconditions:** The date is a school day for the class.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-07, ATT-08, ATT-09, ATT-22, ATT-23, ATT-24.
- [ ] **Refusal:** Reject these documented cases: No reason is given; The academic year has ended and you are not allowed to change it.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Decide correction requests](../SMS/05%20Modules/Attendance/Features/Decide%20correction%20requests.md)

**Goal:** Check and approve changes to closed registers.

**Who:** Section heads, and office staff for classes with no section head. Capability: attendance.requests.decide. See Attendance access.

**Preconditions:** A request is waiting.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-23, ATT-24, ATT-30.
- [ ] **Refusal:** Reject these documented cases: The request is your own; You are not the person who decides for that class.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Follow attendance alerts](../SMS/05%20Modules/Attendance/Features/Follow%20attendance%20alerts.md)

**Goal:** Act on warnings and on students who attend poorly.

**Who:** Class teachers and section heads. Capability: attendance.view. See Attendance access.

**Preconditions:** Flags are off until the school sets them.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-29, ATT-30, ATT-31.
- [ ] **Refusal:** Reject these documented cases: The student is outside your scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Produce attendance reports](../SMS/05%20Modules/Attendance/Features/Produce%20attendance%20reports.md)

**Goal:** Get printable and exportable attendance figures.

**Who:** People with access to the classes. Capability: attendance.view. Exporting needs attendance.export. See Attendance access.

**Preconditions:** Attendance has been saved.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-03, ATT-28, ATT-32.
- [ ] **Refusal:** Reject these documented cases: You export without the export capability.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Record a planned excuse](../SMS/05%20Modules/Attendance/Features/Record%20a%20planned%20excuse.md)

**Goal:** Enter an absence that is known in advance, such as a competition.

**Who:** Section heads and office staff. Capability: attendance.excuse. See Attendance access.

**Preconditions:** The student is in your scope.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-11, ATT-16.
- [ ] **Refusal:** Reject these documented cases: It starts in the past. Correct the registers instead; It overlaps another planned excuse.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Request a correction](../SMS/05%20Modules/Attendance/Features/Request%20a%20correction.md)

**Goal:** Ask for a mark to be changed after the closing time.

**Who:** People who can take the register. Capability: attendance.take. See Attendance access.

**Preconditions:** The closing time has passed, and the academic year has not ended.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-07, ATT-23.
- [ ] **Refusal:** Reject these documented cases: A request already waits for that student and date; The academic year has ended.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [See missing registers](../SMS/05%20Modules/Attendance/Features/See%20missing%20registers.md)

**Goal:** Find registers that are not done.

**Who:** People who can see the classes. Capability: attendance.view, attendance.take. See Attendance access.

**Preconditions:** The attendance times are set.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-03, ATT-06, ATT-29.
- [ ] **Refusal:** Reject these documented cases: The class is outside your scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Take attendance](../SMS/05%20Modules/Attendance/Features/Take%20attendance.md)

**Goal:** Record who attended a class on a school day.

**Who:** Class teachers, relief class teachers, section heads and office staff. Capability: attendance.take. See Attendance access.

**Preconditions:** The school has set its attendance times, and the date is a school day for the class.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-01, ATT-02, ATT-05, ATT-06, ATT-10, ATT-11, ATT-12, ATT-13, ATT-14, ATT-15, ATT-17, ATT-19, ATT-20, ATT-21.
- [ ] **Refusal:** Reject these documented cases: The day is a holiday for the class, or is in the future; The times are not set; The closing time has passed. Use a correction or a request.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View attendance](../SMS/05%20Modules/Attendance/Features/View%20attendance.md)

**Goal:** See attendance as far as your access allows.

**Who:** Students, teachers and school leaders. Capability: attendance.own.view, attendance.view, attendance.summary.view. See Attendance access.

**Preconditions:** Attendance has been saved.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-04, ATT-26, ATT-27, ATT-28.
- [ ] **Refusal:** Reject these documented cases: The class or student is outside your scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Work without a connection](../SMS/05%20Modules/Attendance/Features/Work%20without%20a%20connection.md)

**Goal:** Keep marking when the connection is lost.

**Who:** Whoever can take the register. Capability: attendance.take. See Attendance access.

**Preconditions:** The class register was opened on the device.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce ATT-21, ATT-23, ATT-25.
- [ ] **Refusal:** Reject these documented cases: The draft would replace a register saved after the draft began.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

### Calendar — 9 feature notes

**Initial code inventory:** School-day API and portal code exist; full feature coverage is unverified.

#### [Add a calendar entry](../SMS/05%20Modules/Calendar/Features/Add%20a%20calendar%20entry.md)

**Goal:** Put something special on the calendar.

**Who:** Capability: calendar.publish to publish, or calendar.draft to prepare for approval. See Calendar access.

**Preconditions:** The category exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce CAL-02, CAL-06, CAL-10, CAL-13, CAL-14, CAL-15, CAL-17, CAL-18, CAL-19, CAL-20, CAL-21, CAL-22.
- [ ] **Refusal:** Reject these documented cases: The audience is outside your scope; The end is before the start, or a repeat has no last date.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Add national holidays](../SMS/05%20Modules/Calendar/Features/Add%20national%20holidays.md)

**Goal:** Add public holidays from the published list.

**Who:** People who manage school days. Capability: calendar.days.manage. See Calendar access.

**Preconditions:** A list is published for the year.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce CAL-05, CAL-07, CAL-08, CAL-09.
- [ ] **Refusal:** Reject these documented cases: Affected registers are not confirmed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Approve calendar entries](../SMS/05%20Modules/Calendar/Features/Approve%20calendar%20entries.md)

**Goal:** Check drafts before people see them.

**Who:** People who could publish the entry. Capability: calendar.publish. See Calendar access.

**Preconditions:** A draft is waiting.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce CAL-13, CAL-14, CAL-19, CAL-21.
- [ ] **Refusal:** Reject these documented cases: The audience is outside your scope; The draft is no longer waiting.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Change or cancel an entry](../SMS/05%20Modules/Calendar/Features/Change%20or%20cancel%20an%20entry.md)

**Goal:** Keep the calendar correct when plans change.

**Who:** People who could publish the entry. Capability: calendar.publish. See Calendar access.

**Preconditions:** The entry was added in the calendar and is published.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce CAL-03, CAL-15, CAL-18, CAL-21, CAL-22.
- [ ] **Refusal:** Reject these documented cases: The entry comes from another record. Change it there; The old or new audience is outside your scope; The entry is already cancelled.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Copy entries to another year](../SMS/05%20Modules/Calendar/Features/Copy%20entries%20to%20another%20year.md)

**Goal:** Reuse yearly events without typing them again.

**Who:** Capability: calendar.draft, calendar.publish. See Calendar access.

**Preconditions:** The academic year to copy into exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce CAL-13, CAL-14, CAL-26.
- [ ] **Refusal:** Reject these documented cases: An entry comes from another record or is outside your scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Maintain school days](../SMS/05%20Modules/Calendar/Features/Maintain%20school%20days.md)

**Goal:** Say which dates are school days, for the whole school and for each class.

**Who:** People who manage school days. Capability: calendar.days.manage. See Calendar access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce CAL-05, CAL-06, CAL-07, CAL-12, CAL-16.
- [ ] **Refusal:** Reject these documented cases: A class would be covered by two records on the same date; Affected registers are not confirmed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Manage calendar categories](../SMS/05%20Modules/Calendar/Features/Manage%20calendar%20categories.md)

**Goal:** Group entries with names and colours that suit the school.

**Who:** School administrators. Capability: calendar.settings.manage. See Calendar access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce CAL-02.
- [ ] **Refusal:** Reject these documented cases: The name is already used; You try to rename or archive a provided category.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Use the calendar on a phone](../SMS/05%20Modules/Calendar/Features/Use%20the%20calendar%20on%20a%20phone.md)

**Goal:** Show the school calendar in another calendar application.

**Who:** Everyone with a school account. Capability: calendar.view. See Calendar access.

**Preconditions:** The person is signed in.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce CAL-11, CAL-24.
- [ ] **Refusal:** Reject these documented cases: The link is off, replaced, or your account cannot sign in.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View the calendar](../SMS/05%20Modules/Calendar/Features/View%20the%20calendar.md)

**Goal:** See what is happening in the school.

**Who:** Everyone with a school account. Capability: calendar.view. Seeing everything in scope needs calendar.view.all. See Calendar access.

**Preconditions:** The person is signed in.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce CAL-01, CAL-03, CAL-04, CAL-10, CAL-11, CAL-12, CAL-17, CAL-23, CAL-25, CAL-26.
- [ ] **Refusal:** Reject these documented cases: The entry is not meant for you and is outside your scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

### Library — 22 feature notes

**Initial code inventory:** Library API and portal workflows exist; full feature coverage is unverified.

#### [Allow an extra loan](../SMS/05%20Modules/Library/Features/Allow%20an%20extra%20loan.md)

**Goal:** Let one borrower go over the loan limit.

**Who:** A librarian. Capability: library.exception.grant. See Library access.

**Preconditions:** The borrower has a full or short borrower record.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-12, LIB-15, LIB-46, LIB-50, LIB-51, LIB-81.
- [ ] **Refusal:** Reject these documented cases: An exception without a reason is refused; A temporary limit needs an end date and a limit higher than the normal one; An exception does not lift a block; An exception does not let a person who has left the school borrow.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Block a borrower](../SMS/05%20Modules/Library/Features/Block%20a%20borrower.md)

**Goal:** Stop a person from borrowing because of a lost or damaged book, and remove the block later.

**Who:** A librarian. Capability: library.block.manage. See Library access.

**Preconditions:** A lost or damaged record exists for the book.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-20, LIB-46, LIB-57, LIB-58.
- [ ] **Refusal:** Reject these documented cases: A block that names no lost or damaged book is refused; Removing a block without a reason is refused.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Catalogue a book](../SMS/05%20Modules/Library/Features/Catalogue%20a%20book.md)

**Goal:** Add titles and their physical copies to the school library.

**Who:** Authorized people catalogue. A librarian reviews. Capability: library.catalog.edit, library.catalog.review. See Library access.

**Preconditions:** The school's categories and shelves are set up.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-01, LIB-02, LIB-03, LIB-04, LIB-21, LIB-23, LIB-24, LIB-25, LIB-29, LIB-30, LIB-31.
- [ ] **Refusal:** Reject these documented cases: A required detail is missing; The barcode number was not issued by Paideon to this school; The barcode is already linked to a copy.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Change library settings](../SMS/05%20Modules/Library/Features/Change%20library%20settings.md)

**Goal:** Set the school's library choices.

**Who:** The school administrator. Capability: library.settings.manage. See Library access.

**Preconditions:** Nothing. Each setting with a default starts at that default.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-12, LIB-13, LIB-14, LIB-18, LIB-49, LIB-53, LIB-59, LIB-70, LIB-74.
- [ ] **Refusal:** Reject these documented cases: Turning fines on without the three fine amounts is refused.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Create a short borrower record](../SMS/05%20Modules/Library/Features/Create%20a%20short%20borrower%20record.md)

**Goal:** Let a person borrow before their full record exists.

**Who:** Library staff and data-entry users. Capability: library.borrower.create. See Library access.

**Preconditions:** The person does not yet have a record.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-09, LIB-10, LIB-11, LIB-32, LIB-33.
- [ ] **Refusal:** Reject these documented cases: Creating a short record when one with the same admission number or employee ID already exists. Use that record.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Handle overdue books](../SMS/05%20Modules/Library/Features/Handle%20overdue%20books.md)

**Goal:** Warn about books that are due or past their due date.

**Who:** Paideon sends the reminders. A librarian follows up from the overdue report. Capability: library.report.view. See Library access.

**Preconditions:** A loan is open.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-13, LIB-17, LIB-52, LIB-53, LIB-45.
- [ ] **Refusal:** Reject these documented cases: No feature-specific refusal case is listed; verify standard validation and authorization failures.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Import books from a spreadsheet](../SMS/05%20Modules/Library/Features/Import%20books%20from%20a%20spreadsheet.md)

**Goal:** Add many titles and copies at once.

**Who:** Authorized people who catalogue. Capability: library.catalog.edit. See Library access.

**Preconditions:** The spreadsheet follows Paideon's template.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-03, LIB-22, LIB-23, LIB-30.
- [ ] **Refusal:** Reject these documented cases: A row without a required detail is not saved; A row with a barcode that was not issued to this school is not saved; A row naming an unknown category or shelf is not saved; A row whose barcode is already in use is not saved.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Issue a book](../SMS/05%20Modules/Library/Features/Issue%20a%20book.md)

**Goal:** Lend a copy to a borrower.

**Who:** A librarian or a student helper. A different due date, an extra loan or handling your own loan needs further capabilities. Capability: library.lend, library.exception.grant, library.lend.self. See Library access.

**Preconditions:** - The copy has a Paideon barcode. - The borrower has a full record, a short borrower record, or a record not yet approved that holds the short record details (LIB-80).

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-06, LIB-12, LIB-13, LIB-27, LIB-31, LIB-36, LIB-38, LIB-39, LIB-40, LIB-41, LIB-42, LIB-46, LIB-53, LIB-71, LIB-81.
- [ ] **Refusal:** Reject these documented cases: A helper is issuing to themselves, or undoing their own loan; The borrower has left the school; The borrower is blocked; The borrower is at the loan limit, unless a librarian allows an extra loan; The borrower has an overdue book, at a school where that stops borrowing; The copy is not available, or it is on hold for another person; The copy is not for borrowing.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Manage categories and shelves](../SMS/05%20Modules/Library/Features/Manage%20categories%20and%20shelves.md)

**Goal:** Keep the school's lists used in cataloguing.

**Who:** A librarian. Capability: library.lists.manage. See Library access.

**Preconditions:** Nothing.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-04, LIB-29, LIB-30.
- [ ] **Refusal:** Reject these documented cases: A name already used in the same list is refused.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Manage fines](../SMS/05%20Modules/Library/Features/Manage%20fines.md)

**Goal:** Handle library fines at schools that use them.

**Who:** A librarian records payments. Cancelling needs a separate capability. Capability: library.fine.manage, library.fine.waive. See Library access.

**Preconditions:** A new fine needs fines turned on, with the daily amount, grace days and maximum set. Unpaid fines can be paid or cancelled even after fines are turned off.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-18, LIB-59, LIB-60, LIB-61, LIB-67, LIB-68, LIB-69, LIB-70, LIB-78, LIB-79.
- [ ] **Refusal:** Reject these documented cases: No fine is created while the school has fines turned off; A payment larger than the amount owed is refused; Cancelling without a reason is refused.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Print book labels](../SMS/05%20Modules/Library/Features/Print%20book%20labels.md)

**Goal:** Print the barcode labels that go on copies.

**Who:** Authorized people who catalogue. Capability: library.catalog.edit. See Library access.

**Preconditions:** Nothing is needed for blank-copy labels. A label with a title and shelf needs a catalogued copy.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-02, LIB-23, LIB-24.
- [ ] **Refusal:** Reject these documented cases: A new barcode number is never one that has already been issued.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Print library cards](../SMS/05%20Modules/Library/Features/Print%20library%20cards.md)

**Goal:** Give people without a phone something to scan at the desk.

**Who:** A person given the card printing capability. Capability: library.card.print. See Library access.

**Preconditions:** The person has a full or short borrower record.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-34, LIB-35.
- [ ] **Refusal:** Reject these documented cases: A card cannot be printed for a person without a record.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Record the condition of a copy](../SMS/05%20Modules/Library/Features/Record%20the%20condition%20of%20a%20copy.md)

**Goal:** Keep track of copies that are lost, damaged, repaired, found, withdrawn or restored.

**Who:** A librarian. Capability: library.copy.status. See Library access.

**Preconditions:** The copy is in the catalogue.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-19, LIB-25, LIB-26, LIB-28, LIB-29, LIB-48, LIB-54, LIB-55, LIB-56, LIB-57, LIB-69, LIB-76.
- [ ] **Refusal:** Reject these documented cases: A copy on loan cannot be withdrawn; Only a damaged copy can be marked repaired; Only a lost copy can be marked found; Only a withdrawn copy can be restored, and only with a reason.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Renew a loan](../SMS/05%20Modules/Library/Features/Renew%20a%20loan.md)

**Goal:** Extend the time a borrower can keep a copy.

**Who:** A librarian or a student helper. Renewing your own loan needs a further capability. Capability: library.lend, library.lend.self. See Library access.

**Preconditions:** The copy is on loan to the borrower.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-14, LIB-16, LIB-41, LIB-44, LIB-45, LIB-46, LIB-71, LIB-81.
- [ ] **Refusal:** Reject these documented cases: A helper is renewing their own loan; The loan has used all its renewals; A reservation for the title is waiting for a copy; The loan is overdue; The borrower has left the school; The borrower is blocked.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Reserve a title](../SMS/05%20Modules/Library/Features/Reserve%20a%20title.md)

**Goal:** Let a person wait for a title.

**Who:** A person reserves for themselves. A librarian can place or cancel a reservation for another person. Capability: library.own.use, library.reservation.manage. See Library access.

**Preconditions:** The person has a full or short borrower record.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-16, LIB-27, LIB-47, LIB-48, LIB-49, LIB-72, LIB-73, LIB-74, LIB-75, LIB-81, LIB-82.
- [ ] **Refusal:** Reject these documented cases: A copy of the title that is for borrowing is available; The title has no copy for borrowing that is not lost or withdrawn; The person has the title on loan, or already has an active reservation for it; The person is at the reservation limit; The person is blocked; The person has left the school.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Return a book](../SMS/05%20Modules/Library/Features/Return%20a%20book.md)

**Goal:** Record that a borrower has brought a copy back.

**Who:** A librarian or a student helper. Recording damage or returning your own loan needs further capabilities. Capability: library.lend, library.copy.status, library.lend.self. See Library access.

**Preconditions:** The copy is on loan through Paideon.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-06, LIB-19, LIB-27, LIB-43, LIB-48, LIB-69, LIB-71.
- [ ] **Refusal:** Reject these documented cases: The copy has no open loan; A helper is returning their own loan.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Run a stocktake](../SMS/05%20Modules/Library/Features/Run%20a%20stocktake.md)

**Goal:** Check the books on the shelves against the catalogue.

**Who:** A person given the stocktake capability. Capability: library.stocktake.run. See Library access.

**Preconditions:** The shelves are set up and the copies are catalogued.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-19, LIB-62.
- [ ] **Refusal:** Reject these documented cases: A scan cannot be added after the stocktake is finished.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Search for books](../SMS/05%20Modules/Library/Features/Search%20for%20books.md)

**Goal:** Find books and see whether they are available.

**Who:** Anyone signed in at the school. Capability: library.catalog.search. See Library access.

**Preconditions:** The person is signed in.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-01, LIB-63.
- [ ] **Refusal:** Reject these documented cases: A person who is not signed in cannot search. Search never shows who has a book.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Start using the library](../SMS/05%20Modules/Library/Features/Start%20using%20the%20library.md)

**Goal:** Let a school lend through Paideon while it is still cataloguing its collection.

**Who:** The school decides when to start. No separate action in Paideon is needed.

**Preconditions:** The copy being lent through Paideon has been catalogued and barcoded.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-05, LIB-06, LIB-07, LIB-08.
- [ ] **Refusal:** Reject these documented cases: A copy without a Paideon barcode cannot be lent through Paideon.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View borrowing history](../SMS/05%20Modules/Library/Features/View%20borrowing%20history.md)

**Goal:** See what students and staff have borrowed.

**Who:** A librarian sees the history of any borrower. A person sees their own loans. Capability: library.history.view, library.own.use. See Library access.

**Preconditions:** The viewer is signed in.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-11, LIB-37, LIB-63.
- [ ] **Refusal:** Reject these documented cases: A person without the history capability cannot see the history of another person.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View library reports](../SMS/05%20Modules/Library/Features/View%20library%20reports.md)

**Goal:** See the state of the library.

**Who:** A librarian views. Exporting needs a separate capability. Capability: library.report.view, library.report.export. See Library access.

**Preconditions:** The viewer has the report capability.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-64, LIB-65.
- [ ] **Refusal:** Reject these documented cases: Exporting without the export capability is refused.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Work without a connection](../SMS/05%20Modules/Library/Features/Work%20without%20a%20connection.md)

**Goal:** Keep lending when the desk has no connection.

**Who:** The desk records on paper. A librarian enters the records later. Capability: library.lend, library.lend.backdate. See Library access.

**Preconditions:** The lending desk has no connection.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce LIB-41, LIB-66, LIB-77.
- [ ] **Refusal:** Reject these documented cases: A record that breaks a lending rule is refused if no reason is given; A date in the future is refused; A record that would give a copy two open loans is refused.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

### Students — 18 feature notes

**Initial code inventory:** Student API and portal workflows exist; full feature coverage is unverified.

#### [Approve student records](../SMS/05%20Modules/Students/Features/Approve%20student%20records.md)

**Goal:** Check a record before it becomes active.

**Who:** The person who entered a record sends it. A different, authorized person decides. Capability: students.entry, students.approve. See Students access.

**Preconditions:** The record is a Draft with all required details.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-11, STU-12, STU-13, STU-14, STU-20.
- [ ] **Refusal:** Reject these documented cases: A required detail is missing; The approver created or edited the record; The record is outside the approver's scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Cancel a return](../SMS/05%20Modules/Students/Features/Cancel%20a%20return.md)

**Goal:** Reverse a return started by mistake.

**Who:** People who can take back students. Capability: students.return. See Students access.

**Preconditions:** A return has been started and not yet approved.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-50, LIB-82.
- [ ] **Refusal:** Reject these documented cases: There is no return waiting to be approved.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Change student settings](../SMS/05%20Modules/Students/Features/Change%20student%20settings.md)

**Goal:** Set the school's choices for student records.

**Who:** The school administrator. Capability: students.settings.manage. See Students access.

**Preconditions:** The grades are set up.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-03, STU-24.
- [ ] **Refusal:** Reject these documented cases: A document type name already in use is refused.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Discard a student record](../SMS/05%20Modules/Students/Features/Discard%20a%20student%20record.md)

**Goal:** Remove a record entered by mistake before it was ever approved.

**Who:** A person given the discard capability. Capability: students.discard. See Students access.

**Preconditions:** The record has never been approved.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-10, STU-21, STU-22, STU-43.
- [ ] **Refusal:** Reject these documented cases: The record has been approved at some time; The record is waiting for approval; The record began as a short borrower record, or has history in another module.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Edit a student record](../SMS/05%20Modules/Students/Features/Edit%20a%20student%20record.md)

**Goal:** Keep a record correct.

**Who:** People who maintain student records change approved records directly. Data-entry users propose changes. Capability: students.edit, students.entry, students.approve. See Students access.

**Preconditions:** The record is not waiting for approval.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-03, STU-06, STU-07, STU-08, STU-15, STU-16.
- [ ] **Refusal:** Reject these documented cases: The change would remove a required detail from an approved record; The approver made the change; The record is an alumni record and the person is not allowed to correct alumni.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Follow up missing school emails](../SMS/05%20Modules/Students/Features/Follow%20up%20missing%20school%20emails.md)

**Goal:** Find students who need a school email.

**Who:** People who maintain student records. Capability: students.edit. See Students access.

**Preconditions:** The school has chosen the first grade that needs an email.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-03, STU-04, STU-30.
- [ ] **Refusal:** Reject these documented cases: No feature-specific refusal case is listed; verify standard validation and authorization failures.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Import students from a spreadsheet](../SMS/05%20Modules/Students/Features/Import%20students%20from%20a%20spreadsheet.md)

**Goal:** Create many Draft records at once.

**Who:** Data-entry users and people who maintain student records. Capability: students.import. See Students access.

**Preconditions:** The classes are set up and the spreadsheet follows Paideon's template.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-01, STU-07, STU-08, STU-12, STU-17, STU-18.
- [ ] **Refusal:** Reject these documented cases: A row is not saved when:; it lacks the full name in English, admission number or class; its admission number is repeated in the file or belongs to another student record; it names an unknown class; a value is not valid.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Issue digital ID cards](../SMS/05%20Modules/Students/Features/Issue%20digital%20ID%20cards.md)

**Goal:** Show or print the digital ID of a student.

**Who:** A student sees their own. Authorized staff print. Capability: students.own.view, students.id.print. See Students access.

**Preconditions:** The student is Active.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-40, STU-41, STU-42.
- [ ] **Refusal:** Reject these documented cases: A student who is not Active has no working digital ID.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Manage student documents](../SMS/05%20Modules/Students/Features/Manage%20student%20documents.md)

**Goal:** Keep files that belong to a student record.

**Who:** Office staff and administrators. Only an administrator deletes permanently. Capability: students.documents.view, students.documents.manage, students.documents.delete. See Students access.

**Preconditions:** The school has set up its document types.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-24, STU-25, STU-49.
- [ ] **Refusal:** Reject these documented cases: The file type or size is not allowed; The person does not have the capability for the action.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Move a student to another class](../SMS/05%20Modules/Students/Features/Move%20a%20student%20to%20another%20class.md)

**Goal:** Change class during the school year.

**Who:** People who maintain student records. Capability: students.class.move. See Students access.

**Preconditions:** The student is Active and the new class is set up.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-26, STU-27, ACA-05.
- [ ] **Refusal:** Reject these documented cases: The new class is the present class; The date is before the start of the present class; The new class belongs to another academic year. A {L("promotion",F("Promote students"))} does that.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Promote students](../SMS/05%20Modules/Students/Features/Promote%20students.md)

**Goal:** Move students into a new academic year.

**Who:** People who maintain student records prepare. An administrator approves. Capability: students.promote.prepare, students.promote.approve. See Students access.

**Preconditions:** The new academic year and its classes are set up.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-26, STU-28, STU-29, ACA-08, STU-30, STU-31, STU-32, STU-33, STU-36, STU-47, STU-48, LIB-82, STU-51.
- [ ] **Refusal:** Reject these documented cases: A student has no outcome or no new class; The record of one of its students is waiting for approval; The approver does not have the approval capability; Undo is refused once attendance has been taken in the new year.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Record a student leaving](../SMS/05%20Modules/Students/Features/Record%20a%20student%20leaving.md)

**Goal:** Close a student record when the student leaves the school.

**Who:** People who maintain student records. Capability: students.leave.record. See Students access.

**Preconditions:** The student is Active, or the record is a Draft or short borrower record whose student has left.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-03, STU-31, STU-32, STU-33, STU-34, STU-36, LIB-81, LIB-82, STU-51.
- [ ] **Refusal:** Reject these documented cases: The kind, date or reason is missing; The record is waiting for approval or already Left.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Register a student](../SMS/05%20Modules/Students/Features/Register%20a%20student.md)

**Goal:** Create the record of one student.

**Who:** Data-entry users and people who maintain student records. Capability: students.entry. See Students access.

**Preconditions:** The school's grades and classes are set up.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-01, STU-02, STU-03, STU-05, STU-06, STU-07, STU-08, STU-09, STU-10, STU-11, STU-12, STU-23.
- [ ] **Refusal:** Reject these documented cases: The admission number belongs, or once belonged, to another student's record; A Draft lacks the full name in English, admission number or class; There are more than three guardians.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Take back a returning student](../SMS/05%20Modules/Students/Features/Take%20back%20a%20returning%20student.md)

**Goal:** Use the existing record when a former student comes back.

**Who:** People who maintain student records. Capability: students.return. See Students access.

**Preconditions:** The record is Left.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-07, STU-10, STU-35, STU-46.
- [ ] **Refusal:** Reject these documented cases: The new admission number belongs, or once belonged, to another student's record; The record is not Left; No class is chosen.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Undo a leaving](../SMS/05%20Modules/Students/Features/Undo%20a%20leaving.md)

**Goal:** Reverse a leaving that was recorded by mistake.

**Who:** An administrator. Capability: students.leave.undo. See Students access.

**Preconditions:** The record is Left. For a student who really left and has come back, take back the returning student instead.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-45.
- [ ] **Refusal:** Reject these documented cases: No reason is given; The record is not Left; The earlier class belongs to an academic year that has ended, and no present class is chosen.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Upload photos in bulk](../SMS/05%20Modules/Students/Features/Upload%20photos%20in%20bulk.md)

**Goal:** Attach many photos at once.

**Who:** Data-entry users and people who maintain student records. Capability: students.entry, students.edit. See Students access.

**Preconditions:** Each file is named with the admission number of its student.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-12, STU-15, STU-16, STU-19, STU-23.
- [ ] **Refusal:** Reject these documented cases: A file that matches no student is not used; A file of the wrong type or over the size limit is not used; A record outside the person's scope is not changed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View alumni](../SMS/05%20Modules/Students/Features/View%20alumni.md)

**Goal:** Look up students who completed school.

**Who:** People given the alumni capability. Only an administrator corrects records. Capability: students.alumni.view, students.alumni.correct. See Students access.

**Preconditions:** The student left as Completed school from an Active record.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-36, STU-51.
- [ ] **Refusal:** Reject these documented cases: A change by a person without the correction capability is refused.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View student profiles](../SMS/05%20Modules/Students/Features/View%20student%20profiles.md)

**Goal:** Find students and see what your access allows.

**Who:** What a person sees depends on their capability and scope. Students see their own profile. Capability: students.basic.view, students.profile.view, students.own.view. See Students access.

**Preconditions:** The viewer is signed in.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STU-25, STU-37, STU-38, STU-39, STU-44.
- [ ] **Refusal:** Reject these documented cases: A student outside the viewer's scope is answered as not found; A student cannot see another student's profile or edit their own.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

### Teachers and staff — 27 feature notes

**Initial code inventory:** Database models exist; a dedicated API and portal workflow was not found.

#### [Apply for leave](../SMS/05%20Modules/Teachers%20and%20staff/Features/Apply%20for%20leave.md)

**Goal:** Ask for leave, or enter a request for someone.

**Who:** Every teacher and staff member for themselves, and office staff for others. Capability: staff.leave.apply, staff.leave.enter. See Teachers and staff access.

**Preconditions:** The school has set up its leave types.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-50, STA-51, STA-52, STA-54, STA-55, STA-57, STA-58.
- [ ] **Refusal:** Reject these documented cases: The dates overlap another waiting or approved request; The dates contain no school day; Half a day is chosen for more than one date.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Approve staff records](../SMS/05%20Modules/Teachers%20and%20staff/Features/Approve%20staff%20records.md)

**Goal:** Check a record before it becomes active.

**Who:** The person who entered a record sends it. A different, authorized person decides. Capability: staff.entry, staff.approve. See Teachers and staff access.

**Preconditions:** The record is a Draft with all required details.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-12, STA-14, STA-15, STA-16, STA-21.
- [ ] **Refusal:** Reject these documented cases: A required detail is missing; The approver created or edited the record; The record is the approver's own.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Assign class teachers](../SMS/05%20Modules/Teachers%20and%20staff/Features/Assign%20class%20teachers.md)

**Goal:** Choose the teacher responsible for each class.

**Who:** People who manage teaching assignments. Capability: staff.assignments.manage. See Teachers and staff access.

**Preconditions:** The class is set up and the teacher is Active.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-40, STA-42, STA-44, STA-45, STA-46.
- [ ] **Refusal:** Reject these documented cases: The class already has a class teacher for that time; The teacher is class teacher of another class for that time; The person is not an Active Teacher; A person is assigning themselves.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Assign section heads](../SMS/05%20Modules/Teachers%20and%20staff/Features/Assign%20section%20heads.md)

**Goal:** Choose the head of each section.

**Who:** An administrator. Capability: staff.sections.assign. See Teachers and staff access.

**Preconditions:** The section is set up and the person is Active and has a school email.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-05, STA-43, STA-44, STA-45, STA-46.
- [ ] **Refusal:** Reject these documented cases: The section already has a head for that time; The person is not Active or has no school email; A person is assigning themselves.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Assign subject coordinators](../SMS/05%20Modules/Teachers%20and%20staff/Features/Assign%20subject%20coordinators.md)

**Goal:** Record who looks after the teaching of each subject.

**Who:** People who manage teaching assignments. Capability: staff.assignments.manage. See Teachers and staff access.

**Preconditions:** The subject is set up and the teacher is Active.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-42, STA-44, STA-46, STA-68.
- [ ] **Refusal:** Reject these documented cases: The person is not an Active Teacher; The teacher already coordinates this subject and grade for that time; A person is assigning themselves.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Assign subject teachers](../SMS/05%20Modules/Teachers%20and%20staff/Features/Assign%20subject%20teachers.md)

**Goal:** Record who teaches each subject to each class.

**Who:** People who manage teaching assignments. Capability: staff.assignments.manage. See Teachers and staff access.

**Preconditions:** The class and subject are set up and the teacher is Active.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-41, STA-42, STA-44, STA-45, STA-46.
- [ ] **Refusal:** Reject these documented cases: The teacher already has this subject and class for that time; The person is not an Active Teacher; A person is assigning themselves.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Cancel a staff return](../SMS/05%20Modules/Teachers%20and%20staff/Features/Cancel%20a%20staff%20return.md)

**Goal:** Reverse a return started by mistake.

**Who:** People who can take people back. Capability: staff.return. See Teachers and staff access.

**Preconditions:** A return has been started and not yet approved.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-39, LIB-82.
- [ ] **Refusal:** Reject these documented cases: There is no return waiting to be approved.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Change a person's type](../SMS/05%20Modules/Teachers%20and%20staff/Features/Change%20a%20person%27s%20type.md)

**Goal:** Correct a type that was chosen wrongly, or handle a rare change.

**Who:** An administrator. Capability: staff.type.change. See Teachers and staff access.

**Preconditions:** The record is not waiting for approval.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-01, STA-02, STA-05, STA-42.
- [ ] **Refusal:** Reject these documented cases: No reason is given; The record is the administrator's own; The new type is Teacher, the record is approved and it has no school email; The new type is Staff and the person has a current or future teaching assignment.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Change or cancel leave](../SMS/05%20Modules/Teachers%20and%20staff/Features/Change%20or%20cancel%20leave.md)

**Goal:** Keep leave correct when plans change.

**Who:** The person and office staff cancel waiting requests and approved leave that has not started. Approvers make other changes. Capability: staff.leave.apply, staff.leave.enter, staff.leave.approve. See Teachers and staff access.

**Preconditions:** The request is waiting or approved.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-53, STA-56, STA-57.
- [ ] **Refusal:** Reject these documented cases: A person without the approval capability is cancelling approved leave that has started; An approver is changing their own approved leave; The new dates overlap another request.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Change staff settings](../SMS/05%20Modules/Teachers%20and%20staff/Features/Change%20staff%20settings.md)

**Goal:** Set the school's choices for teachers and staff.

**Who:** The school administrator. Capability: staff.settings.manage. See Teachers and staff access.

**Preconditions:** Not applicable.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-10, STA-23, STA-47, STA-50, STA-51.
- [ ] **Refusal:** Reject these documented cases: A name is already in use in its list; A medical leave type is set to ask for a reason.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Decide leave requests](../SMS/05%20Modules/Teachers%20and%20staff/Features/Decide%20leave%20requests.md)

**Goal:** Approve or reject leave.

**Who:** A person with the leave approval capability. Capability: staff.leave.approve. See Teachers and staff access.

**Preconditions:** A request is waiting.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-53, STA-58.
- [ ] **Refusal:** Reject these documented cases: The request is the approver's own; A rejection, or an approval over the allowance, has no reason; The request is no longer waiting.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Discard a staff record](../SMS/05%20Modules/Teachers%20and%20staff/Features/Discard%20a%20staff%20record.md)

**Goal:** Remove a record entered by mistake before it was ever approved.

**Who:** A person given the discard capability. Capability: staff.discard. See Teachers and staff access.

**Preconditions:** The record is a Draft that has never been approved.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-22.
- [ ] **Refusal:** Reject these documented cases: The record has been approved at some time; The record is not a Draft; The record began as a short borrower record, or has history in another module.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Edit a staff record](../SMS/05%20Modules/Teachers%20and%20staff/Features/Edit%20a%20staff%20record.md)

**Goal:** Keep a record correct.

**Who:** People who maintain staff records change approved records directly. Data-entry users propose changes. Capability: staff.edit, staff.entry, staff.approve. See Teachers and staff access.

**Preconditions:** The record is not waiting for approval and is not the editor's own.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-05, STA-14, STA-17, STA-18, STA-26, STA-29.
- [ ] **Refusal:** Reject these documented cases: The change would remove a required detail from an approved record; The record is the editor's own; The approver made the change.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Import staff from a spreadsheet](../SMS/05%20Modules/Teachers%20and%20staff/Features/Import%20staff%20from%20a%20spreadsheet.md)

**Goal:** Create many Draft records at once.

**Who:** Data-entry users and people who maintain staff records. Capability: staff.import. See Teachers and staff access.

**Preconditions:** The spreadsheet follows Paideon's template.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-08, STA-09, STA-13, STA-19.
- [ ] **Refusal:** Reject these documented cases: A row is not saved when:; it lacks a detail that a Draft needs; its employee ID is repeated in the file or belongs to another record; a value is not valid.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Issue staff digital ID cards](../SMS/05%20Modules/Teachers%20and%20staff/Features/Issue%20staff%20digital%20ID%20cards.md)

**Goal:** Show or print the digital ID of a teacher or staff member.

**Who:** A person sees their own. Authorized staff print. Capability: staff.own.view, staff.id.print. See Teachers and staff access.

**Preconditions:** The person is Active.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-65, STA-66, STA-67.
- [ ] **Refusal:** Reject these documented cases: A person who is not Active has no working digital ID.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Keep performance notes](../SMS/05%20Modules/Teachers%20and%20staff/Features/Keep%20performance%20notes.md)

**Goal:** Record notes about the work of a teacher or staff member.

**Who:** The principal and people given these capabilities. Capability: staff.performance.view, staff.performance.write. See Teachers and staff access.

**Preconditions:** The record is within the scope of the grant.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-23, STA-60, STA-61, STA-62.
- [ ] **Refusal:** Reject these documented cases: The notes are about the signed-in person; The capability or scope is missing.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Manage qualifications](../SMS/05%20Modules/Teachers%20and%20staff/Features/Manage%20qualifications.md)

**Goal:** Record a person's qualifications and certifications.

**Who:** People who maintain staff records. Data-entry users work on Drafts. Capability: staff.entry, staff.edit. See Teachers and staff access.

**Preconditions:** The record is not waiting for approval and is not the editor's own.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-11, STA-23, STA-24, STA-26.
- [ ] **Refusal:** Reject these documented cases: The file type or size is not allowed; A data-entry user is changing an approved record.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Manage staff documents](../SMS/05%20Modules/Teachers%20and%20staff/Features/Manage%20staff%20documents.md)

**Goal:** Keep files that belong to a teacher or staff record.

**Who:** Office staff and administrators. Only an administrator deletes permanently. A person opens their own documents. Capability: staff.documents.view, staff.documents.manage, staff.documents.delete, staff.own.view. See Teachers and staff access.

**Preconditions:** The school has set up its staff document types.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-23, STA-24, STA-25, STA-26.
- [ ] **Refusal:** Reject these documented cases: The file type or size is not allowed; The person does not have the capability for the action; A person tries to change their own documents.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Mark staff attendance](../SMS/05%20Modules/Teachers%20and%20staff/Features/Mark%20staff%20attendance.md)

**Goal:** Record each person's day.

**Who:** Office staff. Capability: staff.attendance.mark. See Teachers and staff access.

**Preconditions:** The people are Active.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-48, STA-49, STA-54.
- [ ] **Refusal:** Reject these documented cases: A person is marking themselves; The date is in the future.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Record a person leaving](../SMS/05%20Modules/Teachers%20and%20staff/Features/Record%20a%20person%20leaving.md)

**Goal:** Close a record when a teacher or staff member leaves the school.

**Who:** People who maintain staff records. Capability: staff.leaving.record. See Teachers and staff access.

**Preconditions:** The record is Active, or it is a Draft or short borrower record whose person has left.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-33, STA-34, STA-35, STA-36, LIB-81, LIB-82.
- [ ] **Refusal:** Reject these documented cases: The way of leaving, date or reason is missing; The record is waiting for approval or already Left; The record is the editor's own; The person is the school's last administrator (ADM-25).
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Register a teacher or staff member](../SMS/05%20Modules/Teachers%20and%20staff/Features/Register%20a%20teacher%20or%20staff%20member.md)

**Goal:** Create the record of one person.

**Who:** Data-entry users and people who maintain staff records. Capability: staff.entry. See Teachers and staff access.

**Preconditions:** The school's employment types are set up.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-01, STA-03, STA-04, STA-05, STA-06, STA-07, STA-08, STA-09, STA-12, STA-13, STU-09, STU-10, STA-64.
- [ ] **Refusal:** Reject these documented cases: The employee ID belongs, or once belonged, to another person's record; A Draft lacks a detail that a Draft needs.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [See who is away](../SMS/05%20Modules/Teachers%20and%20staff/Features/See%20who%20is%20away.md)

**Goal:** See which teachers and staff are absent on a date.

**Who:** People who arrange the day. Capability: staff.away.view. See Teachers and staff access.

**Preconditions:** Leave or attendance has been entered.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-31, STA-59.
- [ ] **Refusal:** Reject these documented cases: People outside the viewer's scope are not listed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Take back a returning person](../SMS/05%20Modules/Teachers%20and%20staff/Features/Take%20back%20a%20returning%20person.md)

**Goal:** Use the existing record when a former teacher or staff member comes back.

**Who:** People who maintain staff records. Capability: staff.return. See Teachers and staff access.

**Preconditions:** The record is Left.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-08, STA-38.
- [ ] **Refusal:** Reject these documented cases: The new employee ID belongs, or once belonged, to another person's record; The record is not Left.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Undo a staff leaving](../SMS/05%20Modules/Teachers%20and%20staff/Features/Undo%20a%20staff%20leaving.md)

**Goal:** Reverse a leaving that was recorded by mistake.

**Who:** An administrator. Capability: staff.leaving.undo. See Teachers and staff access.

**Preconditions:** The record is Left. For a person who really left and has come back, take back the returning person instead.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-37.
- [ ] **Refusal:** Reject these documented cases: No reason is given; The record is not Left.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Upload staff photos in bulk](../SMS/05%20Modules/Teachers%20and%20staff/Features/Upload%20staff%20photos%20in%20bulk.md)

**Goal:** Attach many photos at once.

**Who:** Data-entry users and people who maintain staff records. Capability: staff.entry, staff.edit. See Teachers and staff access.

**Preconditions:** Each file is named with the employee ID of its person.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-18, STA-20, STA-23, STA-26.
- [ ] **Refusal:** Reject these documented cases: A file that matches no record is not used; A file of the wrong type or over the size limit is not used; Your own record is not changed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View staff profiles](../SMS/05%20Modules/Teachers%20and%20staff/Features/View%20staff%20profiles.md)

**Goal:** Find teachers and staff and see what your access allows.

**Who:** What a person sees depends on their capability and scope. Capability: staff.own.view, staff.directory.view, staff.contact.view, staff.profile.view, staff.teachers.view. See Teachers and staff access.

**Preconditions:** The viewer is signed in.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-24, STA-26, STA-27, STA-28, STA-29, STA-30, STA-31, STA-32.
- [ ] **Refusal:** Reject these documented cases: A record outside what the viewer may see is answered as not found.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View workload](../SMS/05%20Modules/Teachers%20and%20staff/Features/View%20workload.md)

**Goal:** See each teacher's weekly periods.

**Who:** People who plan teaching. Teachers see their own. Capability: staff.workload.view, staff.own.view. See Teachers and staff access.

**Preconditions:** A timetable is published.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce STA-47.
- [ ] **Refusal:** Reject these documented cases: No feature-specific refusal case is listed; verify standard validation and authorization failures.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

### Timetable — 12 feature notes

**Initial code inventory:** No dedicated end-to-end module found in the initial code inventory.

#### [Arrange relief](../SMS/05%20Modules/Timetable/Features/Arrange%20relief.md)

**Goal:** Decide what happens to the lessons of teachers who are away.

**Who:** Section heads for their sections, and others with the capability: timetable.relief.manage. See Timetable access.

**Preconditions:** The date has not passed.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-26, TIM-27, TIM-28, TIM-29, TIM-30.
- [ ] **Refusal:** Reject these documented cases: The teacher chosen is away or needed elsewhere at that time; The lesson to join is not at the same time; The date has passed.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Build a timetable](../SMS/05%20Modules/Timetable/Features/Build%20a%20timetable.md)

**Goal:** Make or change a section's weekly timetable.

**Who:** Timetable editors. Capability: timetable.edit. See Timetable access.

**Preconditions:** The classes have period patterns, and teaching assignments are recorded.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-01, TIM-04, TIM-05, TIM-06, TIM-07, TIM-08, TIM-10, TIM-11, TIM-12, TIM-13, TIM-14, TIM-15, TIM-18, TIM-19, TIM-20.
- [ ] **Refusal:** Reject these documented cases: The entry would make a blocking clash in the draft; A teacher lacks the assignment; The section already has an unpublished version for the year; Another editor changed the draft since you opened it.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Change timetable settings](../SMS/05%20Modules/Timetable/Features/Change%20timetable%20settings.md)

**Goal:** Set how strict publishing and relief are.

**Who:** School administrators. Capability: timetable.settings.manage. See Timetable access.

**Preconditions:** The school exists.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-12, TIM-28.
- [ ] **Refusal:** Reject these documented cases: The limit is not a whole number above zero.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Choose what an extra school day follows](../SMS/05%20Modules/Timetable/Features/Choose%20what%20an%20extra%20school%20day%20follows.md)

**Goal:** Say which lessons happen on an extra school day, such as a Saturday.

**Who:** People allowed to publish. Capability: timetable.publish. See Timetable access.

**Preconditions:** The extra school day is in the Calendar and is not one of the weekly school days.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-10, TIM-21, TIM-22.
- [ ] **Refusal:** Reject these documented cases: The date is not an extra school day that needs a choice; The choice would make a blocking clash.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Make a one-day change](../SMS/05%20Modules/Timetable/Features/Make%20a%20one-day%20change.md)

**Goal:** Change the lessons of one date without publishing a new timetable.

**Who:** Section heads for their sections, and others with the capability: timetable.changes.manage. See Timetable access.

**Preconditions:** The date has not passed.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-10, TIM-18, TIM-25.
- [ ] **Refusal:** Reject these documented cases: The date has passed; The change would make a blocking clash; The lesson is not on that date.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Make a special day timetable](../SMS/05%20Modules/Timetable/Features/Make%20a%20special%20day%20timetable.md)

**Goal:** Replace the normal lessons for one date, such as a short day.

**Who:** Editors prepare it with timetable.edit. Publishing needs timetable.publish. See Timetable access.

**Preconditions:** The date is a school day for the classes, or an extra school day.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-10, TIM-21, TIM-23, TIM-24.
- [ ] **Refusal:** Reject these documented cases: The date has passed; A blocking clash remains; A class already has a published special day timetable for the date.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Prepare classes and teachers for timetabling](../SMS/05%20Modules/Timetable/Features/Prepare%20classes%20and%20teachers%20for%20timetabling.md)

**Goal:** Enter what the builder needs to check a timetable.

**Who:** Timetable editors. Capability: timetable.edit. See Timetable access.

**Preconditions:** Classes, subjects, rooms and period patterns are set up.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-02, TIM-07, TIM-08, TIM-09.
- [ ] **Refusal:** Reject these documented cases: The class, room or pattern does not exist or is archived.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Publish a timetable](../SMS/05%20Modules/Timetable/Features/Publish%20a%20timetable.md)

**Goal:** Make timetables apply from a date.

**Who:** People allowed to publish. Capability: timetable.publish. See Timetable access.

**Preconditions:** Each version has been accepted, or its section has no head.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-10, TIM-12, TIM-14, TIM-16, TIM-17.
- [ ] **Refusal:** Reject these documented cases: A blocking clash remains; A required period is empty; A section is not accepted, or a section that shares a changed lesson is missing; Removals of one-day changes or cover are not confirmed; The start date is in the past or outside the academic year.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Report relief and cancelled lessons](../SMS/05%20Modules/Timetable/Features/Report%20relief%20and%20cancelled%20lessons.md)

**Goal:** See who has covered lessons and which were cancelled.

**Who:** People who arrange relief. Capability: timetable.relief.manage. See Timetable access.

**Preconditions:** Cover or cancellations have been recorded.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-32, TIM-34, TIM-35.
- [ ] **Refusal:** Reject these documented cases: The lessons are outside your scope.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Review a section timetable](../SMS/05%20Modules/Timetable/Features/Review%20a%20section%20timetable.md)

**Goal:** Let the section head check the section's draft.

**Who:** The section head. Capability: timetable.review. See Timetable access.

**Preconditions:** The draft has been sent.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-13, TIM-15.
- [ ] **Refusal:** Reject these documented cases: The draft is no longer waiting, or it changed while you read it.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [Set up period patterns](../SMS/05%20Modules/Timetable/Features/Set%20up%20period%20patterns.md)

**Goal:** Describe the shape of the school day.

**Who:** School administrators. Capability: timetable.settings.manage. See Timetable access.

**Preconditions:** The weekly school days are set in the Calendar.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-02, TIM-03, TIM-17.
- [ ] **Refusal:** Reject these documented cases: Slots on a day overlap; A day has no time for the end of the morning.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

#### [View timetables](../SMS/05%20Modules/Timetable/Features/View%20timetables.md)

**Goal:** See what happens when and where.

**Who:** Students see their own with timetable.own.view. Teachers and staff use timetable.view. Exporting needs timetable.export. See Timetable access.

**Preconditions:** A timetable is published.

- [ ] **Success:** The listed user can complete the documented steps and achieve the goal when the preconditions hold.
- [ ] **Rules:** Enforce TIM-01, TIM-17, TIM-21, TIM-31, TIM-32, TIM-33.
- [ ] **Refusal:** Reject these documented cases: A student opens another person's or class's timetable; You export without the export capability.
- [ ] **Verification:** Add focused tests for the success path and refusal cases; verify school scope and audit behavior where applicable.

## Modules that need feature-level specifications

These eight modules have module summaries but no `Features/*.md` notes. The items below capture only what the current summaries say. Treat implementation acceptance as **blocked** until the scenarios, roles, rules, data, API, and refusal behavior are defined in feature notes.

### Announcements and notifications

**Initial code inventory:** No dedicated end-to-end module found.

- [ ] Specify drafting, approval, and publication to the whole school, a grade, a class, or staff; include who can approve and publish, and section-head scope.
- [ ] Specify emergency announcements and how each reader confirms they have read one.
- [ ] Specify teacher-to-student communication, event/exam/attendance notifications, push and email delivery, and notification history.
- [ ] Define acceptance criteria for delivery, retries/failures, read state, permissions, and records before implementation.

### Assets and inventory

**Initial code inventory:** No dedicated end-to-end module found.

- [ ] Specify equipment registration for the listed school property types.
- [ ] Specify asset allocation and maintenance records.
- [ ] Specify stock and purchase records.
- [ ] Specify damaged, missing, repaired, and retired asset workflows, including department ownership and department-head permissions.

### Digital Vault

**Initial code inventory:** No dedicated end-to-end module found. The source note says detailed rules are not defined.

- [ ] Define adding, organizing, finding, and reading digital learning material online, including past papers and textbooks.
- [ ] Define access, copyright/retention expectations, school scope, file limits, and how this stays separate from lending physical library books and class materials in Academics.

### Discipline and welfare

**Initial code inventory:** No dedicated end-to-end module found. The source note says detailed rules are not defined.

- [ ] Specify incident records and behavior tracking.
- [ ] Specify student welfare records and teacher referrals.
- [ ] Specify counselling records and retention.
- [ ] Define restricted roles, visibility, audit, confidentiality, and refusal behavior; access to student records must not by itself grant access to these records.

### Examinations and results

**Initial code inventory:** No dedicated end-to-end module found. The source note leaves grading rules, report formats, and assignment weighting unresolved.

- [ ] Specify examination planning and scheduling, including how exam timetables replace normal lessons.
- [ ] Specify subject mark entry, bulk entry, verification, approval, and audited changes.
- [ ] Define totals, averages, percentages, grades, class/subject ranks, and school-configurable grading by subject and grade.
- [ ] Specify term reports, report cards, printable result sheets, comparisons, analysis, and report formats.
- [ ] Decide whether Academics assignment marks contribute to results and, if so, how they are weighted.

### Finance

**Initial code inventory:** No dedicated end-to-end module found. The source note says detailed rules are not defined.

- [ ] Specify student, admission, term, and other school charges; scholarships and concessions.
- [ ] Specify payment recording, receipts, outstanding balances, and how library fine payments are represented.
- [ ] Specify expenses, budgets, transaction history, and financial reports.
- [ ] Define roles, approval thresholds, reconciliation, reversals, audit, and financial data retention.

### Reports and analytics

**Initial code inventory:** A dashboard statistics endpoint exists; full reporting is not confirmed. The source note says detailed rules are not defined.

- [ ] Specify dashboard figures and trends for attendance, academic performance, student numbers, and teacher figures.
- [ ] Specify school, student-performance, attendance, and administrative reports.
- [ ] Define school-configurable report templates, filters, date ranges, permissions, exports, and data freshness.

### Student activities

**Initial code inventory:** No dedicated end-to-end module found.

- [ ] Specify school events, registrations, sports meets/competitions/tournaments, announcements, and event reports.
- [ ] Define school-configured houses, colors, one-house-per-student membership, house points, and rankings.
- [ ] Define school-configured clubs/societies, multiple memberships, and optional activity attendance.
- [ ] Specify participation records, certificates, awards, achievements, and recognition.

## Upcoming features

- [ ] Add each newly agreed feature with its source note, user, goal, preconditions, steps, access rules, refusal cases, dependencies, and testable acceptance criteria.
- [ ] Revisit module dependencies and delivery order whenever new requirements are added.

**Detailed feature notes indexed:** 143. **Modules needing feature-level specification:** 8.
