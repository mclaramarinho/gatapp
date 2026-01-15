abstract class Logger {
  void info(String message);
  void warning(String message);
  void error(String message, [Exception? exception]);
}

class ConsoleLogger implements Logger {
  @override
  void info(String message) {
    print('[INFO]: $message');
  }

  @override
  void warning(String message) {
    print('[WARNING]: $message');
  }

  @override
  void error(String message, [Exception? exception]) {
    print('[ERROR]: $message');
    if (exception != null) {
      print('Exception: $exception');
    }
  }
}