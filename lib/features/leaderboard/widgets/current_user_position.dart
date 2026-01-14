import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/features/leaderboard/models/user_rating.dart';
import 'package:apk/core/services/rating_service.dart';
import 'package:apk/features/auth/services/auth_service.dart';

/// Foydalanuvchining joriy pozitsiyasini ko'rsatuvchi widget
class CurrentUserPositionWidget extends StatelessWidget {
  final bool isWeekly;

  const CurrentUserPositionWidget({
    Key? key,
    required this.isWeekly,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _ratingService = RatingService();
    final _authService = AuthService();
    final currentUserId = _authService.currentUser?.uid;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (currentUserId == null) return const SizedBox.shrink();

    return StreamBuilder<UserRating?>(
      stream: _ratingService.getUserRating(currentUserId),
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.data == null) {
          return const SizedBox.shrink();
        }

        final rating = snapshot.data!;
        final points = isWeekly ? rating.weeklyPoints : rating.totalPoints;
        final recipeCount = isWeekly ? rating.weeklyRecipeCount : rating.recipeCount;

        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF2a2a3e), const Color(0xFF1a1a2e)]
                  : [const Color(0xFFFF69B4).withOpacity(0.2), const Color(0xFFFF1493).withOpacity(0.2)],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: isDark
                    ? const Color(0xFFe94560).withOpacity(0.3)
                    : const Color(0xFFFF69B4).withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              // Rank badge
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: isDark
                        ? [const Color(0xFFe94560), const Color(0xFFff6b9d)]
                        : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
                  ),
                ),
                child: Center(
                  child: Text(
                    '#${rating.rank}',
                    style: GoogleFonts.tapestry(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              
              // Avatar
              CircleAvatar(
                radius: 20,
                backgroundImage: rating.avatarUrl.startsWith('http')
                    ? NetworkImage(rating.avatarUrl)
                    : AssetImage(rating.avatarUrl) as ImageProvider,
              ),
              const SizedBox(width: 12),
              
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Sizning o\'rningiz',
                      style: GoogleFonts.tapestry(
                        fontSize: 10,
                        color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                      ),
                    ),
                    Text(
                      rating.username,
                      style: GoogleFonts.tapestry(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              
              // Stats
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$points',
                    style: GoogleFonts.tapestry(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? const Color(0xFFe94560) : const Color(0xFFFF69B4),
                    ),
                  ),
                  Text(
                    '$recipeCount retsept',
                    style: GoogleFonts.tapestry(
                      fontSize: 10,
                      color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
