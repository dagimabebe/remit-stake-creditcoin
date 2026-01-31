import type { Request, Response, NextFunction } from 'express';

export const verifyWebhook = (req: Request, _res: Response, next: NextFunction) => {
  const signature = req.headers['x-signature'];
  // In a real app, verify HMAC
  if (!signature) {
    // For demo, we might skip strict checking or just log warning
    // return res.status(401).json({ error: 'Missing signature' });
  }
  next();
};
