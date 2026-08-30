import { describe, it, before, after } from 'node:test';
import assert from 'node:assert/strict';
import request from 'supertest';

let app;

before(async () => {
  process.env.GEMINI_API_KEY = 'test-key-for-testing';
  process.env.NODE_ENV = 'test';
  process.env.ALLOWED_ORIGINS = 'http://localhost:3000,http://10.0.2.2:3000';
  const mod = await import('../server.js');
  app = mod.default;
});

after(() => {
  // Cleanup if needed
});

describe('Backend API', () => {
  it('should return server info on GET /', async () => {
    const res = await request(app).get('/');
    assert.equal(res.status, 200);
    assert.equal(res.body.name, 'ResuMatch AI Backend');
    assert.ok(res.body.endpoints.health);
    assert.ok(res.body.endpoints.analyze);
  });

  it('should return health status on GET /health', async () => {
    const res = await request(app).get('/health');
    assert.equal(res.status, 200);
    assert.equal(res.body.status, 'ok');
    assert.ok(res.body.server);
    assert.ok(res.body.gemini);
  });

  it('should reject POST /api/analyze with missing fields', async () => {
    const res = await request(app)
      .post('/api/analyze')
      .send({});

    assert.equal(res.status, 400);
    assert.equal(res.body.success, false);
  });

  it('should reject POST /api/analyze with short job description', async () => {
    const res = await request(app)
      .post('/api/analyze')
      .send({
        jobDescription: 'short',
        resumeText: 'a'.repeat(100),
      });

    assert.equal(res.status, 400);
  });

  it('should return 404 for unknown routes', async () => {
    const res = await request(app).get('/nonexistent');
    assert.equal(res.status, 404);
    assert.equal(res.body.success, false);
    assert.equal(res.body.error.code, 'NOT_FOUND');
  });
});
