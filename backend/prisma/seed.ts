import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

async function main() {
  await prisma.corridor.upsert({
    where: { id: 'US-MX' },
    update: { name: 'US-MX', riskScore: 10, active: true },
    create: { id: 'US-MX', name: 'US-MX', riskScore: 10, active: true },
  });
}

main()
  .catch((err) => {
    console.error(err);
    process.exitCode = 1;
  })
  .finally(async () => {
    await prisma.$disconnect();
  });
