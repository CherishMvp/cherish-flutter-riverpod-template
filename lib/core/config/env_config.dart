class EnvConfig {
  static const String envName = String.fromEnvironment('ENV_NAME', defaultValue: 'dev');
  static const String baseUrl = String.fromEnvironment('BASE_URL', defaultValue: 'https://api.dev.cherish.com');

  static bool get isDev => envName == 'dev';
  static bool get isProd => envName == 'prod';
}
