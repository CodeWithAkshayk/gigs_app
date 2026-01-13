import 'package:ezgigs/core/constant/app_colors.dart';
import 'package:ezgigs/providers/navigation_provider.dart';
import 'package:ezgigs/ui/screens/explore/explore_screen.dart';
import 'package:ezgigs/ui/screens/home/home_screen.dart';
import 'package:ezgigs/ui/screens/profile/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  // List of screens to display
  final List<Widget> _screens = const [
    HomeScreen(),
    ExploreScreen(),
    Center(child: Text("Calendar Screen")), // Placeholder
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final navProvider = context.watch<NavigationProvider>();

    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          IndexedStack(index: navProvider.currentIndex, children: _screens),

          Align(
            alignment: Alignment.bottomCenter,
            child: _buildFloatingBar(context, navProvider),
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingBar(BuildContext context, NavigationProvider provider) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 25,
      ), // Remove horizontal margin here to let the Align work
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 8,
      ), // Tighter padding
      decoration: BoxDecoration(
        color: AppColors.primaryButton,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisSize:
            MainAxisSize.min, // THIS IS KEY: It stops the bar from stretching
        children: [
          _navItem(context, 0, Icons.home_outlined, "Home", provider),
          _navItem(context, 1, Icons.explore_outlined, "Explore", provider),
          _navItem(context, 2, Icons.calendar_month_outlined, "Gigs", provider),
          _navItem(context, 3, Icons.chat_bubble_outline, "Chat", provider),
        ],
      ),
    );
  }

  Widget _navItem(
    BuildContext context,
    int index,
    IconData icon,
    String label,
    NavigationProvider provider,
  ) {
    bool isActive = provider.currentIndex == index;

    return GestureDetector(
      onTap: () => provider.setIndex(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          border: isActive
              ? null
              : Border.all(color: Colors.white.withValues(alpha: 0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: isActive ? Colors.black : Colors.white70),
            if (isActive) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
