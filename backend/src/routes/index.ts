import { Router } from 'express';
import { healthRouter } from './health';
import { demoRouter } from './demo';
import { webhookRouter } from './webhook';

export const apiRouter = Router();

apiRouter.use('/health', healthRouter);
apiRouter.use('/demo', demoRouter);
apiRouter.use('/webhooks', webhookRouter);
