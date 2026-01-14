# Internet Tekshirish Funksiyasi

## 📱 Qo'shilgan yangi xususiyatlar

Internet holatini real vaqtda kuzatish va tekshirish funksiyalari qo'shildi!

### ✨ Xususiyatlar

1. **Real-time monitoring** - Internet holati avtomatik kuzatiladi
2. **Ping test** - Serverga ulanish tezligi tekshiriladi (ms)
3. **Connection type** - WiFi, Mobile Data, Ethernet aniqlanadi
4. **Connection quality** - Excellent, Good, Fair, Poor bahosi
5. **Visual indicator** - Ekranda internet holati ko'rsatiladi
6. **Manual check** - Qo'lda tekshirish imkoniyati

---

## 🚀 Qanday ishlatish

### 1. Test sahifasini ochish

Test sahifasini ochish uchun istalgan joydan:

\`\`\`dart
import 'package:apk/pages/connectivity_test_page.dart';

// Navigator bilan ochish
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const ConnectivityTestPage()),
);
\`\`\`

### 2. Indicator qo'shish

Istalgan sahifaga internet holat ko'rsatkichi qo'shish:

\`\`\`dart
import 'package:apk/widgets/connectivity_indicator.dart';

// Sahifa ustiga qo'yish
Stack(
  children: [
    YourPageContent(),
    
    // Faqat internet yo'q bo'lganda ko'rsatadi
    Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ConnectivityIndicator(
        showWhenConnected: false, // true qilsangiz doim ko'rsatadi
      ),
    ),
  ],
)
\`\`\`

### 3. Provider orqali holat tekshirish

Kodda internet holatini tekshirish:

\`\`\`dart
import 'package:provider/provider.dart';
import 'package:apk/services/connectivity_service.dart';

// Widget ichida
Widget build(BuildContext context) {
  final connectivity = Provider.of<ConnectivityService>(context);
  
  if (!connectivity.isConnected) {
    return Text('Internet yo\'q!');
  }
  
  return Text('Internet ulangan (${connectivity.connectionType})');
}

// Yoki Consumer bilan
Consumer<ConnectivityService>(
  builder: (context, connectivity, child) {
    return Column(
      children: [
        Text('Status: ${connectivity.isConnected ? "Online" : "Offline"}'),
        Text('Type: ${connectivity.connectionType}'),
        if (connectivity.pingMs != null)
          Text('Ping: ${connectivity.pingMs}ms'),
        Text('Quality: ${connectivity.getConnectionQuality()}'),
      ],
    );
  },
)
\`\`\`

### 4. Qo'lda tekshirish

\`\`\`dart
final connectivity = Provider.of<ConnectivityService>(context, listen: false);

// Internet holatini tekshirish
await connectivity.checkConnection();

// Natijani olish
if (connectivity.isConnected) {
  print('Internet ulangan!');
  print('Ping: ${connectivity.pingMs}ms');
} else {
  print('Internet yo\'q!');
}
\`\`\`

---

## 📁 Qo'shilgan fayllar

\`\`\`
lib/
  ├── services/
  │   └── connectivity_service.dart    # Asosiy servis
  ├── widgets/
  │   └── connectivity_indicator.dart  # UI komponentlar
  └── pages/
      └── connectivity_test_page.dart  # Test sahifasi
\`\`\`

---

## 🔧 Sozlamalar

### Android

\`android/app/src/main/AndroidManifest.xml\` da ruxsatlar allaqachon bor:

\`\`\`xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
\`\`\`

### iOS

\`ios/Runner/Info.plist\` da qo'shimcha sozlash kerak emas (allaqachon connectivity_plus sozlangan).

---

## 📊 API

### ConnectivityService

\`\`\`dart
class ConnectivityService extends ChangeNotifier {
  bool get isConnected;           // Internet ulangan-yo'qligi
  bool get hasRealInternet;       // Real internet bor-yo'qligi
  String get connectionType;      // WiFi, Mobile, Ethernet
  int? get pingMs;                // Ping vaqti (millisekund)
  
  Future<void> checkConnection(); // Qo'lda tekshirish
  String getConnectionQuality();  // Sifatni baholash
}
\`\`\`

---

## 🎨 UI Komponentlar

### ConnectivityIndicator

Oddiy indicator - faqat internet yo'q bo'lsa ko'rsatadi:

\`\`\`dart
ConnectivityIndicator()
\`\`\`

Doim ko'rsatadigan indicator:

\`\`\`dart
ConnectivityIndicator(showWhenConnected: true)
\`\`\`

### ConnectivityStatusPage

To'liq sahifa - barcha ma'lumotlar bilan:

\`\`\`dart
const ConnectivityStatusPage()
\`\`\`

---

## 🧪 Test qilish

1. Ilovani ishga tushiring
2. Test sahifasiga o'ting
3. WiFi/Mobile data ni o'chiring va yoqing
4. Holat real vaqtda yangilanishini ko'ring
5. "Qayta tekshirish" tugmasini bosing
6. Ping va sifat ko'rsatkichlarini tekshiring

---

## 💡 Misollar

### Login sahifasida

\`\`\`dart
void login() async {
  final connectivity = Provider.of<ConnectivityService>(context, listen: false);
  
  if (!connectivity.isConnected) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Internet yo\'q'),
        content: Text('Login qilish uchun internetga ulanish kerak'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
    return;
  }
  
  // Login jarayoni...
}
\`\`\`

### API so'rovlarida

\`\`\`dart
Future<void> fetchData() async {
  final connectivity = Provider.of<ConnectivityService>(context, listen: false);
  
  await connectivity.checkConnection();
  
  if (!connectivity.isConnected) {
    throw Exception('Internet yo\'q');
  }
  
  // API so'rovi...
}
\`\`\`

---

## 🐛 Muammolar va yechimlar

### Problem: Provider topilmayapti
**Yechim:** `main.dart` da `ConnectivityService` provider qo'shilganligini tekshiring

### Problem: Internet bor, lekin "yo'q" deb ko'rsatyapti  
**Yechim:** Firewall yoki VPN ishlatayotgan bo'lsangiz, test URL'lari (Google, Cloudflare) bloklangan bo'lishi mumkin

### Problem: Ping juda baland
**Yechim:** Bu normal - mobile internet yoki uzoq serverlar uchun 500-1000ms bo'lishi mumkin

---

## 📝 Notes

- Service avtomatik ravishda connection o'zgarishlarini kuzatadi
- Provider pattern ishlatilgani uchun butun ilovada bir joydan boshqariladi
- Battery efficient - faqat zarur bo'lganda tekshiradi
- Offline-first strategiyalar uchun ideal

---

## 🎯 Keyingi qadamlar

Agar qo'shimcha funksiyalar kerak bo'lsa:

1. **Offline queue** - Internet qaytganda so'rovlarni yuborish
2. **Download speed test** - Tezlikni o'lchash
3. **Connection history** - Ulanish tarixini saqlash
4. **Custom alerts** - Maxsus bildirishnomalar

Bu funksiyalarni qo'shish kerakmi? Aytasiz! 🚀
