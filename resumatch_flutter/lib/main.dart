import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:animations/animations.dart';
import 'core/config/api_config.dart';
import 'core/theme/app_theme.dart';
import 'data/services/storage_service.dart';
import 'data/services/api_service.dart';
import 'data/repositories/optimization_repository.dart';
import 'presentation/providers/app_state_provider.dart';
import 'presentation/providers/optimization_provider.dart';
import 'presentation/providers/wizard_provider.dart';
import 'presentation/screens/splash/splash_screen.dart';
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

  await dotenv.load(fileName: '.env');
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
    _apiService = ApiService(baseUrl: ApiConfig.baseUrl);
    _repository = OptimizationRepository(
      storageService: _storageService,
      apiService: _apiService,
    );

    // Create router once in initState with animated transitions
    _router = GoRouter(
      initialLocation: '/splash',
      routes: [
        GoRoute(
          path: '/splash',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const SplashScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        ),
        GoRoute(
          path: '/onboarding',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const OnboardingScreen(),
            transitionsBuilder: _sharedAxisTransition,
          ),
        ),
        GoRoute(
          path: '/dashboard',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const DashboardScreen(),
            transitionsBuilder: _sharedAxisTransition,
          ),
        ),
        GoRoute(
          path: '/history',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const HistoryScreen(),
            transitionsBuilder: _sharedAxisTransition,
          ),
        ),
        GoRoute(
          path: '/step-job-post',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const StepJobPostScreen(),
            transitionsBuilder: _sharedAxisTransition,
          ),
        ),
        GoRoute(
          path: '/step-resume-upload',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const StepResumeUploadScreen(),
            transitionsBuilder: _sharedAxisTransition,
          ),
        ),
        GoRoute(
          path: '/processing',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const ProcessingScreen(),
            transitionsBuilder: _fadeThrough,
          ),
        ),
        GoRoute(
          path: '/analysis-complete',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const AnalysisCompleteScreen(),
            transitionsBuilder: _fadeThrough,
          ),
        ),
        GoRoute(
          path: '/comparison-view',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const ComparisonViewScreen(),
            transitionsBuilder: _sharedAxisTransition,
          ),
        ),
        GoRoute(
          path: '/profile',
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const ProfileScreen(),
            transitionsBuilder: _sharedAxisTransition,
          ),
        ),
      ],
    );
  }

  // Shared axis transition (Material motion)
  Widget _sharedAxisTransition(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return SharedAxisTransition(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      transitionType: SharedAxisTransitionType.horizontal,
      child: child,
    );
  }

  // Fade through transition
  Widget _fadeThrough(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeThroughTransition(
      animation: animation,
      secondaryAnimation: secondaryAnimation,
      child: child,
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
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: _router,
      ),
    );
  }
}
