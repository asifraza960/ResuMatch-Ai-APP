import 'package:flutter/foundation.dart';
import '../../data/models/optimization_item.dart';
import '../../data/repositories/optimization_repository.dart';

class OptimizationProvider with ChangeNotifier {
  final OptimizationRepository _repository;
  List<OptimizationItem> _items = [];
  bool _isLoading = false;

  OptimizationProvider({required OptimizationRepository repository})
      : _repository = repository;

  List<OptimizationItem> get items => _items;
  bool get isLoading => _isLoading;

  Future<void> loadOptimizations() async {
    _isLoading = true;
    notifyListeners();

    _items = await _repository.getOptimizations();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addOptimization(OptimizationItem item) async {
    await _repository.saveOptimization(item);
    await loadOptimizations();
  }

  OptimizationItem? getItemById(String id) {
    try {
      return _items.firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }
}
