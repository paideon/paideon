CREATE TEMP TABLE "_capability_map" ("old" TEXT, "new" TEXT);
INSERT INTO "_capability_map" VALUES
('people.read','students.profile.view'),
('people.sensitive.read','students.profile.view'),
('people.write','students.entry'),
('entry.coordinate','students.approve'),
('entry.use','students.entry'),
('accounts.manage','admin.accounts.manage'),
('school.manage','admin.structure.manage'),
('settings.manage','library.settings.manage'),
('access.manage','admin.access.manage'),
('audit.view','admin.activity.view'),
('library.catalog.read','library.catalog.search'),
('library.own.read','library.own.use'),
('library.desk','library.lend'),
('library.members.read','library.history.view'),
('library.manage','library.catalog.edit'),
('library.fines','library.fine.manage'),
('library.reports','library.report.view');

INSERT INTO "RoleCapability" ("id","roleId","capability")
SELECT gen_random_uuid()::TEXT, rc."roleId", map."new"
FROM "RoleCapability" rc JOIN "_capability_map" map ON map."old"=rc."capability"
ON CONFLICT ("roleId","capability") DO NOTHING;
DELETE FROM "RoleCapability" WHERE "capability" IN (SELECT "old" FROM "_capability_map");

INSERT INTO "CapabilityGrant" ("id","schoolId","userId","capability","scope","reason","expiresAt","grantedBy","grantedAt")
SELECT gen_random_uuid()::TEXT,g."schoolId",g."userId",map."new",g."scope",g."reason",g."expiresAt",g."grantedBy",g."grantedAt"
FROM "CapabilityGrant" g JOIN "_capability_map" map ON map."old"=g."capability"
ON CONFLICT ("userId","capability","scope") DO NOTHING;
DELETE FROM "CapabilityGrant" WHERE "capability" IN (SELECT "old" FROM "_capability_map");
