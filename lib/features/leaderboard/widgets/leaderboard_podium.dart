import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Podium Widget - Top 3 foydalanuvchilarni ko'rsatadi
class LeaderboardPodium extends StatelessWidget {
  final String firstUsername;
  final String firstAvatar;
  final int firstPoints;
  final String? secondUsername;
  final String? secondAvatar;
  final int? secondPoints;
  final String? thirdUsername;
  final String? thirdAvatar;
  final int? thirdPoints;
  final bool isDark;

  const LeaderboardPodium({
    Key? key,
    required this.firstUsername,
    required this.firstAvatar,
    required this.firstPoints,
    this.secondUsername,
    this.secondAvatar,
    this.secondPoints,
    this.thirdUsername,
    this.thirdAvatar,
    this.thirdPoints,
    required this.isDark,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300, // Increased height
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // 2nd Place
          if (secondUsername != null)
            Expanded(
              child: _buildPodiumItem(
                rank: 2,
                username: secondUsername!,
                avatar: secondAvatar!,
                points: secondPoints!,
                height: 90,
                color: Colors.grey.shade400,
              ),
            ),
          const SizedBox(width: 8),
          // 1st Place
          Expanded(
            child: _buildPodiumItem(
              rank: 1,
              username: firstUsername,
              avatar: firstAvatar,
              points: firstPoints,
              height: 120,
              color: Colors.amber.shade600,
            ),
          ),
          const SizedBox(width: 8),
          // 3rd Place
          if (thirdUsername != null)
            Expanded(
              child: _buildPodiumItem(
                rank: 3,
                username: thirdUsername!,
                avatar: thirdAvatar!,
                points: thirdPoints!,
                height: 70,
                color: Colors.brown.shade400,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPodiumItem({
    required int rank,
    required String username,
    required String avatar,
    required int points,
    required double height,
    required Color color,
  }) {
    final textColor = isDark ? Colors.white : Colors.grey.shade800;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Avatar with rank badge
        SizedBox(
          height: 75, // Fixed height for avatar section
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              Container(
                width: rank == 1 ? 65 : 50,
                height: rank == 1 ? 65 : 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: color,
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.5),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  backgroundImage: avatar.startsWith('http')
                      ? NetworkImage(avatar)
                      : AssetImage(avatar) as ImageProvider,
                  backgroundColor: Colors.grey.shade200,
                ),
              ),
              Positioned(
                top: -8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.5),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    rank == 1
                        ? Icons.emoji_events
                        : rank == 2
                            ? Icons.military_tech
                            : Icons.workspace_premium,
                    color: Colors.white,
                    size: rank == 1 ? 18 : 14,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        // Username - constrained height
        SizedBox(
          height: 16,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              username,
              style: GoogleFonts.tapestry(
                fontSize: rank == 1 ? 12 : 10,
                fontWeight: FontWeight.bold,
                color: textColor,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        const SizedBox(height: 4),
        // Points - constrained height
        SizedBox(
          height: 20,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withOpacity(0.7)],
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$points',
              style: GoogleFonts.tapestry(
                fontSize: rank == 1 ? 11 : 9,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
        const SizedBox(height: 6),
        // Podium base
        Container(
          height: height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, color.withOpacity(0.7)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(12),
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: Text(
              '#$rank',
              style: GoogleFonts.tapestry(
                fontSize: rank == 1 ? 36 : 28,
                fontWeight: FontWeight.bold,
                color: Colors.white.withOpacity(0.5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
