import { Queue } from 'bullmq';
import { redisConfig } from '../config/redis';

export const webhookQueue = new Queue('webhooks', { connection: redisConfig });

export const addToQueue = async (data: any) => {
  await webhookQueue.add('process-webhook', data);
};
