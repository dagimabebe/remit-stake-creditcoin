import { Router } from 'express';
import { z } from 'zod';
import { verifyWebhook } from '../middleware/verifyWebhook';
import { rateLimit } from '../middleware/rateLimit';
import { validateBody } from '../middleware/validate';
import { checkReplay } from '../jobs/replayProtection';
import { badRequest } from '../errors/httpErrors';

export const webhookRouter = Router();

const mtoWebhookSchema = z.object({
  transactionId: z.string().min(1),
  amount: z.number().positive(),
  currency: z.string().min(1),
  senderId: z.string().min(1),
  recipientId: z.string().min(1),
  corridor: z.string().min(1),
  timestamp: z.string().min(1),
});

webhookRouter.post('/mto', rateLimit, verifyWebhook, validateBody(mtoWebhookSchema), async (req, res, next) => {
  try {
    const body = req.body as z.infer<typeof mtoWebhookSchema>;
    const replayed = await checkReplay(body.transactionId);
    if (replayed) return next(badRequest('Duplicate transactionId'));

    res.json({ received: true });
  } catch (err) {
    next(err);
  }
});
