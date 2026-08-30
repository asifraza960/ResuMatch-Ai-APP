class ApiException implements Exception {
  final String message;
  final String code;
  final int? statusCode;
  final dynamic details;

  const ApiException({
    required this.message,
    required this.code,
    this.statusCode,
    this.details,
  });

  factory ApiException.fromResponse(Map<String, dynamic> response) {
    final error = response['error'] as Map<String, dynamic>?;
    return ApiException(
      message: (error?['message'] as String?) ?? response['message'] as String? ?? 'Unknown error occurred',
      code: (error?['code'] as String?) ?? response['code'] as String? ?? 'UNKNOWN_ERROR',
      statusCode: response['statusCode'] as int?,
      details: error?['details'],
    );
  }

  factory ApiException.networkError() {
    return const ApiException(
      message: 'Network error. Please check your internet connection.',
      code: 'NETWORK_ERROR',
    );
  }

  factory ApiException.timeout() {
    return const ApiException(
      message: 'Request timeout. Please try again.',
      code: 'TIMEOUT_ERROR',
    );
  }

  factory ApiException.rateLimitExceeded() {
    return const ApiException(
      message: 'Too many requests. Please try again later.',
      code: 'RATE_LIMIT_EXCEEDED',
      statusCode: 429,
    );
  }

  factory ApiException.serverError() {
    return const ApiException(
      message: 'Server error. Please try again later.',
      code: 'SERVER_ERROR',
      statusCode: 500,
    );
  }

  @override
  String toString() => 'ApiException: $message (Code: $code)';
}
