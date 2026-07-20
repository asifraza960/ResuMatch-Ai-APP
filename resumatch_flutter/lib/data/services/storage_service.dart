import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/optimization_item.dart';

class StorageService {
  static const String _optimizationsKey = 'resumatch_optimizations';
  static const String _onboardingKey = 'resumatch_onboarding_done';

  Future<List<OptimizationItem>> loadOptimizations() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonString = prefs.getString(_optimizationsKey);
      if (jsonString == null) return [];

      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((e) => OptimizationItem.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  Future<void> saveOptimizations(List<OptimizationItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = json.encode(items.map((e) => e.toJson()).toList());
    await prefs.setString(_optimizationsKey, jsonString);
  }

  Future<bool> isOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }

  Future<void> setOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }
}
