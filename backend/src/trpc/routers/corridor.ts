import { router, publicProcedure } from '../router';
import { z } from 'zod';

export const corridorRouter = router({
  list: publicProcedure.query(async ({ ctx }) => {
    return ctx.prisma.corridor.findMany({
        where: { active: true }
    });
  }),
});
