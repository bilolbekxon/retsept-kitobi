import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/features/leaderboard/models/user_rating.dart';
import 'package:apk/core/services/rating_service.dart';
import 'package:apk/features/auth/services/auth_service.dart';
import 'package:apk/utils/app_localizations.dart';
import 'package:apk/features/leaderboard/widgets/leaderboard_podium.dart';
import 'package:apk/features/leaderboard/widgets/leaderboard_stats.dart';
import 'package:apk/features/profile/screens/user_profile_screen.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({Key? key}) : super(key: key);

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> with SingleTickerProviderStateMixin {
  final _ratingService = RatingService();
  final _authService = AuthService();
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Color _getRankColor(int rank) {
    switch (rank) {
      case 1:
        return Colors.amber.shade600; // Oltin
      case 2:
        return Colors.grey.shade400; // Kumush
      case 3:
        return Colors.brown.shade400; // Bronza
      default:
        return Colors.blue.shade400;
    }
  }

  IconData _getRankIcon(int rank) {
    switch (rank) {
      case 1:
        return Icons.emoji_events; // Trophy
      case 2:
        return Icons.military_tech; // Medal
      case 3:
        return Icons.workspace_premium; // Badge
      default:
        return Icons.star_border;
    }
  }

  Widget _buildRankBadge(int rank) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: rank <= 3 
            ? [_getRankColor(rank), _getRankColor(rank).withOpacity(0.7)]
            : [Colors.grey.shade300, Colors.grey.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: _getRankColor(rank).withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: rank <= 3 
          ? Icon(_getRankIcon(rank), color: Colors.white, size: 28)
          : Text(
              '#$rank',
              style: GoogleFonts.tapestry(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
      ),
    );
  }

  Widget _buildLeaderboardCard(UserRating rating, bool isCurrentUser, bool isDark, {bool isAllTime = false}) {
    final loc = AppLocalizations.of(context);
    final cardBg = isDark ? const Color(0xFF1a1a2e) : Colors.white;
    final textColor = isDark ? Colors.white : Colors.grey.shade800;
    final subtitleColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;
    final points = isAllTime ? rating.totalPoints : rating.weeklyPoints;
    final recipeCount = isAllTime ? rating.recipeCount : rating.weeklyRecipeCount;
    
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UserProfileScreen(
              userId: rating.userId,
              username: rating.username,
              avatarUrl: rating.avatarUrl,
              totalPoints: rating.totalPoints,
              recipeCount: rating.recipeCount,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: cardBg,
          gradient: isCurrentUser
            ? LinearGradient(
                colors: isDark
                  ? [const Color(0xFF2a2a3e), const Color(0xFF1a1a2e)]
                  : [const Color(0xFFFF69B4).withOpacity(0.1), const Color(0xFFFF1493).withOpacity(0.1)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: isCurrentUser 
                ? (isDark 
                    ? const Color(0xFFe94560).withOpacity(0.3)
                    : const Color(0xFFFF69B4).withOpacity(0.2))
                : (isDark ? Colors.black26 : Colors.grey.withOpacity(0.1)),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: isCurrentUser 
            ? Border.all(
                color: isDark 
                    ? const Color(0xFFe94560)
                    : const Color(0xFFFF69B4), 
                width: 2,
              )
            : null,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              _buildRankBadge(rating.rank),
              const SizedBox(width: 12),
              CircleAvatar(
                radius: 28,
                backgroundImage: rating.avatarUrl.startsWith('http')
                  ? NetworkImage(rating.avatarUrl)
                  : AssetImage(rating.avatarUrl) as ImageProvider,
                backgroundColor: isDark ? Colors.grey.shade700 : Colors.grey.shade200,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            rating.username,
                            style: GoogleFonts.tapestry(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        if (isCurrentUser) ...[
                          const SizedBox(width: 6),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: isDark
                                      ? [const Color(0xFF533483), const Color(0xFFff6b9d)]
                                      : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                loc.you,
                                style: GoogleFonts.tapestry(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.restaurant_menu, 
                          size: 14, 
                          color: isDark 
                              ? const Color(0xFFe94560)
                              : const Color(0xFFFF69B4),
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            '$recipeCount ${loc.recipeCount}',
                            style: GoogleFonts.tapestry(
                              fontSize: 12,
                              color: subtitleColor,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [const Color(0xFFe94560), const Color(0xFFff6b9d)]
                          : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: isDark
                            ? const Color(0xFFe94560).withOpacity(0.3)
                            : const Color(0xFFFF69B4).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$points',
                        style: GoogleFonts.tapestry(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      Text(
                        loc.points.toLowerCase(),
                        style: GoogleFonts.tapestry(
                          fontSize: 9,
                          color: Colors.white70,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWeeklyTab() {
    final currentUserId = _authService.currentUser?.uid;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtitleColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;
    final loc = AppLocalizations.of(context);

    return StreamBuilder<List<UserRating>>(
      stream: _ratingService.getTopRatings(limit: 50),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFe94560)),
            ),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red.shade300),
                const SizedBox(height: 16),
                Text(
                  loc.errorOccurred,
                  style: GoogleFonts.tapestry(color: subtitleColor),
                ),
              ],
            ),
          );
        }

        final ratings = snapshot.data ?? [];

        if (ratings.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.leaderboard, 
                  size: 80, 
                  color: isDark ? Colors.grey.shade600 : Colors.grey.shade300,
                ),
                const SizedBox(height: 16),
                Text(
                  loc.noRecipesYet,
                  style: GoogleFonts.tapestry(
                    fontSize: 16,
                    color: subtitleColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  loc.beFirstToAddRecipe,
                  style: GoogleFonts.tapestry(
                    fontSize: 14,
                    color: subtitleColor.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 100),
          physics: const BouncingScrollPhysics(),
          itemCount: ratings.length + 2,
          itemBuilder: (context, index) {
            if (index == 0 && ratings.length >= 1) {
              return LeaderboardPodium(
                firstUsername: ratings[0].username,
                firstAvatar: ratings[0].avatarUrl,
                firstPoints: ratings[0].weeklyPoints,
                secondUsername: ratings.length > 1 ? ratings[1].username : null,
                secondAvatar: ratings.length > 1 ? ratings[1].avatarUrl : null,
                secondPoints: ratings.length > 1 ? ratings[1].weeklyPoints : null,
                thirdUsername: ratings.length > 2 ? ratings[2].username : null,
                thirdAvatar: ratings.length > 2 ? ratings[2].avatarUrl : null,
                thirdPoints: ratings.length > 2 ? ratings[2].weeklyPoints : null,
                isDark: isDark,
              );
            }
            
            if (index == 1) {
              final totalRecipes = ratings.fold<int>(0, (sum, r) => sum + r.weeklyRecipeCount);
              final totalPoints = ratings.fold<int>(0, (sum, r) => sum + r.weeklyPoints);
              return LeaderboardStats(
                totalUsers: ratings.length,
                totalRecipes: totalRecipes,
                totalPoints: totalPoints,
                isDark: isDark,
              );
            }
            
            final ratingIndex = index - 2;
            if (ratingIndex >= 3 && ratingIndex < ratings.length) {
              final rating = ratings[ratingIndex];
              final isCurrentUser = rating.userId == currentUserId;
              return _buildLeaderboardCard(rating, isCurrentUser, isDark);
            }
            
            return const SizedBox.shrink();
          },
        );
      },
    );
  }

  Widget _buildAllTimeTab() {
    final currentUserId = _authService.currentUser?.uid;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final subtitleColor = isDark ? Colors.grey.shade400 : Colors.grey.shade600;
    final loc = AppLocalizations.of(context);

    return StreamBuilder<List<UserRating>>(
      stream: _ratingService.getAllTimeTopRatings(limit: 50),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFe94560)),
            ),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.error_outline, size: 64, color: Colors.red.shade300),
                const SizedBox(height: 16),
                Text(
                  loc.errorOccurred,
                  style: GoogleFonts.tapestry(color: subtitleColor),
                ),
              ],
            ),
          );
        }

        final ratings = snapshot.data ?? [];

        if (ratings.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.leaderboard, 
                  size: 80, 
                  color: isDark ? Colors.grey.shade600 : Colors.grey.shade300,
                ),
                const SizedBox(height: 16),
                Text(
                  loc.noRecipesYet,
                  style: GoogleFonts.tapestry(
                    fontSize: 16,
                    color: subtitleColor,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 100),
          physics: const BouncingScrollPhysics(),
          itemCount: ratings.length + 2,
          itemBuilder: (context, index) {
            if (index == 0 && ratings.length >= 1) {
              return LeaderboardPodium(
                firstUsername: ratings[0].username,
                firstAvatar: ratings[0].avatarUrl,
                firstPoints: ratings[0].totalPoints,
                secondUsername: ratings.length > 1 ? ratings[1].username : null,
                secondAvatar: ratings.length > 1 ? ratings[1].avatarUrl : null,
                secondPoints: ratings.length > 1 ? ratings[1].totalPoints : null,
                thirdUsername: ratings.length > 2 ? ratings[2].username : null,
                thirdAvatar: ratings.length > 2 ? ratings[2].avatarUrl : null,
                thirdPoints: ratings.length > 2 ? ratings[2].totalPoints : null,
                isDark: isDark,
              );
            }
            
            if (index == 1) {
              final totalRecipes = ratings.fold<int>(0, (sum, r) => sum + r.recipeCount);
              final totalPoints = ratings.fold<int>(0, (sum, r) => sum + r.totalPoints);
              return LeaderboardStats(
                totalUsers: ratings.length,
                totalRecipes: totalRecipes,
                totalPoints: totalPoints,
                isDark: isDark,
              );
            }
            
            final ratingIndex = index - 2;
            if (ratingIndex >= 3 && ratingIndex < ratings.length) {
              final rating = ratings[ratingIndex];
              final isCurrentUser = rating.userId == currentUserId;
              return _buildLeaderboardCard(rating, isCurrentUser, isDark, isAllTime: true);
            }
            
            return const SizedBox.shrink();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF0f0f1e) : const Color(0xFFf8f9fa);
    
    return Scaffold(
      backgroundColor: bgColor,
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF1a1a2e), const Color(0xFFe94560)]
                    : [const Color(0xFFFF69B4), const Color(0xFFFF1493)],
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        const Icon(Icons.leaderboard, color: Colors.white, size: 32),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            loc.leaderboard,
                            style: GoogleFonts.tapestry(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TabBar(
                    controller: _tabController,
                    indicatorColor: Colors.white,
                    indicatorWeight: 3,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.white60,
                    labelStyle: GoogleFonts.tapestry(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    tabs: [
                      Tab(text: loc.thisWeek),
                      Tab(text: loc.allTime),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildWeeklyTab(),
                _buildAllTimeTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
