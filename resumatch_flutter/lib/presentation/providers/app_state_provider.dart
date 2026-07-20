import 'package:flutter/foundation.dart';
import '../../data/services/storage_service.dart';

class AppStateProvider with ChangeNotifier {
  final StorageService _storageService;
  bool _isOnboardingComplete = false;
  String? _toastMessage;

  AppStateProvider({required StorageService storageService})
      : _storageService = storageService;

  bool get isOnboardingComplete => _isOnboardingComplete;
  String? get toastMessage => _toastMessage;

  Future<void> loadOnboardingStatus() async {
    _isOnboardingComplete = await _storageService.isOnboardingComplete();
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    await _storageService.setOnboardingComplete();
    _isOnboardingComplete = true;
    notifyListeners();
  }

  void showToast(String message) {
    _toastMessage = message;
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 4000), () {
      _toastMessage = null;
      notifyListeners();
    });
  }

  void clearToast() {
    _toastMessage = null;
    notifyListeners();
  }
}
