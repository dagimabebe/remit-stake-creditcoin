import { router, publicProcedure } from '../router';
import { z } from 'zod';

export const loanRouter = router({
  eligibility: publicProcedure
    .input(z.object({ userId: z.string() }))
    .query(async ({ input, ctx }) => {
      const user = await ctx.prisma.user.findUnique({ where: { id: input.userId } });
      if (!user) return { eligible: false, reason: "User not found" };
      
      return { 
        eligible: user.currentLTV > 0, 
        maxAmount: user.creditLimit,
        ltv: user.currentLTV 
      };
    }),
    
  borrow: publicProcedure
    .input(z.object({ userId: z.string(), amount: z.number() }))
    .mutation(async ({ input, ctx }) => {
        // Validation logic
        return { success: true, txHash: "0x..." };
    })
});
