import { AppError } from './AppError';

export function badRequest(message: string, details?: unknown) {
  return new AppError({ status: 400, code: 'BAD_REQUEST', message, details });
}

export function unauthorized(message: string, details?: unknown) {
  return new AppError({ status: 401, code: 'UNAUTHORIZED', message, details });
}

export function forbidden(message: string, details?: unknown) {
  return new AppError({ status: 403, code: 'FORBIDDEN', message, details });
}

export function notFound(message: string, details?: unknown) {
  return new AppError({ status: 404, code: 'NOT_FOUND', message, details });
}

export function internal(message: string, details?: unknown) {
  return new AppError({ status: 500, code: 'INTERNAL', message, details });
}
