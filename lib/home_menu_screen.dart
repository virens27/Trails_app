import 'package:flutter/material.dart';
import 'main.dart';
import 'plant_screen.dart';
import 'animal_screen.dart';
import 'peak_finder_screen.dart';
import 'skywalk_screen.dart';

class HomeMenuScreen extends StatelessWidget {
  const HomeMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFB3E5FC),
              Color(0xFFE1F5FE),
              Color(0xFFE8F5E9),
              Color(0xFFC8E6C9),
            ],
            stops: [0.0, 0.30, 0.65, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 24),

                // ── Header ───────────────────────────────────────────
                Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF2E7D32).withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          'assets/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'FIVE ELEMENTS',
                          style: TextStyle(
                            color: Color(0xFF2E7D32),
                            fontSize: 11,
                            letterSpacing: 3,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Trails',
                          style: TextStyle(
                            color: Color(0xFF1B5E20),
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF2E7D32).withOpacity(0.3),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.offline_bolt,
                              color: Color(0xFF2E7D32), size: 13),
                          SizedBox(width: 4),
                          Text(
                            'Offline',
                            style: TextStyle(
                              color: Color(0xFF2E7D32),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 32),

                // ── Welcome Text ─────────────────────────────────────
                const Text(
                  'What would you\nlike to explore?',
                  style: TextStyle(
                    color: Color(0xFF1B5E20),
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Choose a feature to get started',
                  style: TextStyle(
                    color: Color(0xFF558B2F),
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 28),

                // ── TREK Button (big, full width) ────────────────────
                _BigFeatureButton(
                  icon: Icons.explore,
                  title: 'Trek Navigation',
                  subtitle: 'Offline maps, GPS tracking & waypoints',
                  gradient: const [Color(0xFFFF6B35), Color(0xFFFF8F00)],
                  textColor: Colors.white,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const TrekSelectionScreen()),
                  ),
                ),

                const SizedBox(height: 14),

                // ── Plant + Animal (side by side) ────────────────────
                Row(
                  children: [
                    Expanded(
                      child: _SmallFeatureButton(
                        icon: Icons.eco,
                        title: 'Plant ID',
                        subtitle: 'Identify plants\nwith AI camera',
                        color: const Color(0xFF2E7D32),
                        lightColor: const Color(0xFFE8F5E9),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const PlantScreen()),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _SmallFeatureButton(
                        icon: Icons.pets,
                        title: 'Animal ID',
                        subtitle: 'Identify wildlife\nfrom photo & sound',
                        color: const Color(0xFF5D4037),
                        lightColor: const Color(0xFFFBE9E7),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AnimalScreen()),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // ── Peak + Star (side by side) ───────────────────────
                Row(
                  children: [
                    Expanded(
                      child: _SmallFeatureButton(
                        icon: Icons.terrain,
                        title: 'Peak Finder',
                        subtitle: 'Identify peaks\nwith AR compass',
                        color: const Color(0xFF455A64),
                        lightColor: const Color(0xFFECEFF1),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const PeakFinderScreen()),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: _SmallFeatureButton(
                        icon: Icons.auto_awesome,
                        title: 'Star Mapping',
                        subtitle: 'Navigate by\nthe night sky',
                        color: const Color(0xFF1A237E),
                        lightColor: const Color(0xFFE8EAF6),
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SkyWalkScreen()),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // ── Bottom offline badge ─────────────────────────────
                // Center(
                //   child: Container(
                //     padding: const EdgeInsets.symmetric(
                //         horizontal: 18, vertical: 10),
                //     decoration: BoxDecoration(
                //       color: Colors.white.withOpacity(0.65),
                //       borderRadius: BorderRadius.circular(24),
                //       border: Border.all(
                //         color: const Color(0xFF2E7D32).withOpacity(0.25),
                //       ),
                //       boxShadow: [
                //         BoxShadow(
                //           color: const Color(0xFF2E7D32).withOpacity(0.08),
                //           blurRadius: 12,
                //           offset: const Offset(0, 4),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// BIG FEATURE BUTTON — Full width (for Trek)
// ══════════════════════════════════════════════════════════════════════════════
class _BigFeatureButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<Color> gradient;
  final Color textColor;
  final VoidCallback onTap;

  const _BigFeatureButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.gradient,
    required this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradient,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: gradient.first.withOpacity(0.40),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon circle
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.20),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(width: 18),
            // Text
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: textColor.withOpacity(0.80),
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            // Arrow
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.20),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward_rounded,
                color: textColor,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════════════════════
// SMALL FEATURE BUTTON — Half width (for Plant, Animal, Peak, Star)
// ══════════════════════════════════════════════════════════════════════════════
class _SmallFeatureButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final Color lightColor;
  final VoidCallback onTap;

  const _SmallFeatureButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.lightColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.12),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon in colored box
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: lightColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: color.withOpacity(0.15),
                ),
              ),
              child: Center(
                child: Icon(
                  icon,
                  color: color,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(height: 14),
            // Title
            Text(
              title,
              style: TextStyle(
                color: color,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            // Subtitle
            Text(
              subtitle,
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 11,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 14),
            // Open button
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: lightColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Open',
                    style: TextStyle(
                      color: color,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_rounded,
                    color: color,
                    size: 12,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}