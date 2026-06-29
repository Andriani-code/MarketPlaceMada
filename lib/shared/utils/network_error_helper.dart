/// Vérifie si une erreur est liée à un problème de connexion réseau.
bool _isNetworkError(dynamic error) {
  final message = error.toString().toLowerCase();

  // PostgrestException : vérifier le code d'erreur et le message
  // Note: PostgrestException n'a pas de propriété `status` directe
  if (error.toString().contains('PostgrestException')) {
    // Les codes réseau PostgREST incluent "NETWORK_ERROR" ou absence de réponse
    if (message.contains('network_error') ||
        message.contains('networking') ||
        message.contains('failed to connect') ||
        message.contains('timeout')) {
      return true;
    }
    return false;
  }

  // Patterns d'erreurs réseau courants
  final networkPatterns = [
    'sockettimeout', 'timeout', 'timed out',
    'connection refused', 'connection closed',
    'no internet', 'no network',
    'host unreachable', 'unreachable',
    'failed host lookup', 'cannot resolve',
    'dns lookup failed', 'lookup failed',
    'connexion', 'connectivity',
    'handshake error',
    'clientexception', 'http exception',
    'reset by peer', 'broken pipe',
    'socketexception', 'connection reset',
    'unexpectedly closed',
  ];

  return networkPatterns.any((pattern) => message.contains(pattern));
}

/// Retourne un message d'erreur adapté :
/// - "Pas de connexion internet" si c'est une erreur réseau
/// - Le [defaultMessage] sinon
String mapErrorToMessage(dynamic error, String defaultMessage) {
  if (_isNetworkError(error)) {
    return 'Pas de connexion internet.\nVérifiez votre réseau et réessayez.';
  }
  return defaultMessage;
}
