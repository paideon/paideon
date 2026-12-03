import { PrismaPg } from '@prisma/adapter-pg';
import * as bcrypt from 'bcryptjs';
import { PASSWORD_RULES } from '../../contracts/src/domains/auth/password-rules.ts';
import { SYSTEM_ROLES } from '../../contracts/src/domains/users/system-roles.ts';
import { PrismaClient } from '../generated/client/client';

const connectionString = process.env.DATABASE_URL;
if (!connectionString) throw new Error('DATABASE_URL must be set.');

const prisma = new PrismaClient({
  adapter: new PrismaPg({ connectionString }),
});

function envValue(name: string, fallback?: string): string {
  const value = process.env[name] ?? fallback;
  if (!value?.trim()) throw new Error(`Set ${name} before running the seed.`);
  return value.trim();
}

function passwordValue(name: string): string {
  const password = envValue(name);
  const failed = PASSWORD_RULES.filter((rule) => !rule.test(password)).map(
    (rule) => rule.label,
  );
  if (failed.length) {
    throw new Error(
      `${name} does not meet password rules: ${failed.join(', ')}`,
    );
  }
  return password;
}

const schoolCode = envValue('PAIDEON_SEED_SCHOOL_CODE', 'PAIDEON-DEMO');
const schoolName = envValue(
  'PAIDEON_SEED_SCHOOL_NAME',
  'Paideon Demonstration School',
);
const schoolSlug = envValue('PAIDEON_SEED_SCHOOL_SLUG', 'paideon-demo');
const superAdminEmail = envValue(
  'PAIDEON_SEED_SUPER_ADMIN_EMAIL',
).toLowerCase();
const librarianEmail = envValue('PAIDEON_SEED_LIBRARIAN_EMAIL').toLowerCase();
const superAdminPassword = passwordValue('PAIDEON_SEED_SUPER_ADMIN_PASSWORD');
const librarianPassword = passwordValue('PAIDEON_SEED_LIBRARIAN_PASSWORD');

async function ensureStaff(input: {
  schoolId: string;
  email: string;
  password: string;
  firstName: string;
  lastName: string;
}) {
  const existing = await prisma.user.findFirst({
    where: { schoolId: input.schoolId, email: input.email },
  });
  if (existing) return existing;

  const sequence = await prisma.paideonIdSequence.upsert({
    where: {
      schoolId_kind: { schoolId: input.schoolId, kind: 'STAFF' },
    },
    create: { schoolId: input.schoolId, kind: 'STAFF', lastNumber: 1 },
    update: { lastNumber: { increment: 1 } },
  });
  const number = String(sequence.lastNumber).padStart(5, '0');
  return prisma.user.create({
    data: {
      schoolId: input.schoolId,
      paideonId: `${schoolCode}-STF-${number}`,
      cardNumber: `${schoolCode}-LIB-F${number}`,
      email: input.email,
      emailVerified: true,
      password: await bcrypt.hash(input.password, 12),
      kind: 'STAFF',
      status: 'ACTIVE',
      firstName: input.firstName,
      lastName: input.lastName,
    },
  });
}

async function assignRole(schoolId: string, userId: string, roleKey: string) {
  const role = await prisma.accessRole.findUniqueOrThrow({
    where: { schoolId_key: { schoolId, key: roleKey } },
  });
  await prisma.memberRole.upsert({
    where: {
      userId_roleId_scope: {
        userId,
        roleId: role.id,
        scope: 'SCHOOL',
      },
    },
    update: {},
    create: {
      schoolId,
      userId,
      roleId: role.id,
      scope: 'SCHOOL',
      assignedBy: userId,
    },
  });
}

async function main() {
  const school = await prisma.school.upsert({
    where: { schoolCode },
    update: {},
    create: {
      schoolCode,
      name: schoolName,
      slug: schoolSlug,
      type: 'NATIONAL',
      medium: ['ENGLISH'],
    },
  });
  await prisma.schoolSettings.upsert({
    where: { schoolId: school.id },
    update: {},
    create: { schoolId: school.id },
  });
  await prisma.libraryConfig.upsert({
    where: { schoolId: school.id },
    update: {},
    create: { schoolId: school.id },
  });
  await prisma.schoolCalendarSettings.upsert({
    where: { schoolId: school.id },
    update: {},
    create: { schoolId: school.id },
  });

  for (const definition of SYSTEM_ROLES) {
    await prisma.accessRole.upsert({
      where: { schoolId_key: { schoolId: school.id, key: definition.key } },
      update: {},
      create: {
        schoolId: school.id,
        key: definition.key,
        name: definition.name,
        description: definition.description,
        isSystem: true,
        locked: definition.locked,
        defaultForKinds: [...definition.defaultForKinds],
        capabilities: {
          create: definition.capabilities.map((capability) => ({
            capability,
          })),
        },
      },
    });
  }

  const superAdmin = await ensureStaff({
    schoolId: school.id,
    email: superAdminEmail,
    password: superAdminPassword,
    firstName: 'Paideon',
    lastName: 'Administrator',
  });
  const librarian = await ensureStaff({
    schoolId: school.id,
    email: librarianEmail,
    password: librarianPassword,
    firstName: 'School',
    lastName: 'Librarian',
  });
  await assignRole(school.id, superAdmin.id, 'super-admin');
  await assignRole(school.id, librarian.id, 'librarian');
}

main()
  .catch((error: unknown) => {
    console.error(error);
    process.exitCode = 1;
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
