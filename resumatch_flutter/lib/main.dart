import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'data/services/storage_service.dart';
import 'data/services/api_service.dart';
import 'data/repositories/optimization_repository.dart';
import 'presentation/providers/app_state_provider.dart';
import 'presentation/providers/optimization_provider.dart';
import 'presentation/providers/wizard_provider.dart';
import 'presentation/screens/onboarding/onboarding_screen.dart';
import 'presentation/screens/dashboard/dashboard_screen.dart';
import 'presentation/screens/history/history_screen.dart';
import 'presentation/screens/step_job_post/step_job_post_screen.dart';
import 'presentation/screens/step_resume_upload/step_resume_upload_screen.dart';
import 'presentation/screens/processing/processing_screen.dart';
import 'presentation/screens/analysis_complete/analysis_complete_screen.dart';
import 'presentation/screens/comparison_view/comparison_view_screen.dart';
import 'presentation/screens/profile/profile_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables (with error handling)
  try {
    await dotenv.load(fileName: '.env');
  } catch (e) {
    // If .env file doesn't exist, continue with defaults
    print('Note: .env file not found, using default configuration');
  }

  runApp(const ResuMatchApp());
}

class ResuMatchApp extends StatefulWidget {
  const ResuMatchApp({super.key});

  @override
  State<ResuMatchApp> createState() => _ResuMatchAppState();
}

class _ResuMatchAppState extends State<ResuMatchApp> {
  late final GoRouter _router;
  late final StorageService _storageService;
  late final ApiService _apiService;
  late final OptimizationRepository _repository;

  @override
  void initState() {
    super.initState();
    _storageService = StorageService();
    _apiService = ApiService();
    _repository = OptimizationRepository(
      storageService: _storageService,
      apiService: _apiService,
    );

    // Create router once in initState
    _router = GoRouter(
      initialLocation: '/dashboard',
      routes: [
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const OnboardingScreen(),
        ),
        GoRoute(
          path: '/dashboard',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/history',
          builder: (context, state) => const HistoryScreen(),
        ),
        GoRoute(
          path: '/step-job-post',
          builder: (context, state) => const StepJobPostScreen(),
        ),
        GoRoute(
          path: '/step-resume-upload',
          builder: (context, state) => const StepResumeUploadScreen(),
        ),
        GoRoute(
          path: '/processing',
          builder: (context, state) => const ProcessingScreen(),
        ),
        GoRoute(
          path: '/analysis-complete',
          builder: (context, state) => const AnalysisCompleteScreen(),
        ),
        GoRoute(
          path: '/comparison-view',
          builder: (context, state) => const ComparisonViewScreen(),
        ),
        GoRoute(
          path: '/profile',
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AppStateProvider(storageService: _storageService)
            ..loadOnboardingStatus(),
        ),
        ChangeNotifierProvider(
          create: (_) => OptimizationProvider(repository: _repository)
            ..loadOptimizations(),
        ),
        ChangeNotifierProvider(
          create: (_) => WizardProvider(repository: _repository),
        ),
      ],
      child: MaterialApp.router(
        title: 'ResuMatch AI',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: _router,
      ),
    );
  }
}
