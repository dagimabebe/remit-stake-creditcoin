import { createApp } from './app';
import { env } from './config/env';
import { logger } from './utils/logger';

export function startServer() {
  const app = createApp();
  const port = Number(env.PORT) || 3000;

  return app.listen(port, () => {
    logger.info(`Server running on port ${port}`);
  });
}
