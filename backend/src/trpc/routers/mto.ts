import { router, publicProcedure } from '../router';
import { z } from 'zod';

export const mtoRouter = router({
  webhook: publicProcedure
    .input(z.object({
      transactionId: z.string(),
      amount: z.number(),
      currency: z.string(),
      senderId: z.string(),
      recipientId: z.string(),
      corridor: z.string(),
      timestamp: z.string()
    }))
    .mutation(async ({ input, ctx }) => {
      // 1. Verify webhook signature (handled by middleware in real app, simulated here)
      
      // 2. Store event
      await ctx.prisma.eventLedger.create({
        data: {
          type: 'REMITTANCE_WEBHOOK',
          payload: input,
          corridorId: input.corridor
        }
      });

      // 3. Trigger LTV recalculation (async job in prod, sync here for demo)
      // Logic would go here or via service
      
      return { received: true };
    }),
});
