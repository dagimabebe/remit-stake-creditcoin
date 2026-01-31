import { Request, Response, NextFunction } from 'express';

export const walletAuth = (req: Request, res: Response, next: NextFunction) => {
  // Check for SIWE signature or similar
  next();
};
