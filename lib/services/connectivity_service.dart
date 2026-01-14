import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

/// Internet ulanishini tekshirish servisi
/// Bu servis real vaqtda internet holatini kuzatadi
class ConnectivityService extends ChangeNotifier {
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  
  bool _isConnected = false;  // Default false - tekshirilmaguncha
  bool _hasRealInternet = false;  // Default false - tekshirilmaguncha
  String _connectionType = 'Checking...';
  int? _pingMs;
  
  bool get isConnected => _isConnected && _hasRealInternet;
  bool get hasRealInternet => _hasRealInternet;
  String get connectionType => _connectionType;
  int? get pingMs => _pingMs;
  
  ConnectivityService() {
    _initConnectivity();
    _listenToConnectivityChanges();
  }

  /// Dastlabki ulanishni tekshirish
  Future<void> _initConnectivity() async {
    try {
      debugPrint('🚀 Initializing connectivity check...');
      final result = await _connectivity.checkConnectivity();
      debugPrint('📦 Initial connectivity result: $result');
      await _updateConnectionStatus(result);
    } catch (e) {
      debugPrint('❌ Connectivity check error: $e');
      _isConnected = false;
      _hasRealInternet = false;
      notifyListeners();
    }
  }

  /// Ulanish o'zgarishlarini tinglash
  void _listenToConnectivityChanges() {
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> results) async {
        await _updateConnectionStatus(results);
      },
    );
  }

  /// Ulanish holatini yangilash
  Future<void> _updateConnectionStatus(List<ConnectivityResult> results) async {
    debugPrint('🔄 Updating connection status...');
    debugPrint('📡 Connectivity results: $results');
    
    if (results.isEmpty || results.contains(ConnectivityResult.none)) {
      debugPrint('❌ No network connectivity');
      _isConnected = false;
      _hasRealInternet = false;
      _connectionType = 'None';
      _pingMs = null;
    } else {
      _isConnected = true;
      
      // Ulanish turini aniqlash
      if (results.contains(ConnectivityResult.wifi)) {
        _connectionType = 'WiFi';
      } else if (results.contains(ConnectivityResult.mobile)) {
        _connectionType = 'Mobile Data';
      } else if (results.contains(ConnectivityResult.ethernet)) {
        _connectionType = 'Ethernet';
      } else {
        _connectionType = 'Other';
      }
      
      debugPrint('📶 Connection type: $_connectionType');
      
      // Real internet ulanishini tekshirish
      _hasRealInternet = await checkRealInternetConnection();
    }
    
    debugPrint('📊 Final status - isConnected: $_isConnected, hasRealInternet: $_hasRealInternet');
    notifyListeners();
  }

  /// Real internet ulanishini tekshirish (ping qilish)
  Future<bool> checkRealInternetConnection() async {
    try {
      debugPrint('🔍 Checking real internet connection...');
      final stopwatch = Stopwatch()..start();
      
      // Bir nechta mashhur saytlarni tekshirish
      final List<String> testUrls = [
        'https://www.google.com',
        'https://www.cloudflare.com',
        'https://1.1.1.1',
      ];

      for (String url in testUrls) {
        try {
          debugPrint('🎯 Testing: $url');
          final response = await http.head(
            Uri.parse(url),
          ).timeout(
            const Duration(seconds: 5),
          );
          
          debugPrint('📊 Response code from $url: ${response.statusCode}');
          if (response.statusCode == 200 || response.statusCode == 301 || response.statusCode == 302) {
            stopwatch.stop();
            _pingMs = stopwatch.elapsedMilliseconds;
            debugPrint('✅ Internet available! Ping: ${_pingMs}ms');
            return true;
          }
        } catch (e) {
          debugPrint('❌ Failed to reach $url: $e');
          // Bu URL ishlamasa, keyingisiga o'tamiz
          continue;
        }
      }
      
      // Barcha URL'lar ishlamasa
      debugPrint('❌ All URLs failed!');
      _pingMs = null;
      return false;
    } catch (e) {
      debugPrint('Real internet check error: $e');
      _pingMs = null;
      return false;
    }
  }

  /// Qo'lda internet tekshirish
  Future<void> checkConnection() async {
    debugPrint('🔎 Manual connection check requested...');
    final result = await _connectivity.checkConnectivity();
    debugPrint('📦 Manual check result: $result');
    await _updateConnectionStatus(result);
  }

  /// Ping vaqtiga asoslangan ulanish sifatini baholash
  String getConnectionQuality() {
    if (_pingMs == null || !_hasRealInternet) {
      return 'No Internet';
    }
    
    if (_pingMs! < 100) {
      return 'Excellent';
    } else if (_pingMs! < 300) {
      return 'Good';
    } else if (_pingMs! < 600) {
      return 'Fair';
    } else {
      return 'Poor';
    }
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }
}
