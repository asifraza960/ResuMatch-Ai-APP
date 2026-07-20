import 'package:flutter/foundation.dart';
import '../../data/models/analysis_result.dart';
import '../../data/repositories/optimization_repository.dart';

class WizardProvider with ChangeNotifier {
  final OptimizationRepository _repository;

  String _jobDescription = '';
  String _resumeText = '';
  String _resumeFileName = 'Resume_Alex_Chen.pdf';
  AnalysisResult? _analysisResult;
  bool _isProcessing = false;

  WizardProvider({required OptimizationRepository repository})
      : _repository = repository;

  String get jobDescription => _jobDescription;
  String get resumeText => _resumeText;
  String get resumeFileName => _resumeFileName;
  AnalysisResult? get analysisResult => _analysisResult;
  bool get isProcessing => _isProcessing;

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
    notifyListeners();

    _analysisResult = await _repository.analyzeResume(
      jobDescription: _jobDescription,
      resumeText: _resumeText,
    );

    _isProcessing = false;
    notifyListeners();
  }

  void reset() {
    _jobDescription = '';
    _resumeText = '';
    _resumeFileName = 'Resume_Alex_Chen.pdf';
    _analysisResult = null;
    _isProcessing = false;
    notifyListeners();
  }

  void updateJobPost(String description) {
    _jobDescription = description;
    notifyListeners();
  }

  void updateResume(String value) {
    if (value.contains('.pdf') ||
        value.contains('.docx') ||
        value.contains('.doc')) {
      // It's a file name
      _resumeFileName = value;
    } else {
      // It's resume text
      _resumeText = value;
    }
    notifyListeners();
  }
}
