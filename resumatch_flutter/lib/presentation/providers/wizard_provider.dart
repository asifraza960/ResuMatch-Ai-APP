import 'package:flutter/foundation.dart';
import '../../core/errors/api_exception.dart';
import '../../data/models/analysis_result.dart';
import '../../data/repositories/optimization_repository.dart';

class WizardProvider with ChangeNotifier {
  final OptimizationRepository _repository;

  String _jobDescription = '';
  String _resumeText = '';
  String _resumeFileName = '';
  AnalysisResult? _analysisResult;
  bool _isProcessing = false;
  String? _errorMessage;

  WizardProvider({required OptimizationRepository repository})
      : _repository = repository;

  String get jobDescription => _jobDescription;
  String get resumeText => _resumeText;
  String get resumeFileName => _resumeFileName;
  AnalysisResult? get analysisResult => _analysisResult;
  bool get isProcessing => _isProcessing;
  String? get errorMessage => _errorMessage;

  void setJobDescription(String value) {
    _jobDescription = value;
    notifyListeners();
  }

  void setResumeText(String text, String fileName) {
    _resumeText = text;
    _resumeFileName = fileName;
    notifyListeners();
  }

  Future<void> analyzeResume() async {
    _isProcessing = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _analysisResult = await _repository.analyzeResume(
        jobDescription: _jobDescription,
        resumeText: _resumeText,
      );
    } on ApiException catch (e) {
      _errorMessage = e.message;
      rethrow;
    } catch (e) {
      _errorMessage = 'An unexpected error occurred during analysis.';
      rethrow;
    } finally {
      _isProcessing = false;
      notifyListeners();
    }
  }

  void reset() {
    _jobDescription = '';
    _resumeText = '';
    _resumeFileName = '';
    _analysisResult = null;
    _isProcessing = false;
    _errorMessage = null;
    notifyListeners();
  }

  void updateJobPost(String description) {
    _jobDescription = description;
    notifyListeners();
  }

  void updateResume(String text, {String? fileName}) {
    if (fileName != null) {
      _resumeFileName = fileName;
      _resumeText = text;
    } else {
      _resumeText = text;
      _resumeFileName = 'Pasted_Resume.txt';
    }
    notifyListeners();
  }
}
