# Paideon Project Completion Checklist

This is an engineering progress tracker, not a replacement for the product
specification. The notes in `../SMS/` remain the source of truth for expected
behavior. See [FEATURE_BACKLOG.md](./FEATURE_BACKLOG.md) for the feature-level
backlog and acceptance checks. Update both trackers as requirements are broken
down, implemented, and verified.

## Status key

- **Verified:** behavior was checked against its acceptance criteria.
- **Partial / investigate:** related code exists, but full coverage is not yet
  confirmed.
- **Not found:** no dedicated end-to-end workflow was visible in the initial
  code inventory. This does not rule out partial support elsewhere.

## Current baseline

- [x] Workspace tests pass: 8/8 Nx tasks.
- [x] Workspace lint passes: 8/8 Nx tasks.
- [x] Workspace typecheck passes: 12/12 Nx tasks.
- [x] Workspace build passes: 7/7 Nx tasks.
- [ ] Manually verify the app in a browser and against a local database.
- [ ] Run the library smoke test against local test data.
- [ ] Investigate the Nx warning that `@paideon/database:generate` was
      detected as flaky, even though the runs succeeded.
- [ ] Add focused tests as each feature is implemented; the existing 21 test
      files cover selected areas, not every documented module.

The initial automated checks were run on 2026-12-21. They do not prove that all
product features are complete or working end to end. The local workspace did
not have a `.env` file during this inventory, so the app and database-backed
smoke test were not manually exercised.

## Product modules

The module names and expected purposes come from
`../SMS/05 Modules/Modules.md`. These statuses are based on an initial source
inventory, not a full acceptance review.

### Partial / investigate

- [ ] **Students** — student records, approvals, class assignment, photos, and
      badges have related API and portal code. Compare every documented rule and
      workflow with the implementation and test it end to end.
- [ ] **Calendar** — school-day settings and dates have related API and portal
      code. Verify all documented calendar behavior.
- [ ] **Library** — books, copies, members, circulation, fines, overdue reports,
      and settings have related API and portal code. Verify all documented rules
      and workflows.
- [ ] **Administration** — access roles and school/class foundations exist;
      the full administration module is not confirmed.
- [ ] **Reports and analytics** — a dashboard statistics endpoint exists; full
      reports and analytics are not confirmed.
- [ ] **Teachers and staff** — database models exist; a complete API and portal
      workflow was not found in the initial inventory.

### Not found as dedicated end-to-end workflows

- [ ] Academics
- [ ] Announcements and notifications
- [ ] Assets and inventory
- [ ] Attendance
- [ ] Digital Vault
- [ ] Discipline and welfare
- [ ] Examinations and results
- [ ] Finance
- [ ] Student activities
- [ ] Timetable

For every module above, review its notes and split the requirements into
individual features before deciding what “done” means.

## Cross-cutting work

- [ ] Verify authentication, account activation, password reset, and session
      management end to end.
- [ ] Add and verify email delivery for activation and password-reset flows;
      the current auth service has TODOs for this.
- [ ] Verify capability checks, role assignments, and record-level scope for
      each workflow.
- [ ] Verify that users cannot access another school's records.
- [ ] Verify audit logging for changes that require it.
- [ ] Check shared API contracts, validation, error responses, and list
      pagination against the API conventions.
- [ ] Check responsive behavior, loading states, empty states, and error states
      in the portal.
- [ ] Review database migrations, local seed data, and deployment configuration
      before release.

## Delivery checklist for each feature

- [ ] Link the feature to its product note and rule IDs.
- [ ] Write observable acceptance criteria; record unanswered product questions
      instead of guessing.
- [ ] Identify dependencies and affected database, API, access, audit, and
      portal areas.
- [ ] Implement one end-to-end slice, following existing project patterns.
- [ ] Add focused tests for normal behavior, validation, permissions, and
      school-data isolation where relevant.
- [ ] Run the relevant tests, then workspace lint, typecheck, and build.
- [ ] Manually verify the acceptance criteria with local test data.
- [ ] Record what changed, what was tested, and any known follow-up.

## Suggested project sequence

This order is provisional; adjust it when the module notes or new requirements
show different dependencies.

1. [ ] Turn every current SMS module note into a feature-level backlog.
2. [ ] Add upcoming features to the backlog only when their requirements and
       acceptance criteria are available.
3. [ ] Verify and complete shared foundations: schools, people, roles/access,
       authentication, audit, and account workflows.
4. [ ] Verify existing student, calendar, and library workflows against their
       notes; complete their gaps.
5. [ ] Build learning and daily-school workflows, following dependencies in
       their notes: academics, timetable, attendance, examinations/results,
       Digital Vault, and announcements/notifications.
6. [ ] Build remaining school services and school-life workflows: finance,
       assets/inventory, student activities, and discipline/welfare.
7. [ ] Complete administration and reporting workflows that remain, including
       the full requirements beyond the current foundations and dashboard stats.
8. [ ] Run full integration and release checks, verify backups and deployment,
       and confirm the product acceptance criteria before calling the project done.

## Upcoming features

- [ ] Record each newly agreed feature with its product note, user, expected
      behavior, acceptance criteria, and dependencies.
- [ ] Revisit the sequence above when new features change scope or priorities.
