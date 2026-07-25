import 'package:logger/logger.dart';

class AppLogger {
  AppLogger._internal();

  static final AppLogger _instance = AppLogger._internal();

  factory AppLogger() {
    return _instance;
  }

  final Logger _logger = Logger(
    printer: PrettyPrinter(),
  );

  void d(dynamic message) => _logger.d(message);

  void i(dynamic message) => _logger.i(message);

  void w(dynamic message) => _logger.w(message);

  void e(dynamic message, [dynamic error, StackTrace? stackTrace]) {
    _logger.e(message, error: error, stackTrace: stackTrace);
  }

  void t(dynamic message) => _logger.t(message);

  void f(dynamic message) => _logger.f(message);
}