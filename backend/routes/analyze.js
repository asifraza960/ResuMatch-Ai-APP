import express from 'express';
import { validate, schemas, sanitizeText } from '../middleware/validation.js';
import { strictLimiter } from '../middleware/rateLimiter.js';
import { asyncHandler } from '../middleware/errorHandler.js';

const router = express.Router();

/**
 * POST /api/analyze
 * Analyze resume against job description
 */
export function createAnalyzeRouter(geminiService) {
  router.post(
    '/',
    strictLimiter,
    validate(schemas.analyzeResume),
    asyncHandler(async (req, res) => {
      const { jobDescription, resumeText } = req.body;

      // Sanitize inputs
      const sanitizedJobDesc = sanitizeText(jobDescription);
      const sanitizedResume = sanitizeText(resumeText);

      // Validate sanitized inputs
      if (!sanitizedJobDesc || !sanitizedResume) {
        return res.status(400).json({
          success: false,
          error: {
            message: 'Invalid input after sanitization',
            code: 'INVALID_INPUT',
          },
          timestamp: new Date().toISOString(),
        });
      }

      // Call Gemini service
      const result = await geminiService.analyzeResume(
        sanitizedJobDesc,
        sanitizedResume
      );

      // Return result
      if (result.success) {
        return res.status(200).json(result);
      } else {
        return res.status(500).json(result);
      }
    })
  );

  return router;
}
