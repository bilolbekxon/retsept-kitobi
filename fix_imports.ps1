# ===== BARCHA IMPORT PATHLARNI AVTOMATIK TUZATISH =====
# PowerShell Script

Write-Host "🔧 Import pathlarni tuzatish boshlandi..." -ForegroundColor Cyan

$libPath = "C:\Users\bilol\OneDrive\Desktop\apk\lib"

# Barcha o'zgarishlar
$replacements = @{
    # Services
    "import '../services/auth_service.dart';" = "import 'package:apk/features/auth/services/auth_service.dart';"
    "import '../../services/auth_service.dart';" = "import 'package:apk/features/auth/services/auth_service.dart';"
    "import '../services/firestore_service.dart';" = "import 'package:apk/core/services/firestore_service.dart';"
    "import '../../services/firestore_service.dart';" = "import 'package:apk/core/services/firestore_service.dart';"
    "import '../services/storage_service.dart';" = "import 'package:apk/core/services/storage_service.dart';"
    "import '../services/settings_service.dart';" = "import 'package:apk/core/services/settings_service.dart';"
    "import '../services/rating_service.dart';" = "import 'package:apk/core/services/rating_service.dart';"
    
    # Models - Profile
    "import '../models/user_settings.dart';" = "import 'package:apk/features/profile/models/user_settings.dart';"
    "import '../models/user_profile.dart';" = "import 'package:apk/features/profile/models/user_profile.dart';"
    "import '../models/avatar_option.dart';" = "import 'package:apk/features/profile/models/avatar_option.dart';"
    
    # Models - Recipe
    "import '../models/recipe.dart';" = "import 'package:apk/features/recipes/models/recipe.dart';"
    "import '../../models/recipe.dart';" = "import 'package:apk/features/recipes/models/recipe.dart';"
    
    # Models - Leaderboard
    "import '../models/user_rating.dart';" = "import 'package:apk/features/leaderboard/models/user_rating.dart';"
    
    # Screens
    "import 'signin_screen.dart';" = "import 'package:apk/features/auth/screens/signin_screen.dart';"
    "import '../screens/recipe_detail_screen.dart';" = "import 'package:apk/features/recipes/screens/recipe_detail_screen.dart';"
    "import '../screens/add_recipe_screen.dart';" = "import 'package:apk/features/recipes/screens/add_recipe_screen.dart';"
    "import '../screens/edit_recipe_screen.dart';" = "import 'package:apk/features/recipes/screens/edit_recipe_screen.dart';"
    "import 'recipe_detail_screen.dart';" = "import 'package:apk/features/recipes/screens/recipe_detail_screen.dart';"
    "import 'add_recipe_screen.dart';" = "import 'package:apk/features/recipes/screens/add_recipe_screen.dart';"
    "import 'edit_recipe_screen.dart';" = "import 'package:apk/features/recipes/screens/edit_recipe_screen.dart';"
}

# Barcha Dart fayllarni topish
$dartFiles = Get-ChildItem -Path $libPath -Filter "*.dart" -Recurse -File

$totalFiles = 0
$updatedFiles = 0

foreach ($file in $dartFiles) {
    $totalFiles++
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $originalContent = $content
    
    # Barcha o'zgarishlarni qo'llash
    foreach ($old in $replacements.Keys) {
        $new = $replacements[$old]
        $content = $content.Replace($old, $new)
    }
    
    # Agar o'zgargan bo'lsa, saqlash
    if ($content -ne $originalContent) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
        Write-Host "  ✓ Yangilandi: $($file.Name)" -ForegroundColor Green
        $updatedFiles++
    }
}

Write-Host "`n✅ Tayyor!" -ForegroundColor Green
Write-Host "Jami fayllar: $totalFiles" -ForegroundColor Cyan
Write-Host "Yangilangan: $updatedFiles" -ForegroundColor Green

Write-Host "`n🚀 Endi bajaring:" -ForegroundColor Yellow
Write-Host "  flutter clean" -ForegroundColor White
Write-Host "  flutter pub get" -ForegroundColor White
Write-Host "  flutter run" -ForegroundColor White
