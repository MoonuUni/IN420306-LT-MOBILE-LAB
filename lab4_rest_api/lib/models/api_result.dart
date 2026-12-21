/// Result of an auth API call (register/login).
class ApiResult {
  final bool success;
  final String message;
  final Map<String, dynamic>? data;

  const ApiResult({required this.success, required this.message, this.data});

  /// Display name returned by the login endpoint, if any.
  String? get userName => (data?['Name'] ?? data?['name']) as String?;

  /// Access token returned by the login endpoint, if any.
  String? get token => (data?['Token'] ?? data?['token']) as String?;
}
