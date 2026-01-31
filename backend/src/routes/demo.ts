import { Router } from 'express';
import { z } from 'zod';
import { validateBody } from '../middleware/validate';
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient();

export const demoRouter = Router();

const seedSchema = z.object({
  corridors: z
    .array(
      z.object({
        id: z.string(),
        name: z.string(),
        riskScore: z.number().int().min(0).max(100),
      }),
    )
    .default([{ id: 'US-MX', name: 'US-MX', riskScore: 10 }]),
});

demoRouter.post('/seed', validateBody(seedSchema), async (req, res, next) => {
  try {
    const { corridors } = req.body as z.infer<typeof seedSchema>;

    await Promise.all(
      corridors.map((c) =>
        prisma.corridor.upsert({
          where: { id: c.id },
          update: { name: c.name, riskScore: c.riskScore, active: true },
          create: { id: c.id, name: c.name, riskScore: c.riskScore, active: true },
        }),
      ),
    );

    res.json({ success: true, corridors: corridors.length });
  } catch (err) {
    next(err);
  }
});
