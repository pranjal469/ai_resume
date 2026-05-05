import 'package:flutter/foundation.dart';
import '../models/analysis_result.dart';
import '../services/groq_service.dart';

/// Central state controller for the analysis workflow.
/// Manages loading, results, and error state across all screens.
class AnalysisController extends ChangeNotifier {
  final GroqService _groqService;

  AnalysisController({required GroqService groqService})
      : _groqService = groqService;

  // --- State ---
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AnalysisResult? _result;
  AnalysisResult? get result => _result;

  String? _error;
  String? get error => _error;

  bool get hasResult => _result != null;

  // --- Actions ---

  /// Triggers the full analysis pipeline.
  Future<void> analyze({
    required String resumeText,
    required String jobDescription,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _result = await _groqService.analyzeResume(
        resumeText: resumeText,
        jobDescription: jobDescription,
      );
    } catch (e) {
      _error = e.toString();
      debugPrint('Analysis error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Clears the current analysis to start fresh.
  void reset() {
    _result = null;
    _error = null;
    _isLoading = false;
    notifyListeners();
  }
}
