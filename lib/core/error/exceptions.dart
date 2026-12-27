class AppNetworkException implements Exception {
  final String message;
  const AppNetworkException(this.message);

  @override
  String toString() => 'NetworkException: $message';
}
