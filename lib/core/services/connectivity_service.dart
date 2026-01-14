import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;

/// Internet Connectivity Service
/// Internet mavjudligini tekshiradi
class ConnectivityService {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  final _controller = StreamController<bool>.broadcast();

  Stream<bool> get connectionStream => _controller.stream;
  bool _hasConnection = true;

  bool get hasConnection => _hasConnection;

  /// Initialize connectivity monitoring
  void initialize() {
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> results) async {
        final hasInternet = await checkConnection();
        _updateConnectionStatus(hasInternet);
      },
    );

    // Initial check
    checkConnection().then((hasInternet) {
      _updateConnectionStatus(hasInternet);
    });
  }

  /// Check actual internet connection (not just network)
  Future<bool> checkConnection() async {
    try {
      // First check connectivity
      final results = await _connectivity.checkConnectivity();
      
      if (results.isEmpty || results.first == ConnectivityResult.none) {
        return false;
      }

      // Then check actual internet by pinging a reliable server
      final response = await http.get(
        Uri.parse('https://www.google.com'),
      ).timeout(
        const Duration(seconds: 5),
        onTimeout: () {
          throw TimeoutException('Connection timeout');
        },
      );

      return response.statusCode == 200;
    } catch (e) {
      print('❌ Connection check failed: $e');
      return false;
    }
  }

  void _updateConnectionStatus(bool hasConnection) {
    _hasConnection = hasConnection;
    _controller.add(hasConnection);
    print(hasConnection 
        ? '✅ Internet mavjud' 
        : '❌ Internet yo\'q');
  }

  void dispose() {
    _connectivitySubscription?.cancel();
    _controller.close();
  }
}

/// TimeoutException
class TimeoutException implements Exception {
  final String message;
  TimeoutException(this.message);
  
  @override
  String toString() => message;
}
