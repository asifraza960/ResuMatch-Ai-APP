import '../models/optimization_item.dart';
import '../models/analysis_result.dart';
import '../models/optimized_bullet.dart';
import '../services/storage_service.dart';
import '../services/api_service.dart';

class OptimizationRepository {
  final StorageService _storageService;
  final ApiService _apiService;

  OptimizationRepository({
    required StorageService storageService,
    required ApiService apiService,
  })  : _storageService = storageService,
        _apiService = apiService;

  Future<List<OptimizationItem>> getOptimizations() async {
    final items = await _storageService.loadOptimizations();
    if (items.isEmpty) {
      return _getDefaultOptimizations();
    }
    return items;
  }

  Future<void> saveOptimization(OptimizationItem item) async {
    final items = await getOptimizations();
    items.insert(0, item);
    await _storageService.saveOptimizations(items);
  }

  Future<AnalysisResult> analyzeResume({
    required String jobDescription,
    required String resumeText,
  }) async {
    return await _apiService.analyzeResume(
      jobDescription: jobDescription,
      resumeText: resumeText,
    );
  }

  List<OptimizationItem> _getDefaultOptimizations() {
    return [
      OptimizationItem(
        id: 'google-spm',
        role: 'Senior Product Manager',
        company: 'Google',
        matchScore: 92,
        date: 'Oct 24, 2023',
        logo:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuDk9BYAtiENljNjCui2Tkvza4a_VDj8PlgafWc53fRov52rmY9540T7TBWzjygR6DRFW54oS0BTLG9PsVriMOJJBRyECfjLjKWbc0lpQ0Gv6MYt6Yi1ERF3mmKWt3kXZrqv3PAiPkEDwvE4xG9mC4l575zBVZDFTc4sFYbjBlMkxWMso0GgWEWrK0iR0wAoDPgW8FdetFBaLvGOA-RwWiJmQazpZCVXA9NQfhQlgzbnA64aDMySt2NJ5Q',
        jobDescription: 'Senior Product Manager for Google Cloud',
        resumeText: 'Alex Chen resume',
        result: AnalysisResult(
          atsScore: 90,
          matchScore: 92,
          resumeQualityScore: 91,
          feedback:
              'Exceptional alignment! Your technical background matches Google Cloud\'s product manager requirements perfectly.',
          keySkillsAdded: [
            'Python',
            'Product Roadmap',
            'Stakeholder Alignment'
          ],
          missingKeywords: ['Cloud Architecture', 'Kubernetes'],
          missingSkills: ['GCP Certification'],
          weakSections: [],
          grammarImprovements: [],
          optimizedBulletPoints: [
            OptimizedBullet(
              role: 'Senior Product Manager',
              original: 'Managed product lifecycle.',
              optimized:
                  'Directed the end-to-end product lifecycle for cloud SaaS products, increasing market share by 25%.',
              highlightedPhrase: 'Directed the end-to-end product lifecycle',
            ),
          ],
          proTip:
              'Try highlighting your experience with cross-functional leadership under complex tech stacks.',
        ),
      ),
      OptimizationItem(
        id: 'stripe-swe',
        role: 'Software Engineer',
        company: 'Stripe',
        matchScore: 88,
        date: 'Oct 22, 2023',
        logo:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuB-GsctXwWD1DY-aH9tAZEQWe-d7r9rAPKGbIwrGt5OSX0mDyrC5l5WuceSDg9vG73QYhkd2gNVB2_YN0ZMMNFAWodLsvzJB1ZnlX1Jh3nmG9qeDdu-tZQ4obr5iIg5GBJ64hMJEMCx8XsgVe7Gu5MTUDCv3Yu_Po56vcS88uiXG63swydK7ypb_MR_iBmCchDx62htOCZ3AGMoXFtbWWPTUsGophYSAPaJxvdI1CO88G4GLMDRvryolQ',
        jobDescription: 'Software Engineer at Stripe',
        resumeText: 'Alex Chen resume',
        result: AnalysisResult(
          atsScore: 86,
          matchScore: 88,
          resumeQualityScore: 87,
          feedback:
              'Your engineering background matches Stripe\'s high technical bar.',
          keySkillsAdded: ['Billing APIs', 'Microservices', 'Scalability'],
          missingKeywords: ['Payment Processing', 'Fraud Detection'],
          missingSkills: ['Stripe API'],
          weakSections: [],
          grammarImprovements: [],
          optimizedBulletPoints: [
            OptimizedBullet(
              role: 'Senior Product Manager',
              original: 'Worked with engineering teams.',
              optimized:
                  'Architected microservices billing system supporting 10M+ daily requests with 99.99% availability.',
              highlightedPhrase: 'Architected microservices billing system',
            ),
          ],
          proTip:
              'Incorporate more metric improvements to your developer workflows.',
        ),
      ),
      OptimizationItem(
        id: 'airbnb-ux',
        role: 'UX Designer',
        company: 'Airbnb',
        matchScore: 85,
        date: 'Oct 20, 2023',
        logo:
            'https://lh3.googleusercontent.com/aida-public/AB6AXuBes2aE9R5nRONGWBFt2rbNjZf9DlTwo6IF33bJtI4NFzw1yEicGL1ixFJ3k0qQJFAWuX761Xbg3rCev27-jr3g52cqWHgfpRLjQ42-0oyNGoRr1ZlBXQo73tMHdQW3fGq6_9i2XTxWJSCSM03Pg_85kR0gFINQYrVd6KuCHU0EQNwJpQw2Na9an3mp60RkBPGTb5JpnC4suj9UfKIYMRklWTVJ09FKutY_tgZYrJhwJ_vOhc6JDrRkfw',
        jobDescription: 'UX Designer at Airbnb',
        resumeText: 'Alex Chen resume',
        result: AnalysisResult(
          atsScore: 83,
          matchScore: 85,
          resumeQualityScore: 84,
          feedback:
              'Highly creative profile. We suggest adding more user testing details.',
          keySkillsAdded: ['Prototyping', 'User Experience', 'User Testing'],
          missingKeywords: ['Figma', 'Sketch', 'Design System'],
          missingSkills: ['Interaction Design'],
          weakSections: [],
          grammarImprovements: [],
          optimizedBulletPoints: [
            OptimizedBullet(
              role: 'Senior Product Manager',
              original: 'Looked at user data to improve product.',
              optimized:
                  'Iterated designs based on quantitative user data, driving a 30% increase in checkout conversions.',
              highlightedPhrase: 'driving a 30% increase in checkout',
            ),
          ],
          proTip:
              'Make sure you include links to interactive Figma prototype previews.',
        ),
      ),
    ];
  }
}
