import { describe, it, expect } from 'vitest';
import request from 'supertest';
import { createApp } from '../app';

describe('POST /api/webhooks/mto', () => {
  it('validates payload', async () => {
    const app = createApp();
    const res = await request(app).post('/api/webhooks/mto').send({});
    expect(res.status).toBe(400);
  });
});
