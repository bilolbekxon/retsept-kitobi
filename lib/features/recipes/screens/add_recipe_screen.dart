import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:apk/features/recipes/models/recipe.dart';
import 'package:apk/config/theme/app_colors.dart';
import 'package:apk/config/theme/app_gradients.dart';
import 'package:apk/utils/app_localizations.dart';

class AddRecipeScreen extends StatefulWidget {
  final Function(Recipe, File?) onAdd;

  const AddRecipeScreen({Key? key, required this.onAdd}) : super(key: key);

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _prepTimeController = TextEditingController();
  String _selectedCategoryKey = 'mainDishes';
  File? _selectedImage;
  final ImagePicker _picker = ImagePicker();
  late AnimationController _animationController;

  final List<String> _categoryKeys = ['mainDishes', 'bakeryProducts', 'salads', 'desserts'];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _nameController.dispose();
    _ingredientsController.dispose();
    _instructionsController.dispose();
    _prepTimeController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );
      
      if (image != null) {
        setState(() {
          _selectedImage = File(image.path);
        });
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Xatolik: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showImageSourceDialog() {
    final loc = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1e1e2e) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              loc.chooseSource,
              style: GoogleFonts.tapestry(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: Icon(Icons.camera_alt, color: AppColors.orangeTop),
              title: Text(
                loc.camera,
                style: GoogleFonts.tapestry(
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: Icon(Icons.photo_library, color: AppColors.orangeTop),
              title: Text(
                loc.gallery,
                style: GoogleFonts.tapestry(
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _saveRecipe() {
    if (_formKey.currentState!.validate()) {
      final loc = AppLocalizations.of(context);
      
      // Get localized category name based on key
      String categoryName;
      switch (_selectedCategoryKey) {
        case 'mainDishes': categoryName = loc.mainDishes; break;
        case 'bakeryProducts': categoryName = loc.bakeryProducts; break;
        case 'salads': categoryName = loc.salads; break;
        case 'desserts': categoryName = loc.desserts; break;
        default: categoryName = _selectedCategoryKey;
      }
      
      final recipe = Recipe(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        category: categoryName,
        ingredients: _ingredientsController.text,
        instructions: _instructionsController.text,
        prepTime: int.parse(_prepTimeController.text),
        createdAt: DateTime.now(),
      );
      widget.onAdd(recipe, _selectedImage);
      
      // Muvaffaqiyatli saqlandi snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.check_circle, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  loc.recipeAddedSuccess,
                  style: GoogleFonts.tapestry(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 3),
        ),
      );
      
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    
    // Tema aniqlash
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final inputColor = isDark ? const Color(0xFF1e1e2e) : Colors.white;
    final textColor = Theme.of(context).textTheme.bodyLarge!.color!;
    final labelColor = AppColors.orangeTop;
    
    // Get localized category name helper
    String getCategoryName(String key) {
      switch (key) {
        case 'mainDishes': return loc.mainDishes;
        case 'bakeryProducts': return loc.bakeryProducts;
        case 'salads': return loc.salads;
        case 'desserts': return loc.desserts;
        default: return key;
      }
    }
    
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // AppBar - gradient
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: isDark ? AppGradients.appBarDark : AppGradients.appBarLight,
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    loc.newRecipe,
                    style: GoogleFonts.tapestry(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // Rasm qo'shish
                    _buildAnimatedField(
                      delay: 0,
                      child: GestureDetector(
                        onTap: _showImageSourceDialog,
                        child: Container(
                          height: 200,
                          decoration: BoxDecoration(
                            color: inputColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade300,
                            ),
                          ),
                          child: _selectedImage != null
                              ? Stack(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.file(
                                        _selectedImage!,
                                        width: double.infinity,
                                        height: 200,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: IconButton(
                                        icon: const Icon(Icons.close, color: Colors.white),
                                        style: IconButton.styleFrom(
                                          backgroundColor: Colors.black54,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            _selectedImage = null;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add_photo_alternate,
                                      size: 64,
                                      color: labelColor,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      loc.addPhoto,
                                      style: GoogleFonts.tapestry(
                                        color: labelColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Retsept nomi
                    _buildAnimatedField(
                      delay: 100,
                      child: TextFormField(
                        controller: _nameController,
                        style: GoogleFonts.tapestry(color: textColor, fontSize: 16),
                        decoration: InputDecoration(
                          labelText: loc.recipeName,
                          labelStyle: GoogleFonts.tapestry(color: labelColor),
                          hintStyle: GoogleFonts.tapestry(
                            color: isDark ? Colors.grey.shade600 : Colors.grey.shade400,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade300,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade300,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: labelColor, width: 2),
                          ),
                          prefixIcon: Icon(Icons.restaurant_menu, color: labelColor),
                          filled: true,
                          fillColor: inputColor,
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return loc.enterRecipeName;
                          }
                          return null;
                        },
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Kategoriya
                    _buildAnimatedField(
                      delay: 200,
                      child: DropdownButtonFormField<String>(
                        value: _selectedCategoryKey,
                        dropdownColor: inputColor,
                        style: GoogleFonts.tapestry(color: textColor, fontSize: 16),
                        decoration: InputDecoration(
                          labelText: loc.category,
                          labelStyle: GoogleFonts.tapestry(color: labelColor),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade300,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade300,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: labelColor, width: 2),
                          ),
                          prefixIcon: Icon(Icons.category, color: labelColor),
                          filled: true,
                          fillColor: inputColor,
                        ),
                        items: _categoryKeys.map((categoryKey) {
                          return DropdownMenuItem(
                            value: categoryKey,
                            child: Text(getCategoryName(categoryKey)),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() => _selectedCategoryKey = value!);
                        },
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Tayyorlash vaqti
                    _buildAnimatedField(
                      delay: 300,
                      child: TextFormField(
                        controller: _prepTimeController,
                        style: GoogleFonts.tapestry(color: textColor, fontSize: 16),
                        decoration: InputDecoration(
                          labelText: loc.prepTimeMinutes,
                          labelStyle: GoogleFonts.tapestry(color: labelColor),
                          hintStyle: GoogleFonts.tapestry(
                            color: isDark ? Colors.grey.shade600 : Colors.grey.shade400,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade300,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: labelColor, width: 2),
                          ),
                          prefixIcon: Icon(Icons.timer, color: labelColor),
                          filled: true,
                          fillColor: inputColor,
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return loc.enterPrepTime;
                          }
                          if (int.tryParse(value) == null) {
                            return loc.enterNumberOnly;
                          }
                          return null;
                        },
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Masalliqlar
                    _buildAnimatedField(
                      delay: 400,
                      child: TextFormField(
                        controller: _ingredientsController,
                        style: GoogleFonts.tapestry(color: textColor, fontSize: 16),
                        decoration: InputDecoration(
                          labelText: loc.ingredients,
                          labelStyle: GoogleFonts.tapestry(color: labelColor),
                          hintStyle: GoogleFonts.tapestry(
                            color: isDark ? Colors.grey.shade600 : Colors.grey.shade400,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade300,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: labelColor, width: 2),
                          ),
                          prefixIcon: Icon(Icons.shopping_basket, color: labelColor),
                          filled: true,
                          fillColor: inputColor,
                        ),
                        maxLines: 5,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return loc.enterIngredients;
                          }
                          return null;
                        },
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    
                    // Tayyorlash tartibi
                    _buildAnimatedField(
                      delay: 500,
                      child: TextFormField(
                        controller: _instructionsController,
                        style: GoogleFonts.tapestry(color: textColor, fontSize: 16),
                        decoration: InputDecoration(
                          labelText: loc.instructions,
                          labelStyle: GoogleFonts.tapestry(color: labelColor),
                          hintStyle: GoogleFonts.tapestry(
                            color: isDark ? Colors.grey.shade600 : Colors.grey.shade400,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(
                              color: isDark ? const Color(0xFF2a2a3e) : Colors.grey.shade300,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: labelColor, width: 2),
                          ),
                          prefixIcon: Icon(Icons.list_alt, color: labelColor),
                          filled: true,
                          fillColor: inputColor,
                        ),
                        maxLines: 8,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return loc.enterInstructions;
                          }
                          return null;
                        },
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    // Saqlash tugmasi
                    _buildAnimatedField(
                      delay: 600,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: isDark ? AppGradients.appBarDark : AppGradients.appBarLight,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: (isDark ? AppColors.darkPinkRed : const Color(0xFFFF6B9D)).withOpacity(0.5),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _saveRecipe,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            loc.save,
                            style: GoogleFonts.tapestry(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedField({required int delay, required Widget child}) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 500),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, _) {
        return Transform.translate(
          offset: Offset(50 * (1 - value), 0),
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
    );
  }
}
