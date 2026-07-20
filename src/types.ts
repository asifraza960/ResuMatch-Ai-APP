export interface OptimizedBullet {
  role: string;
  original: string;
  optimized: string;
  highlightedPhrase: string;
}

export interface AnalysisResult {
  matchScore: number;
  feedback: string;
  keySkillsAdded: string[];
  optimizedBulletPoints: OptimizedBullet[];
  proTip: string;
}

export interface OptimizationItem {
  id: string;
  role: string;
  company: string;
  matchScore: number;
  date: string;
  logo: string;
  jobDescription: string;
  resumeText: string;
  result: AnalysisResult;
}
