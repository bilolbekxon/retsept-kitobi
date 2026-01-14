import os
import sys

# Barcha o'zgarishlar
replacements = {
    # Services
    "import '../services/auth_service.dart';": "import 'package:apk/features/auth/services/auth_service.dart';",
    "import '../../services/auth_service.dart';": "import 'package:apk/features/auth/services/auth_service.dart';",
    "import '../services/firestore_service.dart';": "import 'package:apk/core/services/firestore_service.dart';",
    "import '../../services/firestore_service.dart';": "import 'package:apk/core/services/firestore_service.dart';",
    "import '../services/storage_service.dart';": "import 'package:apk/core/services/storage_service.dart';",
    "import '../services/settings_service.dart';": "import 'package:apk/core/services/settings_service.dart';",
    "import '../services/rating_service.dart';": "import 'package:apk/core/services/rating_service.dart';",
    
    # Models - Profile
    "import '../models/user_settings.dart';": "import 'package:apk/features/profile/models/user_settings.dart';",
    "import '../models/user_profile.dart';": "import 'package:apk/features/profile/models/user_profile.dart';",
    "import '../models/avatar_option.dart';": "import 'package:apk/features/profile/models/avatar_option.dart';",
    
    # Models - Recipe
    "import '../models/recipe.dart';": "import 'package:apk/features/recipes/models/recipe.dart';",
    "import '../../models/recipe.dart';": "import 'package:apk/features/recipes/models/recipe.dart';",
    
    # Models - Leaderboard
    "import '../models/user_rating.dart';": "import 'package:apk/features/leaderboard/models/user_rating.dart';",
    
    # Screens
    "import 'signin_screen.dart';": "import 'package:apk/features/auth/screens/signin_screen.dart';",
    "import '../screens/recipe_detail_screen.dart';": "import 'package:apk/features/recipes/screens/recipe_detail_screen.dart';",
    "import '../screens/add_recipe_screen.dart';": "import 'package:apk/features/recipes/screens/add_recipe_screen.dart';",
    "import '../screens/edit_recipe_screen.dart';": "import 'package:apk/features/recipes/screens/edit_recipe_screen.dart';",
    "import 'recipe_detail_screen.dart';": "import 'package:apk/features/recipes/screens/recipe_detail_screen.dart';",
    "import 'add_recipe_screen.dart';": "import 'package:apk/features/recipes/screens/add_recipe_screen.dart';",
    "import 'edit_recipe_screen.dart';": "import 'package:apk/features/recipes/screens/edit_recipe_screen.dart';",
}

def fix_imports_in_file(filepath):
    """Bir faylni to'g'irlash"""
    try:
        with open(filepath, 'r', encoding='utf-8') as f:
            content = f.read()
        
        original = content
        for old, new in replacements.items():
            content = content.replace(old, new)
        
        if content != original:
            with open(filepath, 'w', encoding='utf-8') as f:
                f.write(content)
            return True
        return False
    except Exception as e:
        print(f"❌ Xato {filepath}: {e}")
        return False

def main():
    lib_path = r"C:\Users\bilol\OneDrive\Desktop\apk\lib"
    
    print("🔧 Import pathlarni tuzatish boshlandi...\n")
    
    total_files = 0
    updated_files = 0
    
    # Barcha .dart fayllarni topish
    for root, dirs, files in os.walk(lib_path):
        for file in files:
            if file.endswith('.dart'):
                total_files += 1
                filepath = os.path.join(root, file)
                
                if fix_imports_in_file(filepath):
                    print(f"  ✓ Yangilandi: {file}")
                    updated_files += 1
    
    print(f"\n✅ Tayyor!")
    print(f"Jami fayllar: {total_files}")
    print(f"Yangilangan: {updated_files}")
    print(f"\n🚀 Endi bajaring:")
    print(f"  flutter clean")
    print(f"  flutter pub get")
    print(f"  flutter run")

if __name__ == "__main__":
    main()
