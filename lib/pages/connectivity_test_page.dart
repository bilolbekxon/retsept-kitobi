import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:apk/services/connectivity_service.dart';
import 'package:apk/widgets/connectivity_indicator.dart';
import 'package:apk/utils/app_localizations.dart';

/// Internet holatini test qilish sahifasi
class ConnectivityTestPage extends StatelessWidget {
  const ConnectivityTestPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(loc.internetTest),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Main content
          const ConnectivityStatusPage(),
          
          // Floating indicator
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ConnectivityIndicator(
              showWhenConnected: false,
            ),
          ),
        ],
      ),
      floatingActionButton: Consumer<ConnectivityService>(
        builder: (context, connectivity, _) {
          return FloatingActionButton.extended(
            onPressed: () async {
              await connectivity.checkConnection();
              
              if (!context.mounted) return;
              
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      Icon(
                        connectivity.isConnected 
                          ? Icons.check_circle 
                          : Icons.error,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        connectivity.isConnected 
                          ? loc.internetConnected
                          : loc.internetDisconnected,
                      ),
                    ],
                  ),
                  backgroundColor: connectivity.isConnected 
                    ? Colors.green 
                    : Colors.red,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.refresh),
            label: Text(loc.test),
            backgroundColor: connectivity.isConnected 
              ? Colors.green 
              : Colors.red,
          );
        },
      ),
    );
  }
}

/// Connectivity status page widget
class ConnectivityStatusPage extends StatelessWidget {
  const ConnectivityStatusPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    
    return Consumer<ConnectivityService>(
      builder: (context, connectivity, _) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                connectivity.isConnected
                    ? Icons.wifi
                    : Icons.wifi_off,
                size: 100,
                color: connectivity.isConnected
                    ? Colors.green
                    : Colors.red,
              ),
              const SizedBox(height: 20),
              Text(
                connectivity.isConnected
                    ? loc.internetConnected
                    : loc.internetDisconnected,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
