import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/features/recipes/models/recipe.dart';
import 'package:apk/core/services/image_service.dart';
import 'package:apk/utils/app_localizations.dart';

class EditRecipeScreen extends StatefulWidget {
  final Recipe recipe;
  final Function(Recipe, File?) onUpdate;

  const EditRecipeScreen({Key? key, required this.recipe, required this.onUpdate}) : super(key: key);

  @override
  State<EditRecipeScreen> createState() => _EditRecipeScreenState();
}

class _EditRecipeScreenState extends State<EditRecipeScreen> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _ingredientsController;
  late TextEditingController _instructionsController;
  late TextEditingController _prepTimeController;
  late String _selectedCategory;
  late AnimationController _animationController;
  final _imageService = ImageService();
  File? _selectedImage;
  String? _currentImageUrl;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.recipe.name);
    _ingredientsController = TextEditingController(text: widget.recipe.ingredients);
    _instructionsController = TextEditingController(text: widget.recipe.instructions);
    _prepTimeController = TextEditingController(text: widget.recipe.prepTime.toString());
    _selectedCategory = widget.recipe.category;
    _currentImageUrl = widget.recipe.imageUrl;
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

  Future<void> _pickImage() async {
    final result = await showDialog<String>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'Rasm tanlash',
            style: GoogleFonts.tapestry(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt, color: Color(0xFFe94560)),
                title: Text('Kamera', style: GoogleFonts.tapestry()),
                onTap: () => Navigator.pop(context, 'camera'),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library, color: Color(0xFFe94560)),
                title: Text('Galereyadan', style: GoogleFonts.tapestry()),
                onTap: () => Navigator.pop(context, 'gallery'),
              ),
            ],
          ),
        );
      },
    );

    if (result != null) {
      final image = result == 'camera' 
          ? await _imageService.pickImageFromCamera()
          : await _imageService.pickImageFromGallery();
      
      if (image != null) {
        setState(() {
          _selectedImage = image;
          _currentImageUrl = null; // Yangi rasm tanlanganda eskisini o'chirish
        });
      }
    }
  }

  void _updateRecipe() {
    if (_formKey.currentState!.validate()) {
      final updatedRecipe = Recipe(
        id: widget.recipe.id,
        name: _nameController.text,
        category: _selectedCategory,
        ingredients: _ingredientsController.text,
        instructions: _instructionsController.text,
        prepTime: int.parse(_prepTimeController.text),
        imageUrl: _selectedImage == null ? _currentImageUrl : null,
      );
      widget.onUpdate(updatedRecipe, _selectedImage);
      Navigator.pop(context);
      Navigator.pop(context);
    }
  }

  Widget _buildImagePicker() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [const Color(0xFF1a1a2e), const Color(0xFFe94560)]
                : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: (isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4))
                  .withOpacity(0.5),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipOval(
          child: _selectedImage != null
              ? Image.file(
                  _selectedImage!,
                  fit: BoxFit.cover,
                  width: 120,
                  height: 120,
                )
              : _currentImageUrl != null && _currentImageUrl!.isNotEmpty
                  ? Image.network(
                      _currentImageUrl!,
                      fit: BoxFit.cover,
                      width: 120,
                      height: 120,
                      errorBuilder: (context, error, stackTrace) {
                        return _buildPlaceholder();
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        );
                      },
                    )
                  : _buildPlaceholder(),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: 120,
      height: 120,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.transparent,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.camera_alt, color: Colors.white, size: 40),
          const SizedBox(height: 8),
          Text(
            'Rasm qo\'shish',
            style: GoogleFonts.tapestry(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ],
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

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0f0f1e) : const Color(0xFFf8f9fa);
    final cardColor = isDark ? const Color(0xFF1a1a2e) : Colors.white;
    
    // Kategoriyalarni lokalizatsiya qilish
    List<String> getCategoryKeys() {
      return ['mainDishes', 'bakeryProducts', 'salads', 'desserts'];
    }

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
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? [const Color(0xFF1a1a2e), const Color(0xFFe94560)]
                      : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    loc.editRecipe,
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
                    // Rasm tanlash
                    _buildAnimatedField(
                      delay: 0,
                      child: Center(
                        child: Column(
                          children: [
                            _buildImagePicker(),
                            const SizedBox(height: 8),
                            Text(
                              loc.tapToChangeImage,
                              style: GoogleFonts.tapestry(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    
                    // Retsept nomi
                    _buildAnimatedField(
                      delay: 100,
                      child: TextFormField(
                        controller: _nameController,
                        style: GoogleFonts.tapestry(),
                        decoration: InputDecoration(
                          labelText: loc.recipeName,
                          labelStyle: GoogleFonts.tapestry(),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          prefixIcon: Icon(
                            Icons.restaurant_menu,
                            color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
                          ),
                          filled: true,
                          fillColor: cardColor,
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
                        value: _selectedCategory,
                        style: GoogleFonts.tapestry(
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                        decoration: InputDecoration(
                          labelText: loc.category,
                          labelStyle: GoogleFonts.tapestry(),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          prefixIcon: Icon(
                            Icons.category,
                            color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
                          ),
                          filled: true,
                          fillColor: cardColor,
                        ),
                        dropdownColor: cardColor,
                        items: [
                          DropdownMenuItem(
                            value: loc.mainDishes,
                            child: Text(loc.mainDishes, style: GoogleFonts.tapestry()),
                          ),
                          DropdownMenuItem(
                            value: loc.bakeryProducts,
                            child: Text(loc.bakeryProducts, style: GoogleFonts.tapestry()),
                          ),
                          DropdownMenuItem(
                            value: loc.salads,
                            child: Text(loc.salads, style: GoogleFonts.tapestry()),
                          ),
                          DropdownMenuItem(
                            value: loc.desserts,
                            child: Text(loc.desserts, style: GoogleFonts.tapestry()),
                          ),
                        ],
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value!;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // Tayyorlash vaqti
                    _buildAnimatedField(
                      delay: 300,
                      child: TextFormField(
                        controller: _prepTimeController,
                        style: GoogleFonts.tapestry(),
                        decoration: InputDecoration(
                          labelText: loc.prepTime,
                          labelStyle: GoogleFonts.tapestry(),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          prefixIcon: Icon(
                            Icons.timer,
                            color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
                          ),
                          filled: true,
                          fillColor: cardColor,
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
                        style: GoogleFonts.tapestry(),
                        decoration: InputDecoration(
                          labelText: loc.ingredients,
                          labelStyle: GoogleFonts.tapestry(),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          prefixIcon: Icon(
                            Icons.shopping_basket,
                            color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
                          ),
                          filled: true,
                          fillColor: cardColor,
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
                        style: GoogleFonts.tapestry(),
                        decoration: InputDecoration(
                          labelText: loc.instructions,
                          labelStyle: GoogleFonts.tapestry(),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          prefixIcon: Icon(
                            Icons.list_alt,
                            color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
                          ),
                          filled: true,
                          fillColor: cardColor,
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
                    
                    // Yangilash tugmasi
                    _buildAnimatedField(
                      delay: 600,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: isDark
                                ? [const Color(0xFF1a1a2e), const Color(0xFFe94560)]
                                : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: (isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4))
                                  .withOpacity(0.5),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _updateRecipe,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            loc.update,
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
}
