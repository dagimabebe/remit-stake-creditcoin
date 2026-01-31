import { router, publicProcedure } from '../router';
import { z } from 'zod';
import { ethers } from 'ethers';

// Mock dependencies (in real app, import from services)
const LTV_MAX = 85;

export const demoRouter = router({
  deposit: publicProcedure
    .input(z.object({
      userId: z.string(),
      amount: z.number(),
      corridorId: z.string()
    }))
    .mutation(async ({ input, ctx }) => {
      // 1. Log event
      await ctx.prisma.eventLedger.create({
        data: {
          type: 'REMITTANCE',
          payload: input,
          userId: input.userId,
          corridorId: input.corridorId
        }
      });

      // 2. Update user stats
      const user = await ctx.prisma.user.upsert({
        where: { id: input.userId },
        update: {
          totalRemitted: { increment: input.amount },
          remittanceCount: { increment: 1 }
        },
        create: {
          id: input.userId,
          totalRemitted: input.amount,
          remittanceCount: 1
        }
      });

      // 3. Recalculate LTV (Simplified)
      const newLTV = Math.min(LTV_MAX, 20 + (user.remittanceCount * 5)); 
      
      // 4. Update Credit Limit
      const average = user.totalRemitted / user.remittanceCount;
      const creditLimit = (average * newLTV) / 100;

      await ctx.prisma.user.update({
        where: { id: input.userId },
        data: {
          currentLTV: newLTV,
          creditLimit: creditLimit
        }
      });

      return { success: true, ltv: newLTV, creditLimit };
    }),

  ltv: publicProcedure
    .input(z.object({ userId: z.string() }))
    .query(async ({ input, ctx }) => {
      const user = await ctx.prisma.user.findUnique({ where: { id: input.userId } });
      return user ? { ltv: user.currentLTV, creditLimit: user.creditLimit } : { ltv: 0, creditLimit: 0 };
    }),

  seed: publicProcedure.mutation(async ({ ctx }) => {
     // Seed corridors
     await ctx.prisma.corridor.create({
         data: {
             name: "US-MX",
             riskScore: 10,
             active: true
         }
     });
     return { success: true };
  })
});
