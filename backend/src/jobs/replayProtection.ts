import Redis from 'ioredis';
import { redisConfig } from '../config/redis';

const redis = new Redis(redisConfig);

export const checkReplay = async (id: string): Promise<boolean> => {
  const exists = await redis.get(`replay:${id}`);
  if (exists) return true;
  
  await redis.set(`replay:${id}`, '1', 'EX', 86400); // 24h expiry
  return false;
};
