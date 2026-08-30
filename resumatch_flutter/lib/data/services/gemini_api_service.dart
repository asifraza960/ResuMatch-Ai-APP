import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../core/config/api_config.dart';
import '../../core/errors/api_exception.dart';
import '../models/analysis_result.dart';

class GeminiApiService {
  late final Dio _dio;

  GeminiApiService({String? baseUrl}) {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl ?? ApiConfig.baseUrl,
      connectTimeout: ApiConfig.connectTimeout,
      receiveTimeout: ApiConfig.receiveTimeout,
      sendTimeout: ApiConfig.sendTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));

    if (kDebugMode) {
      _dio.interceptors.add(LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
      ));
    }
  }

  /// Analyze resume with Gemini AI
  Future<AnalysisResult> analyzeResume({
    required String jobDescription,
    required String resumeText,
  }) async {
    try {
      final response = await _dio.post(
        '/api/analyze',
        data: {
          'jobDescription': jobDescription,
          'resumeText': resumeText,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;

        if (data['success'] == true) {
          final analysisData = data['data'] as Map<String, dynamic>;
          return AnalysisResult.fromJson(analysisData);
        } else {
          throw ApiException.fromResponse(data);
        }
      } else {
        throw ApiException.serverError();
      }
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw ApiException(
        message: 'Failed to analyze resume: ${e.toString()}',
        code: 'ANALYSIS_ERROR',
      );
    }
  }

  /// Health check
  Future<Map<String, dynamic>> healthCheck() async {
    try {
      final response = await _dio.get('/health');
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Handle Dio errors
  ApiException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException.timeout();

      case DioExceptionType.connectionError:
        return ApiException.networkError();

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final data = error.response?.data;

        if (statusCode == 429) {
          return ApiException.rateLimitExceeded();
        }

        if (data is Map<String, dynamic>) {
          return ApiException.fromResponse({
            ...data,
            'statusCode': statusCode,
          });
        }

        return ApiException(
          message: 'Server error: ${error.message}',
          code: 'BAD_RESPONSE',
          statusCode: statusCode,
        );

      case DioExceptionType.cancel:
        return const ApiException(
          message: 'Request was cancelled',
          code: 'REQUEST_CANCELLED',
        );

      default:
        return ApiException(
          message: error.message ?? 'Unknown error occurred',
          code: 'UNKNOWN_ERROR',
        );
    }
  }

  /// Close dio client
  void dispose() {
    _dio.close();
  }
}
