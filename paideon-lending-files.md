# Files behind the lending cycle

Login → add book → add copy → find member → checkout → return → reload. Read top to bottom and tick as you go.

## 1. Setup and startup

- [0 ] `README.md`: how to run
- [0 ] `package.json`: the pnpm commands
- [0 ] `pnpm-workspace.yaml`
- [0 ] `nx.json`: build order
- [0 ] `apps/api/package.json`
- [0 ] `apps/portal/package.json`
- [0 ] `.env`: your settings, never commit it
- [0 ] `infrastructure/docker/docker-compose.yml`: database container

## 2. Database

- [ ] `packages/database/prisma/schema.prisma`: all tables; start here
- [ ] `packages/database/prisma/seed.ts`: created your two logins
- [ ] `packages/database/prisma.config.ts`
- [ ] `packages/database/prisma/migrations/20261208230000_initial_schema/migration.sql`: migration
- [ ] `packages/database/prisma/migrations/20261208232140_add_student_approval_workflow/migration.sql`: migration
- [ ] `packages/database/prisma/migrations/20261209000000_align_capability_names/migration.sql`: migration
- [ ] `packages/database/prisma/migrations/20261210000000_library_settings_and_fines/migration.sql`: migration
- [ ] `packages/database/prisma/migrations/20261210050000_school_calendar_dates/migration.sql`: migration
- [ ] `packages/database/src/index.ts`

## 3. API startup

- [ ] `apps/api/src/main.ts`: server start
- [ ] `apps/api/src/app/app.module.ts`: plugs modules together
- [ ] `apps/api/src/modules/prisma/prisma.module.ts`
- [ ] `apps/api/src/modules/prisma/prisma.service.ts`: database connection
- [ ] `apps/api/src/common/pipes/zod-validation.pipe.ts`: checks request data

## 4. Login: screen

- [ 0 ] `apps/portal/src/app/page.tsx`: first page
- [ 0 ] `apps/portal/src/app/layout.tsx`
- [ 0 ] `apps/portal/src/app/(auth)/login/page.tsx`
- [ 0 ] `apps/portal/src/components/auth/LoginView.tsx`
- [ ] `apps/portal/src/components/auth/LoginForm.tsx`: the form
- [ 0 ] `apps/portal/src/components/common/SessionRedirect.tsx`
- [ ] `apps/portal/src/lib/api.ts`: every request and token refresh
- [ ] `apps/portal/src/lib/form-errors.ts`
- [ ] `apps/portal/src/lib/routes.ts`

## 5. Login: server

- [ ] `apps/api/src/modules/auth/auth.module.ts`
- [ ] `apps/api/src/modules/auth/auth.controller.ts`: login, me, refresh
- [ ] `apps/api/src/modules/auth/auth.service.ts`: login logic
- [ ] `apps/api/src/modules/auth/account-security.service.ts`
- [ ] `apps/api/src/modules/auth/strategies/jwt.strategy.ts`
- [ ] `apps/api/src/modules/auth/strategies/jwt-refresh.strategy.ts`
- [ ] `apps/api/src/modules/auth/guards/jwt-auth.guard.ts`
- [ ] `apps/api/src/modules/auth/guards/jwt-refresh.guard.ts`
- [ ] `apps/api/src/modules/auth/decorators/current-user.decorator.ts`
- [ ] `apps/api/src/modules/auth/types/jwt-payload.type.ts`

## 6. Permissions and audit

- [ ] `apps/api/src/modules/access/access.module.ts`
- [ ] `apps/api/src/modules/access/require-capability.decorator.ts`
- [ ] `apps/api/src/modules/access/capability.guard.ts`: blocks users without permission
- [ ] `apps/api/src/modules/access/access.service.ts`: works out permissions
- [ ] `apps/api/src/modules/access/scope.ts`
- [ ] `apps/api/src/modules/audit/audit.module.ts`
- [ ] `apps/api/src/modules/audit/audit.service.ts`

## 7. After login: layout and home

- [ ] `apps/portal/src/app/(app)/layout.tsx`
- [ ] `apps/portal/src/components/common/AppFrame.tsx`: the signed-in shell
- [ ] `apps/portal/src/hooks/useCurrentUser.tsx`
- [ ] `apps/portal/src/lib/nav.ts`: menu
- [ ] `apps/portal/src/lib/breadcrumbs.ts`
- [ ] `apps/portal/src/lib/capabilities.ts`
- [ ] `apps/portal/src/components/common/RequireCapability.tsx`
- [ ] `apps/portal/src/components/common/ForbiddenState.tsx`
- [ ] `apps/portal/src/components/common/UserMenu.tsx`
- [ ] `apps/portal/src/app/(app)/home/page.tsx`
- [ ] `apps/portal/src/components/home/HomeTiles.tsx`
- [ ] `apps/portal/src/components/home/HomeBadge.tsx`
- [ ] `apps/portal/src/components/home/DueSoonList.tsx`
- [ ] `apps/portal/src/components/home/LibraryDeskStats.tsx`
- [ ] `apps/portal/src/lib/format.ts`

## 8. Library: screens

- [ ] `apps/portal/src/app/(app)/library/books/layout.tsx`
- [ ] `apps/portal/src/app/(app)/library/books/page.tsx`
- [ ] `apps/portal/src/app/(app)/library/members/layout.tsx`
- [ ] `apps/portal/src/app/(app)/library/members/page.tsx`
- [ ] `apps/portal/src/app/(app)/library/checkout/layout.tsx`
- [ ] `apps/portal/src/app/(app)/library/checkout/page.tsx`
- [ ] `apps/portal/src/app/(app)/library/return/layout.tsx`
- [ ] `apps/portal/src/app/(app)/library/return/page.tsx`

## 9. Library: server (the heart)

- [ ] `apps/api/src/modules/library/library.module.ts`
- [ ] `apps/api/src/modules/library/library.controller.ts`: the routes
- [ ] `apps/api/src/modules/library/dto/library.dto.ts`: request shapes
- [ ] `apps/api/src/modules/library/library.service.ts`: the rules: listBooks, addCopy, searchMembers, memberDetail, checkout, return
- [ ] `apps/api/src/modules/library/library-fines.ts`: late fines on return

## 10. Shared types (contracts)

- [ ] `packages/contracts/src/domains/auth/auth-requests.ts`
- [ ] `packages/contracts/src/domains/auth/session.ts`
- [ ] `packages/contracts/src/constants/auth.ts`
- [ ] `packages/contracts/src/domains/users/current-user.ts`
- [ ] `packages/contracts/src/domains/users/capability.ts`: permission names
- [ ] `packages/contracts/src/domains/users/capability-registry.ts`
- [ ] `packages/contracts/src/domains/users/system-roles.ts`: what a librarian may do
- [ ] `packages/contracts/src/domains/users/person-kind.ts`
- [ ] `packages/contracts/src/domains/users/account-status.ts`
- [ ] `packages/contracts/src/domains/library/settings.ts`
- [ ] `packages/contracts/src/domains/library/loan.ts`
- [ ] `packages/contracts/src/domains/library/fine.ts`
- [ ] `packages/contracts/src/index.ts`: export list, skim

## 11. Look and feel (read last)

- [ ] `packages/ui/src/components/layout/AuthShell.tsx`
- [ ] `packages/ui/src/components/layout/AppShell.tsx`
- [ ] `packages/ui/src/components/layout/Sidebar.tsx`
- [ ] `packages/ui/src/components/layout/Topbar.tsx`
- [ ] `packages/ui/src/components/layout/Container.tsx`
- [ ] `packages/ui/src/components/layout/ThemeToggle.tsx`
- [ ] `packages/ui/src/components/navigation/NavLink.tsx`
- [ ] `packages/ui/src/components/navigation/Breadcrumb.tsx`
- [ ] `packages/ui/src/components/overlays/Drawer.tsx`
- [ ] `packages/ui/src/components/overlays/DropDownMenu.tsx`
- [ ] `packages/ui/src/components/atoms/Button.tsx`
- [ ] `packages/ui/src/components/atoms/ButtonLink.tsx`
- [ ] `packages/ui/src/components/atoms/Avatar.tsx`
- [ ] `packages/ui/src/components/atoms/Spinners/BeatLoader.tsx`
- [ ] `packages/ui/src/components/forms/Input.tsx`
- [ ] `packages/ui/src/components/forms/PasswordInput.tsx`
- [ ] `packages/ui/src/components/forms/FormErrorMessage.tsx`
- [ ] `packages/ui/src/components/typography/Heading.tsx`
- [ ] `packages/ui/src/components/typography/Text.tsx`
- [ ] `packages/ui/src/components/typography/InlineLink.tsx`
- [ ] `packages/ui/src/components/notifications/Alert.tsx`
- [ ] `packages/ui/src/components/page-states/LoadingScreen.tsx`
- [ ] `packages/ui/src/components/page-states/ErrorState.tsx`
- [ ] `packages/ui/src/components/icons/Icon.tsx`
- [ ] `packages/ui/src/components/icons/registry.ts`
- [ ] `packages/ui/src/components/icons/brand/BrandMark.tsx`
- [ ] `apps/portal/src/app/global.css`
- [ ] `apps/portal/src/app/tokens.css`
- [ ] `apps/portal/tailwind.config.js`
- [ ] `apps/portal/next.config.js`

## You can skip

- `packages/ui/src/utilities/cn.ts`: about 5,800 generated lines. Don't read or edit it.
- The `people`, `me`, `school`, `stats`, `calendar` and `storage` API modules: they load at startup but aren't the focus of this cycle.
- Test files (`*.spec.ts`), lock files and `generated/` folders.
