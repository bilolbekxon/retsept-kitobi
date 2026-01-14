import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:apk/features/recipes/models/recipe.dart';
import 'package:apk/core/services/rating_service.dart';
import 'package:apk/core/services/settings_service.dart';
import 'package:apk/core/services/points_service.dart';
import 'package:apk/features/daily_challenges/services/daily_challenge_service.dart';

class FirestoreService {
  // Singleton pattern
  static final FirestoreService _instance = FirestoreService._internal();
  
  factory FirestoreService() {
    return _instance;
  }
  
  FirestoreService._internal();

  // Firestore instance
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final PointsService _pointsService = PointsService();
  final DailyChallengeService _challengeService = DailyChallengeService();

  // Rasmni Firebase Storage'ga yuklash
  Future<String?> _uploadImage(File imageFile, String userId, String recipeId) async {
    try {
      print('📸 Starting image upload...');
      print('📸 User ID: $userId');
      print('📸 Recipe ID: $recipeId');
      print('📸 File path: ${imageFile.path}');
      
      final ref = _storage.ref().child('recipe_images').child(userId).child('$recipeId.jpg');
      print('📸 Storage ref: ${ref.fullPath}');
      
      final uploadTask = ref.putFile(imageFile);
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();
      
      print('✅ Image uploaded successfully!');
      print('🔗 Download URL: $downloadUrl');
      return downloadUrl;
    } catch (e) {
      print('❌ Rasmni yuklashda xatolik: $e');
      return null;
    }
  }

  // Get recipes collection for a user
  CollectionReference _getRecipesCollection(String userId) {
    return _firestore.collection('users').doc(userId).collection('recipes');
  }

  // Get all recipes for a user
  Stream<List<Recipe>> getRecipes(String userId) {
    try {
      return _getRecipesCollection(userId).snapshots().map((snapshot) {
        return snapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return Recipe.fromJson({...data, 'id': doc.id});
        }).toList();
      });
    } catch (e) {
      throw 'Retseptlarni yuklashda xatolik: $e';
    }
  }

  // Get recipes for any user (public access) - for viewing other users' recipes
  Stream<List<Recipe>> getUserRecipes(String userId) {
    try {
      return _getRecipesCollection(userId)
          .orderBy('createdAt', descending: true)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return Recipe.fromJson({...data, 'id': doc.id});
        }).toList();
      });
    } catch (e) {
      print('Error loading user recipes: $e');
      throw 'Foydalanuvchi retseptlarini yuklashda xatolik: $e';
    }
  }

  // Add a recipe
  Future<void> addRecipe(String userId, Recipe recipe, [File? imageFile]) async {
    try {
      print('📝 Adding recipe for user: $userId');
      print('📝 Recipe ID: ${recipe.id}');
      
      // Agar rasm bo'lsa, uni Firebase Storage'ga yuklash
      if (imageFile != null) {
        print('📸 Uploading image...');
        final imageUrl = await _uploadImage(imageFile, userId, recipe.id);
        if (imageUrl != null) {
          recipe.imageUrl = imageUrl;
          print('✅ Image uploaded: $imageUrl');
        }
      }
      
      print('💾 Saving recipe to Firestore...');
      await _getRecipesCollection(userId).doc(recipe.id).set(recipe.toJson());
      print('✅ Recipe saved successfully');
      
      print('🎯 Adding points...');
      // Yangi ball tizimi - retsept qo'shish
      await _pointsService.addRecipePoints(userId);
      
      // Milestone tekshirish (5, 10, 15 ta retsept)
      await _pointsService.checkAndAddMilestonePoints(userId);
      
      // Daily challenge tekshirish
      await _challengeService.checkRecipeChallenges(userId);
      
      // Reytingga ball qo'shish (eski tizim)
      final ratingService = RatingService();
      final settingsService = SettingsService();
      final profile = await settingsService.getUserProfile(userId);
      
      if (profile != null) {
        await ratingService.addRecipePoints(
          userId,
          profile.username,
          profile.avatarUrl,
        );
      }
      
      print('✅ All operations completed successfully');
    } on FirebaseException catch (e) {
      print('❌ Firebase Error: ${e.code} - ${e.message}');
      if (e.code == 'permission-denied') {
        throw 'Ruxsat berilmagan. Iltimos, tizimga qayta kiring.';
      }
      throw 'Retsept qo\'shishda xatolik: ${e.message}';
    } catch (e) {
      print('❌ Error: $e');
      throw 'Retsept qo\'shishda xatolik: $e';
    }
  }

  // Update a recipe
  Future<void> updateRecipe(String userId, Recipe recipe, [File? imageFile]) async {
    try {
      // Agar yangi rasm tanlangan bo'lsa, uni Firebase Storage'ga yuklash
      if (imageFile != null) {
        print('📸 Uploading new image...');
        final imageUrl = await _uploadImage(imageFile, userId, recipe.id);
        if (imageUrl != null) {
          recipe.imageUrl = imageUrl;
          print('✅ New image uploaded: $imageUrl');
        }
      }
      
      await _getRecipesCollection(userId).doc(recipe.id).update(recipe.toJson());
      
      // Retsept tahrirlash uchun ball                                             
      await _pointsService.addEditRecipePoints(userId);
    } catch (e) {
      throw 'Retseptni yangilashda xatolik: $e';
    }
  }

  // Delete a recipe
  Future<void> deleteRecipe(String userId, String recipeId) async {
    try {
      await _getRecipesCollection(userId).doc(recipeId).delete();
      
      // Reytingdan ball olib tashlash
      final ratingService = RatingService();
      await ratingService.removeRecipePoints(userId);
    } catch (e) {
      throw 'Retseptni o\'chirishda xatolik: $e';
    }
  }

  // Get recipes by category
  Stream<List<Recipe>> getRecipesByCategory(String userId, String category) {
    try {
      return _getRecipesCollection(userId)
          .where('category', isEqualTo: category)
          .snapshots()
          .map((snapshot) {
        return snapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return Recipe.fromJson({...data, 'id': doc.id});
        }).toList();
      });
    } catch (e) {
      throw 'Retseptlarni filtrlashda xatolik: $e';
    }
  }

  // Check if user has any recipes
  Future<bool> hasRecipes(String userId) async {
    try {
      final snapshot = await _getRecipesCollection(userId).limit(1).get();
      return snapshot.docs.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  // Get recipe count
  Future<int> getRecipeCount(String userId) async {
    try {
      final snapshot = await _getRecipesCollection(userId).get();
      return snapshot.docs.length;
    } catch (e) {
      return 0;
    }
  }

  // Like retseptga berish
  Future<void> likeRecipe(String userId, String recipeOwnerId, String recipeId) async {
    try {
      final likeRef = _firestore
          .collection('recipes')
          .doc(recipeId)
          .collection('likes')
          .doc(userId);
      
      final likeDoc = await likeRef.get();
      
      if (!likeDoc.exists) {
        // Like qo'shish
        await likeRef.set({
          'userId': userId,
          'timestamp': FieldValue.serverTimestamp(),
        });
        
        // Retsept egasiga ball qo'shish
        await _pointsService.addLikePoints(recipeOwnerId, recipeId);
        
        // Like sonini yangilash
        await _firestore.collection('recipes').doc(recipeId).update({
          'likes': FieldValue.increment(1),
        });
      }
    } catch (e) {
      throw 'Like qo\'shishda xatolik: $e';
    }
  }

  // Like ni olib tashlash
  Future<void> unlikeRecipe(String userId, String recipeId) async {
    try {
      final likeRef = _firestore
          .collection('recipes')
          .doc(recipeId)
          .collection('likes')
          .doc(userId);
      
      final likeDoc = await likeRef.get();
      
      if (likeDoc.exists) {
        // Like olib tashlash
        await likeRef.delete();
        
        // Like sonini kamaytirish
        await _firestore.collection('recipes').doc(recipeId).update({
          'likes': FieldValue.increment(-1),
        });
      }
    } catch (e) {
      throw 'Like olib tashlashda xatolik: $e';
    }
  }

  // Izoh qo'shish
  Future<void> addComment(String userId, String recipeOwnerId, String recipeId, String comment) async {
    try {
      await _firestore
          .collection('recipes')
          .doc(recipeId)
          .collection('comments')
          .add({
        'userId': userId,
        'comment': comment,
        'timestamp': FieldValue.serverTimestamp(),
      });
      
      // Izoh uchun ball
      await _pointsService.addCommentPoints(userId, recipeId);
    } catch (e) {
      throw 'Izoh qo\'shishda xatolik: $e';
    }
  }

  // Retseptni baham ko'rish
  Future<void> shareRecipe(String userId, String recipeId) async {
    try {
      // Share statistikasi
      await _firestore.collection('recipes').doc(recipeId).update({
        'shares': FieldValue.increment(1),
      });
      
      // Share uchun ball
      await _pointsService.addSharePoints(userId, recipeId);
    } catch (e) {
      throw 'Baham ko\'rishda xatolik: $e';
    }
  }
}
