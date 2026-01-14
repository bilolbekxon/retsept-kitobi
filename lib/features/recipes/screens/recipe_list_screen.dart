import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/features/recipes/models/recipe.dart';
import 'package:apk/features/auth/services/auth_service.dart';
import 'package:apk/core/services/firestore_service.dart';
import 'package:apk/features/recipes/screens/recipe_detail_screen.dart';
import 'package:apk/features/recipes/screens/add_recipe_screen.dart';
import 'package:apk/features/auth/login/signin_screen.dart';
import 'package:apk/utils/app_localizations.dart';

class RecipeListScreen extends StatefulWidget {
  const RecipeListScreen({Key? key}) : super(key: key);

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> with SingleTickerProviderStateMixin {
  final _authService = AuthService();
  final _firestoreService = FirestoreService();
  String selectedCategory = 'all';
  List<String> categoryKeys = ['all', 'mainDishes', 'bakeryProducts', 'salads', 'desserts'];
  late AnimationController _fabController;

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fabController.forward();
  }

  @override
  void dispose() {
    _fabController.dispose();
    super.dispose();
  }

  void _addRecipe(Recipe recipe, File? imageFile) async {
    final userId = _authService.currentUser?.uid;
    if (userId != null) {
      await _firestoreService.addRecipe(userId, recipe, imageFile);
    }
  }

  void _updateRecipe(Recipe updatedRecipe, File? imageFile) async {
    final userId = _authService.currentUser?.uid;
    if (userId != null) {
      await _firestoreService.updateRecipe(userId, updatedRecipe, imageFile);
    }
  }

  void _deleteRecipe(String id) async {
    final userId = _authService.currentUser?.uid;
    if (userId != null) {
      await _firestoreService.deleteRecipe(userId, id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userId = _authService.currentUser?.uid;
    final loc = AppLocalizations.of(context);
    
    // Tema ranglarini olish
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0f0f1e) : const Color(0xFFf8f9fa);
    final cardColor = isDark ? const Color(0xFF1a1a2e) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.grey.shade800;
    final subtitleColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;

    if (userId == null) {
      return const SignInScreen();
    }

    return Scaffold(
      backgroundColor: bgColor,
      body: Column(
        children: [
          // Header - temaga moslashgan gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [
                        const Color(0xFF1a1a2e), // Siyohrang
                        const Color(0xFFe94560), // Pushti
                      ]
                    : [
                        const Color(0xFFFF69B4), // Hot pink
                        const Color(0xFFFF1493), // Deep pink
                      ],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(Icons.restaurant_menu, color: Colors.white, size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        loc.recipesBook,
                        style: GoogleFonts.tapestry(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          // Categories - temaga moslashadi
          Container(
            color: bgColor,
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categoryKeys.asMap().entries.map((entry) {
                  final index = entry.key;
                  final categoryKey = entry.value;
                  final isSelected = categoryKey == selectedCategory;
                  
                  // Get localized category name
                  String getCategoryName(String key) {
                    switch (key) {
                      case 'all': return loc.all;
                      case 'mainDishes': return loc.mainDishes;
                      case 'bakeryProducts': return loc.bakeryProducts;
                      case 'salads': return loc.salads;
                      case 'desserts': return loc.desserts;
                      default: return key;
                    }
                  }
                  final category = getCategoryName(categoryKey);
                  return TweenAnimationBuilder<double>(
                    duration: Duration(milliseconds: 300 + (index * 50)),
                    tween: Tween(begin: 0.0, end: 1.0),
                    builder: (context, value, child) {
                      return Transform.scale(
                        scale: value,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            decoration: BoxDecoration(
                              gradient: isSelected
                                  ? LinearGradient(
                                      colors: isDark
                                          ? [
                                              const Color(0xFF1a1a2e),
                                              const Color(0xFFe94560),
                                            ]
                                          : [
                                              const Color(0xFFFF69B4),
                                              const Color(0xFFFF1493),
                                            ],
                                    )
                                  : null,
                              color: isSelected 
                                  ? null 
                                  : (isDark ? const Color(0xFF2a2a3e) : Colors.white),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: isSelected 
                                      ? (isDark 
                                          ? const Color(0xFFe94560).withOpacity(0.5)
                                          : const Color(0xFFFF69B4).withOpacity(0.5))
                                      : (isDark ? Colors.black26 : Colors.black12),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () {
                                  setState(() {
                                    selectedCategory = categoryKey;
                                  });
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  child: Text(
                                    category,
                                    style: GoogleFonts.tapestry(
                                      color: isSelected 
                                          ? Colors.white 
                                          : (isDark ? Colors.white70 : Colors.black87),
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ),
          ),
          
          // Recipes List - temaga moslashadi
          Expanded(
            child: StreamBuilder<List<Recipe>>(
              stream: _firestoreService.getRecipes(userId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFe94560)),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          loc.loadingRecipes,
                          style: GoogleFonts.tapestry(
                            color: subtitleColor,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red.shade300,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Xatolik yuz berdi',
                          style: GoogleFonts.tapestry(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32),
                          child: Text(
                            '${snapshot.error}',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.tapestry(
                              fontSize: 14,
                              color: subtitleColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final recipes = snapshot.data ?? [];
                
                // Get localized category for filtering
                String getLocalizedCategoryForKey(String key) {
                  switch (key) {
                    case 'all': return loc.all;
                    case 'mainDishes': return loc.mainDishes;
                    case 'bakeryProducts': return loc.bakeryProducts;
                    case 'salads': return loc.salads;
                    case 'desserts': return loc.desserts;
                    default: return key;
                  }
                }
                
                final filteredRecipes = selectedCategory == 'all'
                    ? recipes
                    : recipes.where((recipe) => recipe.category == getLocalizedCategoryForKey(selectedCategory)).toList();

                if (filteredRecipes.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TweenAnimationBuilder<double>(
                          duration: const Duration(seconds: 1),
                          tween: Tween(begin: 0.0, end: 1.0),
                          builder: (context, value, child) {
                            return Transform.scale(
                              scale: value,
                              child: Icon(
                                Icons.restaurant_menu, 
                                size: 64, 
                                color: isDark ? Colors.grey[600] : Colors.grey[400],
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        Text(
                          loc.noRecipesFound,
                          style: GoogleFonts.tapestry(
                            fontSize: 18, 
                            color: subtitleColor,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filteredRecipes.length,
                  itemBuilder: (context, index) {
                    final recipe = filteredRecipes[index];
                    return TweenAnimationBuilder<double>(
                      duration: Duration(milliseconds: 300 + (index * 100)),
                      tween: Tween(begin: 0.0, end: 1.0),
                      builder: (context, value, child) {
                        return Transform.translate(
                          offset: Offset(0, 50 * (1 - value)),
                          child: Opacity(
                            opacity: value,
                            child: Hero(
                              tag: 'recipe_${recipe.id}',
                              child: Card(
                                margin: const EdgeInsets.only(bottom: 12),
                                elevation: isDark ? 8 : 4,
                                color: cardColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(16),
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        PageRouteBuilder(
                                          pageBuilder: (context, animation, secondaryAnimation) {
                                            return RecipeDetailScreen(
                                              recipe: recipe,
                                              onUpdate: _updateRecipe,
                                              onDelete: _deleteRecipe,
                                            );
                                          },
                                          transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                            return FadeTransition(opacity: animation, child: child);
                                          },
                                        ),
                                      );
                                    },
                                    child: ListTile(
                                      contentPadding: const EdgeInsets.all(16),
                                      leading: ClipOval(
                                        child: Container(
                                          width: 60,
                                          height: 60,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: isDark
                                                  ? [
                                                      const Color(0xFF1a1a2e),
                                                      const Color(0xFFe94560),
                                                    ]
                                                  : [
                                                      const Color(0xFFFF69B4),
                                                      const Color(0xFFFF1493),
                                                    ],
                                            ),
                                            shape: BoxShape.circle,
                                          ),
                                          child: recipe.imageUrl != null && recipe.imageUrl!.isNotEmpty
                                              ? ClipOval(
                                                  child: Image.network(
                                                    recipe.imageUrl!,
                                                    width: 60,
                                                    height: 60,
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context, error, stackTrace) {
                                                      return Center(
                                                        child: Icon(
                                                          Icons.restaurant,
                                                          color: Colors.white,
                                                          size: 30,
                                                        ),
                                                      );
                                                    },
                                                    loadingBuilder: (context, child, loadingProgress) {
                                                      if (loadingProgress == null) return child;
                                                      return Center(
                                                        child: CircularProgressIndicator(
                                                          strokeWidth: 2,
                                                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                )
                                              : Center(
                                                  child: Icon(
                                                    Icons.restaurant,
                                                    color: Colors.white,
                                                    size: 30,
                                                  ),
                                                ),
                                        ),
                                      ),
                                      title: Text(
                                        recipe.name,
                                        style: GoogleFonts.tapestry(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                          color: textColor,
                                        ),
                                      ),
                                      subtitle: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 4),
                                          Text(
                                            recipe.category,
                                            style: GoogleFonts.tapestry(
                                              color: subtitleColor,
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.timer, 
                                                size: 16, 
                                                color: isDark 
                                                    ? const Color(0xFFe94560)
                                                    : const Color(0xFFFF69B4),
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                '${recipe.prepTime} ${loc.minutes}',
                                                style: GoogleFonts.tapestry(
                                                  color: subtitleColor,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      trailing: Icon(
                                        Icons.chevron_right, 
                                        color: isDark 
                                            ? const Color(0xFFe94560)
                                            : const Color(0xFFFF69B4),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: ScaleTransition(
        scale: _fabController,
        child: FloatingActionButton(
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddRecipeScreen(onAdd: _addRecipe),
              ),
            );
            if (result != null) {
              // Refresh if needed
            }
          },
          backgroundColor: isDark 
              ? const Color(0xFFe94560)
              : const Color(0xFFFF69B4),
          child: const Icon(Icons.add, size: 32),
        ),
      ),
    );
  }
}
