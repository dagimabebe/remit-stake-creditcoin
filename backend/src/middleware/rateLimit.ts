import { Request, Response, NextFunction } from 'express';

export const rateLimit = (req: Request, res: Response, next: NextFunction) => {
  // Simple pass-through for demo
  next();
};
