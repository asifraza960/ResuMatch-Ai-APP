import Joi from 'joi';

/**
 * Request validation schemas
 */
export const schemas = {
  analyzeResume: Joi.object({
    jobDescription: Joi.string()
      .min(50)
      .max(10000)
      .required()
      .messages({
        'string.empty': 'Job description is required',
        'string.min': 'Job description must be at least 50 characters',
        'string.max': 'Job description must not exceed 10,000 characters',
        'any.required': 'Job description is required',
      }),
    resumeText: Joi.string()
      .min(100)
      .max(20000)
      .required()
      .messages({
        'string.empty': 'Resume text is required',
        'string.min': 'Resume text must be at least 100 characters',
        'string.max': 'Resume text must not exceed 20,000 characters',
        'any.required': 'Resume text is required',
      }),
  }),
};

/**
 * Validation middleware factory
 */
export function validate(schema) {
  return (req, res, next) => {
    const { error, value } = schema.validate(req.body, {
      abortEarly: false,
      stripUnknown: true,
    });

    if (error) {
      const errors = error.details.map((detail) => ({
        field: detail.path.join('.'),
        message: detail.message,
      }));

      return res.status(400).json({
        success: false,
        error: {
          message: 'Validation failed',
          code: 'VALIDATION_ERROR',
          details: errors,
        },
        timestamp: new Date().toISOString(),
      });
    }

    // Replace req.body with validated and sanitized value
    req.body = value;
    next();
  };
}

/**
 * Sanitize text input
 */
export function sanitizeText(text) {
  if (!text || typeof text !== 'string') {
    return '';
  }

  // Remove control characters except newlines and tabs
  return text.replace(/[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]/g, '').trim();
}
