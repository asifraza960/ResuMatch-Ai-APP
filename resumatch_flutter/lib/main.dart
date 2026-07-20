import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'data/services/storage_service.dart';
import 'data/services/api_service.dart';
import 'data/repositories/optimization_repository.dart';
import 'presentation/providers/app_state_provider.dart';
import 'presentation/providers/optimization_provider.dart';
import 'presentation/providers/wizard_provider.dart';
import 'presentation/screens/onboarding/onboarding_screen.dart';
import 'presentation/screens/dashboard/dashboard_screen.dart';

void main() {
  runApp(const ResuMatchApp());
}

class ResuMatchApp extends StatelessWidget {
  const ResuMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    final storageService = StorageService();
    final apiService = ApiService();
    final repository = OptimizationRepository(
      storageService: storageService,
      apiService: apiService,
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AppStateProvider(storageService: storageService)
            ..loadOnboardingStatus(),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              OptimizationProvider(repository: repository)..loadOptimizations(),
        ),
        ChangeNotifierProvider(
          create: (_) => WizardProvider(repository: repository),
        ),
      ],
      child: Consumer<AppStateProvider>(
        builder: (context, appState, _) {
          return MaterialApp(
            title: 'ResuMatch AI',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            home: appState.isOnboardingComplete
                ? const DashboardScreen()
                : const OnboardingScreen(),
          );
        },
      ),
    );
  }
}
