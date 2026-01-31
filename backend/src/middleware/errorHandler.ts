import type { Request, Response, NextFunction } from 'express';
import { AppError } from '../errors/AppError';
import { logger } from '../utils/logger';

export function errorHandler(err: unknown, _req: Request, res: Response, _next: NextFunction) {
  if (err instanceof AppError) {
    return res.status(err.status).json({
      error: err.code,
      message: err.message,
      details: err.details,
    });
  }

  logger.error(err instanceof Error ? err.stack || err.message : String(err));
  res.status(500).json({
    error: 'INTERNAL',
    message: 'Unexpected error',
  });
}
