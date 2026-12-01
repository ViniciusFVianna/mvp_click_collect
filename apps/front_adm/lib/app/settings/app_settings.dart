import 'package:flutter/foundation.dart';

enum Environment { dev, qa, prod }

class AppSettings {
  final Environment environment;
  final String baseUrl;

  const AppSettings({
    this.environment = Environment.dev,
    this.baseUrl = defaultBaseUrl,
  });

  static const String defaultBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://services.kvsoftware.com.br/click-collect',
  );

  static Uri get apiBaseUri {
    const configuredBaseUrl = String.fromEnvironment('API_BASE_URL');
    if (configuredBaseUrl.isNotEmpty) {
      return Uri.parse(configuredBaseUrl);
    }
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return Uri.parse('https://services.kvsoftware.com.br/click-collect');
    }
    return Uri.parse(defaultBaseUrl);
  }

  static Uri resolveApiUri(Uri baseUri, String path) {
    final normalizedBaseUri = baseUri.path.endsWith('/')
        ? baseUri
        : baseUri.replace(path: '${baseUri.path}/');
    return normalizedBaseUri.resolve(path);
  }

  static Uri get baseUrlUri => apiBaseUri;
}
