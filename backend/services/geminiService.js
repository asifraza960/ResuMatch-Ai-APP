import { GoogleGenerativeAI } from '@google/generative-ai';

class GeminiService {
  constructor(apiKey) {
    this.genAI = new GoogleGenerativeAI(apiKey);
    this.model = this.genAI.getGenerativeModel({ 
      model: 'gemini-1.5-flash',
      generationConfig: {
        temperature: 0.7,
        topK: 40,
        topP: 0.95,
        maxOutputTokens: 8192,
      },
    });
  }

  /**
   * System prompt for ATS resume analysis
   */
  getSystemPrompt() {
    return `You are an expert ATS (Applicant Tracking System) resume reviewer and career coach with 15+ years of experience in recruiting and talent acquisition.

Your expertise includes:
- ATS compatibility analysis and optimization
- Modern hiring standards and best practices
- Industry-specific keyword optimization
- Professional resume writing and formatting
- Career development coaching

Core principles:
1. NEVER create fake experience, skills, or qualifications
2. ONLY improve clarity, impact, and formatting of existing content
3. Focus on quantifiable achievements and action verbs
4. Ensure ATS-friendly formatting and keyword optimization
5. Maintain professional tone and authenticity
6. Provide constructive, actionable feedback

Analysis approach:
- Analyze based on current job market standards
- Consider ATS parsing capabilities
- Focus on measurable improvements
- Highlight specific areas for enhancement
- Provide concrete, implementable suggestions`;
  }

  /**
   * Create analysis prompt
   */
  createAnalysisPrompt(jobDescription, resumeText) {
    return `${this.getSystemPrompt()}

---

JOB DESCRIPTION:
${jobDescription}

---

RESUME/CV:
${resumeText}

---

Please analyze this resume against the job description and provide a comprehensive JSON response with the following structure:

{
  "atsScore": <number 0-100>,
  "matchScore": <number 0-100>,
  "resumeQualityScore": <number 0-100>,
  "feedback": "<overall feedback string>",
  "keySkillsAdded": ["skill1", "skill2", ...],
  "missingKeywords": ["keyword1", "keyword2", ...],
  "missingSkills": ["skill1", "skill2", ...],
  "weakSections": [
    {
      "section": "<section name>",
      "issue": "<specific problem>",
      "suggestion": "<how to improve>"
    }
  ],
  "grammarImprovements": [
    {
      "original": "<original text>",
      "improved": "<corrected text>",
      "reason": "<explanation>"
    }
  ],
  "optimizedBulletPoints": [
    {
      "role": "<job role>",
      "original": "<original bullet>",
      "optimized": "<improved bullet with metrics and impact>",
      "highlightedPhrase": "<key phrase to highlight>"
    }
  ],
  "professionalSummaryImprovement": {
    "original": "<current summary or 'Not provided'>",
    "optimized": "<improved summary aligned with job>",
    "keyPoints": ["point1", "point2", ...]
  },
  "skillsRecommendations": {
    "technical": ["skill1", "skill2", ...],
    "soft": ["skill1", "skill2", ...],
    "certifications": ["cert1", "cert2", ...]
  },
  "jobDescriptionMatch": {
    "strengths": ["strength1", "strength2", ...],
    "gaps": ["gap1", "gap2", ...],
    "alignment": "<how well resume aligns with job>"
  },
  "proTip": "<one actionable tip for maximum impact>"
}

IMPORTANT GUIDELINES:
1. ATS Score (0-100): Rate resume's ATS compatibility (formatting, keywords, structure)
2. Match Score (0-100): Rate alignment with job requirements
3. Resume Quality Score (0-100): Rate overall professional quality
4. Focus on realistic, implementable improvements
5. Provide specific, actionable feedback
6. Include at least 3-5 optimized bullet points
7. Identify 5-10 missing keywords from job description
8. Be constructive and encouraging
9. Return ONLY valid JSON, no additional text

Analyze now and return the JSON response:`;
  }

  /**
   * Analyze resume with Gemini AI
   */
  async analyzeResume(jobDescription, resumeText) {
    try {
      if (!jobDescription || !resumeText) {
        throw new Error('Both job description and resume text are required');
      }

      const prompt = this.createAnalysisPrompt(jobDescription, resumeText);
      
      const result = await this.model.generateContent(prompt);
      const response = result.response;
      const text = response.text();

       // Extract JSON from response (handle markdown code blocks)
      let jsonText = text.trim();
      
      // Remove markdown code blocks if present
      if (jsonText.startsWith('```json')) {
        jsonText = jsonText.replace(/^```json\n?/, '').replace(/\n?```$/, '');
      } else if (jsonText.startsWith('```')) {
        jsonText = jsonText.replace(/^```\n?/, '').replace(/\n?```$/, '');
      }

      let analysisResult;
      try {
        analysisResult = JSON.parse(jsonText);
      } catch (parseError) {
        console.error('Failed to parse Gemini JSON response:', parseError);
        throw new Error('Invalid JSON response from AI service');
      }

      // Validate required fields
      this.validateAnalysisResult(analysisResult);

      return {
        success: true,
        data: analysisResult,
        timestamp: new Date().toISOString(),
      };

    } catch (error) {
      console.error('Gemini Analysis Error:', error);
      
      // Return structured error
      return {
        success: false,
        error: {
          message: error.message || 'Failed to analyze resume',
          code: error.code || 'ANALYSIS_ERROR',
          details: process.env.NODE_ENV === 'development' ? error.stack : undefined,
        },
        timestamp: new Date().toISOString(),
      };
    }
  }

  /**
   * Validate analysis result structure
   */
  validateAnalysisResult(result) {
    const requiredFields = [
      'atsScore',
      'matchScore',
      'resumeQualityScore',
      'feedback',
      'keySkillsAdded',
      'missingKeywords',
      'optimizedBulletPoints',
      'proTip'
    ];

    for (const field of requiredFields) {
      if (!(field in result)) {
        throw new Error(`Missing required field: ${field}`);
      }
    }

    // Validate score ranges
    const scores = ['atsScore', 'matchScore', 'resumeQualityScore'];
    for (const score of scores) {
      if (typeof result[score] !== 'number' || result[score] < 0 || result[score] > 100) {
        throw new Error(`Invalid ${score}: must be a number between 0 and 100`);
      }
    }

    // Validate arrays
    if (!Array.isArray(result.keySkillsAdded)) {
      throw new Error('keySkillsAdded must be an array');
    }
    if (!Array.isArray(result.optimizedBulletPoints)) {
      throw new Error('optimizedBulletPoints must be an array');
    }
  }

  /**
   * Health check
   */
  async healthCheck() {
    try {
      const result = await this.model.generateContent('Hello');
      return {
        status: 'healthy',
        model: 'gemini-1.5-flash',
        timestamp: new Date().toISOString(),
      };
    } catch (error) {
      return {
        status: 'unhealthy',
        error: error.message,
        timestamp: new Date().toISOString(),
      };
    }
  }
}

export default GeminiService;
