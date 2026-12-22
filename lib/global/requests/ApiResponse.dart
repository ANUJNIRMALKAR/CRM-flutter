class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;
  final Map<String, dynamic>? errors;
  final int? statusCode;
  final dynamic rawBody;
  final Map<String, dynamic>? rawJson;

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.errors,
    this.statusCode,
    this.rawBody,
    this.rawJson,
  });

  /// Extracts the first human-readable validation error message
  String get firstErrorMessage {
    if (errors != null && errors!.isNotEmpty) {
      final firstVal = errors!.values.first;
      if (firstVal is List && firstVal.isNotEmpty) {
        return firstVal.first.toString();
      }
      return firstVal.toString();
    }
    final lower = message.toLowerCase();
    if (message.contains('SQLSTATE[HY000]') ||
        lower.contains('access denied for user') ||
        lower.contains('connection refused')) {
      return 'Server is temporarily unavailable (database connection error). Please try again later.';
    }
    if (message.contains('SQLSTATE[23000]') ||
        message.contains('Duplicate entry') ||
        message.contains('Integrity constraint violation')) {
      if (lower.contains('pan_number') || lower.contains('pan_card')) {
        return 'This PAN card number is already registered with another account. Please enter your valid unique PAN card number.';
      }
      if (lower.contains('aadhaar')) {
        return 'This Aadhaar card number is already registered with another account.';
      }
      if (lower.contains('email')) {
        return 'This email address is already registered with another account.';
      }
      if (lower.contains('phone') || lower.contains('mobile')) {
        return 'This phone number is already registered with another account.';
      }
      return 'A conflict occurred with an existing account record. Please check your details.';
    }
    if (message.contains('SQLSTATE')) {
      return 'A server error occurred. Please try again later.';
    }
    return message;
  }
}
