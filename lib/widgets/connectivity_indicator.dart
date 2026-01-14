import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/connectivity_service.dart';

/// Internet holatini ko'rsatuvchi widget
class ConnectivityIndicator extends StatelessWidget {
  final bool showWhenConnected;
  final Widget? child;
  
  const ConnectivityIndicator({
    Key? key,
    this.showWhenConnected = false,
    this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityService>(
      builder: (context, connectivity, child) {
        // Agar ulangan bo'lsa va showWhenConnected false bo'lsa, hech narsa ko'rsatmaydi
        if (connectivity.isConnected && !showWhenConnected) {
          return child ?? const SizedBox.shrink();
        }

        return Material(
          color: connectivity.isConnected ? Colors.green : Colors.red,
          elevation: 4,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  connectivity.isConnected 
                    ? Icons.wifi 
                    : Icons.wifi_off,
                  color: Colors.white,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  connectivity.isConnected 
                    ? 'Internet ulangan (${connectivity.connectionType})'
                    : 'Internet yo\'q',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (connectivity.pingMs != null) ...[
                  const SizedBox(width: 8),
                  Text(
                    '${connectivity.pingMs}ms',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
      child: child,
    );
  }
}

/// Internet holati sahifasi (to'liq ekran)
class ConnectivityStatusPage extends StatelessWidget {
  const ConnectivityStatusPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Internet holati'),
        centerTitle: true,
      ),
      body: Consumer<ConnectivityService>(
        builder: (context, connectivity, _) {
          return RefreshIndicator(
            onRefresh: () => connectivity.checkConnection(),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Status Card
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: connectivity.isConnected
                            ? [Colors.green.shade400, Colors.green.shade600]
                            : [Colors.red.shade400, Colors.red.shade600],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          connectivity.isConnected 
                            ? Icons.wifi 
                            : Icons.wifi_off,
                          size: 80,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          connectivity.isConnected 
                            ? 'Internet ulangan' 
                            : 'Internet yo\'q',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          connectivity.isConnected 
                            ? 'Internet aloqasi mavjud' 
                            : 'Internet aloqasini tekshiring',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 24),
                
                // Details
                _buildDetailCard(
                  'Holat',
                  connectivity.isConnected ? 'Online' : 'Offline',
                  connectivity.isConnected ? Colors.green : Colors.red,
                  connectivity.isConnected ? Icons.check_circle : Icons.cancel,
                ),
                
                if (connectivity.isConnected) ...[
                  _buildDetailCard(
                    'Ulanish turi',
                    connectivity.connectionType,
                    Colors.blue,
                    Icons.router,
                  ),
                  
                  if (connectivity.pingMs != null)
                    _buildDetailCard(
                      'Ping',
                      '${connectivity.pingMs} ms',
                      Colors.purple,
                      Icons.speed,
                    ),
                  
                  _buildDetailCard(
                    'Sifat',
                    connectivity.getConnectionQuality(),
                    Colors.orange,
                    Icons.signal_cellular_alt,
                  ),
                ],
                
                const SizedBox(height: 24),
                
                // Info Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.blue.shade600,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Bu sahifani pastga torting yoki tugmani bosing',
                            style: TextStyle(
                              color: Colors.blue.shade800,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Refresh Button
                ElevatedButton.icon(
                  onPressed: () => connectivity.checkConnection(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Qayta tekshirish'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailCard(String title, String value, Color color, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
        ),
        trailing: Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ),
    );
  }
}
