import { initTRPC } from '@trpc/server';
import { Context } from './context';
import { demoRouter } from './routers/demo';
import { mtoRouter } from './routers/mto';
import { loanRouter } from './routers/loan';
import { corridorRouter } from './routers/corridor';

const t = initTRPC.context<Context>().create();

export const router = t.router;
export const publicProcedure = t.procedure;

export const appRouter = router({
  health: publicProcedure.query(() => 'ok'),
  demo: demoRouter,
  mto: mtoRouter,
  loan: loanRouter,
  corridor: corridorRouter
});

export type AppRouter = typeof appRouter;
