import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apk/features/recipes/screens/recipe_list_screen.dart';
import 'package:apk/features/leaderboard/screens/leaderboard_screen.dart';
import 'package:apk/features/profile/screens/settings_screen.dart';
import 'package:apk/utils/theme_provider.dart';
import 'package:apk/config/theme/app_gradients.dart';
import 'package:apk/utils/app_localizations.dart';
import 'package:apk/widgets/connectivity_indicator.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const RecipeListScreen(),
    const LeaderboardScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0f0f1e) : Colors.white,
      body: Stack(
        children: [
          IndexedStack(
            index: _currentIndex,
            children: _screens,
          ),
          // Internet holat ko'rsatkichi
          const Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ConnectivityIndicator(
              showWhenConnected: false,
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: isDark 
              ? AppGradients.bottomNavDark 
              : AppGradients.bottomNavLight,
          boxShadow: [
            BoxShadow(
              color: (isDark 
                ? const Color(0xFFe94560) 
                : const Color(0xFFFF69B4)).withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            backgroundColor: Colors.transparent,
            selectedItemColor: isDark 
              ? const Color(0xFFff6b9d) 
              : const Color(0xFFFF69B4),
            unselectedItemColor: isDark 
              ? Colors.grey.shade600 
              : Colors.grey.shade500,
            selectedFontSize: 12,
            unselectedFontSize: 11,
            type: BottomNavigationBarType.fixed,
            elevation: 0,
            selectedLabelStyle: GoogleFonts.tapestry(
              fontWeight: FontWeight.bold,
            ),
            items: [
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: _currentIndex == 0 
                      ? LinearGradient(
                          colors: isDark
                            ? [
                                const Color(0xFFe94560).withOpacity(0.3),
                                const Color(0xFFff6b9d).withOpacity(0.3),
                              ]
                            : [
                                const Color(0xFFFF69B4).withOpacity(0.2),
                                const Color(0xFFFF1493).withOpacity(0.2),
                              ],
                        )
                      : null,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _currentIndex == 0 ? Icons.restaurant : Icons.restaurant_outlined,
                  ),
                ),
                label: loc.recipes,
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: _currentIndex == 1 
                      ? LinearGradient(
                          colors: isDark
                            ? [
                                const Color(0xFFe94560).withOpacity(0.3),
                                const Color(0xFFff6b9d).withOpacity(0.3),
                              ]
                            : [
                                const Color(0xFFFF69B4).withOpacity(0.2),
                                const Color(0xFFFF1493).withOpacity(0.2),
                              ],
                        )
                      : null,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _currentIndex == 1 ? Icons.emoji_events : Icons.emoji_events_outlined,
                  ),
                ),
                label: loc.leaderboard,
              ),
              BottomNavigationBarItem(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: _currentIndex == 2 
                      ? LinearGradient(
                          colors: isDark
                            ? [
                                const Color(0xFFe94560).withOpacity(0.3),
                                const Color(0xFFff6b9d).withOpacity(0.3),
                              ]
                            : [
                                const Color(0xFFFF69B4).withOpacity(0.2),
                                const Color(0xFFFF1493).withOpacity(0.2),
                              ],
                        )
                      : null,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    _currentIndex == 2 ? Icons.settings : Icons.settings_outlined,
                  ),
                ),
                label: loc.settings,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
  