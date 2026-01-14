import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/features/recipes/models/recipe.dart';
import 'package:apk/features/recipes/screens/edit_recipe_screen.dart';
import 'package:apk/utils/app_localizations.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;
  final Function(Recipe, File?)? onUpdate;
  final Function(String)? onDelete;
  final bool isReadOnly; // Yangi parameter - boshqa odamning retsepti uchun

  const RecipeDetailScreen({
    super.key,
    required this.recipe,
    this.onUpdate,
    this.onDelete,
    this.isReadOnly = false, // Default false - o'z retseptingiz
  });

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = isDark ? const Color(0xFF16161f) : Colors.white;
    final cardColor = isDark ? const Color(0xFF1e1e2e) : Colors.white;
    final textColor = isDark ? const Color(0xFFe0e0e0) : Colors.grey.shade800;
    final titleColor = isDark ? Colors.white : Colors.grey.shade800;
    
    // Debug: Print image URL
    print('🖼️ Recipe imageUrl: ${recipe.imageUrl}');
    print('🖼️ Recipe name: ${recipe.name}');
    
    return Scaffold(
      backgroundColor: backgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: isDark ? const Color(0xFF1e1e2e) : null,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                recipe.name,
                style: GoogleFonts.tapestry(
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.7),
                      blurRadius: 10,
                    ),
                  ],
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Gradient background (doim ko'rinadi)
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: isDark
                            ? [
                                const Color(0xFF1a1a2e),
                                const Color(0xFF533483),
                                const Color(0xFFe94560),
                              ]
                            : [
                                const Color(0xFFFF69B4),
                                const Color(0xFFFF1493),
                                const Color(0xFFFF69B4),
                              ],
                      ),
                    ),
                  ),
                  // Rasm (agar bo'lsa)
                  if (recipe.imageUrl != null && recipe.imageUrl!.isNotEmpty)
                    Image.network(
                      recipe.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Icon(
                            Icons.restaurant_menu,
                            size: 80,
                            color: Colors.white.withOpacity(0.3),
                          ),
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        );
                      },
                    ),
                  // Rasm bo'lmasa icon
                  if (recipe.imageUrl == null || recipe.imageUrl!.isEmpty)
                    Center(
                      child: Icon(
                        Icons.restaurant_menu,
                        size: 80,
                        color: Colors.white.withOpacity(0.3),
                      ),
                    ),
                  // Gradient overlay (text uchun)
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Faqat o'z retseptingiz uchun Edit va Delete ko'rsatish
            actions: isReadOnly ? null : [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white),
                onPressed: () {
                  if (onUpdate != null) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditRecipeScreen(
                          recipe: recipe,
                          onUpdate: onUpdate!,
                        ),
                      ),
                    );
                  }
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.white),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      backgroundColor: Theme.of(context).dialogTheme.backgroundColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      title: Text(
                        loc.deleteRecipe,
                        style: GoogleFonts.tapestry(
                          color: titleColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      content: Text(
                        loc.confirmDeleteRecipe,
                        style: GoogleFonts.tapestry(color: textColor),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            loc.cancel,
                            style: GoogleFonts.tapestry(
                              color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (onDelete != null) {
                              onDelete!(recipe.id);
                              Navigator.pop(context);
                              Navigator.pop(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade400,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(loc.delete),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Read-only rejim uchun ma'lumot banner
                  if (isReadOnly)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: isDark
                              ? [const Color(0xFF533483).withOpacity(0.3), const Color(0xFFe94560).withOpacity(0.3)]
                              : [const Color(0xFFFF69B4).withOpacity(0.2), const Color(0xFFFF1493).withOpacity(0.2)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.visibility,
                            color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              loc.viewingOtherUserRecipe,
                              style: GoogleFonts.tapestry(
                                color: isDark ? Colors.white : Colors.black87,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  // Kategoriya va vaqt
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isDark
                            ? [
                                const Color(0xFFe94560).withOpacity(0.3),
                                const Color(0xFFff6b9d).withOpacity(0.3),
                              ]
                            : [
                                const Color(0xFFff6b9d),
                                const Color(0xFFffc0d0),
                              ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFe94560).withOpacity(0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.category, color: Color(0xFFe94560)),
                        const SizedBox(width: 8),
                        Text(
                          recipe.category,
                          style: GoogleFonts.tapestry(
                            fontSize: 16,
                            color: isDark ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.timer, color: Color(0xFFe94560)),
                        const SizedBox(width: 8),
                        Text(
                          '${recipe.prepTime} ${loc.minutes}',
                          style: GoogleFonts.tapestry(
                            fontSize: 16,
                            color: isDark ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Masalliqlar
                  Text(
                    '${loc.ingredients}:',
                    style: GoogleFonts.tapestry(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: isDark 
                          ? Border.all(color: const Color(0xFF2a2a3e))
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      recipe.ingredients,
                      style: GoogleFonts.tapestry(
                        fontSize: 16,
                        height: 1.5,
                        color: textColor,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Tayyorlash tartibi
                  Text(
                    '${loc.instructions}:',
                    style: GoogleFonts.tapestry(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(16),
                      border: isDark 
                          ? Border.all(color: const Color(0xFF2a2a3e))
                          : null,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(isDark ? 0.2 : 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Text(
                      recipe.instructions,
                      style: GoogleFonts.tapestry(
                        fontSize: 16,
                        height: 1.5,
                        color: textColor,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
