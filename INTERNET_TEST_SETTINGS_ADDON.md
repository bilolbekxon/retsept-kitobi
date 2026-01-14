// Internet Test screen uchun import
import 'package:apk/pages/connectivity_test_page.dart';
import 'package:apk/services/connectivity_service.dart';

// Settings screen ichidagi Internet Test kartasini qo'shish
// SectionTitle(title: loc.appSettings) dan keyin qo'shing:

const SizedBox(height: 12),

// Internet Test
Consumer<ConnectivityService>(
  builder: (context, connectivity, _) {
    return SettingCard(
      icon: connectivity.isConnected ? Icons.wifi : Icons.wifi_off,
      title: 'Internet Test',
      subtitle: connectivity.isConnected 
        ? 'Internet ulangan (${connectivity.connectionType})' 
        : 'Internet yo\'q',
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ConnectivityTestPage(),
          ),
        );
      },
      gradient: LinearGradient(
        colors: connectivity.isConnected
          ? (isDark
            ? [const Color(0xFF4CAF50), const Color(0xFF66BB6A)]
            : [const Color(0xFF4CAF50), const Color(0xFF81C784)])
          : (isDark
            ? [const Color(0xFFE53935), const Color(0xFFEF5350)]
            : [const Color(0xFFF44336), const Color(0xFFEF5350)]),
      ),
    );
  },
),

const SizedBox(height: 12),
