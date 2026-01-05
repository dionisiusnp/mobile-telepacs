class Config {
  static final Config _instance = Config._internal();

  factory Config() => _instance;

  Config._internal();

  final String baseUrl = "https://7ae6c7c2a73a.ngrok-free.app";
}
