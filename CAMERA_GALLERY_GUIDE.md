# 📸 Kamera va Galereya Integratsiyasi

## ✅ Bajarilgan O'zgarishlar

### 1. Paketlar qo'shildi (pubspec.yaml)
```yaml
path_provider: ^2.1.1          # Fayl yo'llarini boshqarish
permission_handler: ^11.3.1    # Ruxsatlarni so'rash
gallery_saver: ^2.3.2          # Galereyaga saqlash
```

### 2. Android Ruxsatlari (AndroidManifest.xml)
```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE"/>
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" android:maxSdkVersion="32"/>
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES"/>
<uses-feature android:name="android.hardware.camera" android:required="false"/>
```

### 3. iOS Ruxsatlari (Info.plist)
```xml
<key>NSCameraUsageDescription</key>
<string>Rasm olish uchun kameraga ruxsat kerak</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Rasmlarni saqlash uchun galereyaga ruxsat kerak</string>
<key>NSPhotoLibraryAddUsageDescription</key>
<string>Rasmlarni galereyaga saqlash uchun ruxsat kerak</string>
```

### 4. Yangi sahifa yaratildi
📁 `lib/pages/camera_gallery_page.dart`

## 🚀 Ishlatish

### 1. Paketlarni o'rnatish
```bash
flutter pub get
```

### 2. Sahifani import qilish
```dart
import 'package:apk/pages/camera_gallery_page.dart';
```

### 3. Sahifaga o'tish
```dart
// main.dart yoki boshqa sahifada
Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => const CameraGalleryPage(),
  ),
);
```

## 🎯 Funksiyalar

### ✨ Asosiy imkoniyatlar:
- **📷 Kamera orqali rasm olish** - Tugmani bosish bilan kamera ochiladi
- **💾 Avtomatik saqlash** - Rasm galereyaga avtomatik saqlanadi
- **📱 Galereyadan tanlash** - Mavjud rasmlarni tanlash
- **🖼️ Rasmlarni ko'rish** - Grid ko'rinishida rasmlar
- **🔍 Kattalashtirish** - Rasmni bosib kattalashtirish mumkin
- **🗑️ O'chirish** - Rasmni uzoq bosib o'chirish

### 📱 Interfeys:
```
┌──────────────────────────┐
│  Kamera & Galereya       │
├──────────────────────────┤
│  [📷 Rasm olish] [📂 Galereyadan] │
├──────────────────────────┤
│  ┌──┐ ┌──┐ ┌──┐         │
│  │🖼️│ │🖼️│ │🖼️│         │
│  └──┘ └──┘ └──┘         │
│  ┌──┐ ┌──┐ ┌──┐         │
│  │🖼️│ │🖼️│ │🖼️│         │
│  └──┘ └──┘ └──┘         │
└──────────────────────────┘
```

## 📝 Kod Namunasi

### Main.dart ga qo'shish:
```dart
import 'package:flutter/material.dart';
import 'pages/camera_gallery_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kamera Demo',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bosh sahifa'),
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const CameraGalleryPage(),
              ),
            );
          },
          icon: const Icon(Icons.camera_alt),
          label: const Text('Kameraga o\'tish'),
        ),
      ),
    );
  }
}
```

## 🔧 Sozlamalar

### Album nomini o'zgartirish:
```dart
// camera_gallery_page.dart da
await GallerySaver.saveImage(
  photo.path,
  albumName: 'MyApp', // Bu yerda nom o'zgartiring
);
```

### Rasm sifatini sozlash:
```dart
final XFile? photo = await _picker.pickImage(
  source: ImageSource.camera,
  imageQuality: 85, // 0-100 (85 tavsiya etiladi)
);
```

### Grid kataklar sonini o'zgartirish:
```dart
GridView.builder(
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3, // Bu yerda sonni o'zgartiring (2, 3, 4...)
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
  ),
  ...
)
```

## ⚠️ Muhim Eslatmalar

1. **Android 13+**: `READ_MEDIA_IMAGES` ruxsati kerak
2. **iOS**: Info.plist da tavsiflar bo'lishi shart
3. **Real qurilmada sinash**: Kamera emulyatorda ishlamasligi mumkin
4. **Ruxsatlar**: Birinchi ishga tushirishda ruxsat so'raladi

## 🐛 Muammolarni Hal Qilish

### 1. Rasm saqlanmayapti
```dart
// Ruxsatlarni tekshiring
final status = await Permission.photos.status;
if (status.isDenied) {
  await Permission.photos.request();
}
```

### 2. Kamera ochilmayapti
```dart
// Kamera ruxsatini tekshiring
final cameraStatus = await Permission.camera.status;
if (!cameraStatus.isGranted) {
  await Permission.camera.request();
}
```

### 3. Android da muammo
AndroidManifest.xml da barcha ruxsatlar borligini tekshiring.

### 4. iOS da muammo
Info.plist da barcha NSUsageDescription kalitlari borligini tekshiring.

## 📚 Qo'shimcha Resurslar

- [Image Picker Documentation](https://pub.dev/packages/image_picker)
- [Gallery Saver Documentation](https://pub.dev/packages/gallery_saver)
- [Permission Handler Documentation](https://pub.dev/packages/permission_handler)

## 🎨 Customization Imkoniyatlari

Sahifani o'zingiz xohlaganingizcha sozlashingiz mumkin:
- Ranglarni o'zgartirish
- Tugmalar dizaynini o'zgartirish
- Qo'shimcha funksiyalar qo'shish (filter, crop, va h.k.)
- Rasmlarni serverga yuklash

---

✅ **Tayyor!** Endi ilovangizda kamera va galereya to'liq ishlaydi.
