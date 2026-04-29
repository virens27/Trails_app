import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main.dart' show TrekSelectionScreen;
import 'home_menu_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late AnimationController _fadeController;
  late Animation<double> _fadeAnim;
  late AnimationController _iconController;
  late Animation<double> _iconScale;
  late Animation<double> _iconFade;

  final List<_OnboardPage> _pages = [

    // 1. Offline Maps — earth color (light blue + green)
    _OnboardPage(
      gradient: [Color(0xFFB71C1C), Color(0xFFE53935), Color(0xFFEF9A9A)],
      iconBg: Color(0xFFD32F2F),
      badge: '🗺️',
      title: 'Offline Maps',
      subtitle: 'Navigate Without Internet',
      description:
      'Download complete trail maps before your trek. Navigate through mountains, forests and valleys with full GPS accuracy — even with zero signal.',
      features: ['Full GPS tracking', 'Pre-downloaded tiles', 'Breadcrumb trail'],
      accentColor: Color(0xFF80DEEA),
      iconWidget: null,
    ),

    // 2. Plant ID — clean normal green
    _OnboardPage(
      gradient: [Color(0xFF1B5E20), Color(0xFF2E7D32), Color(0xFF388E3C)],
      iconBg: Color(0xFF2E7D32),
      badge: '🌿',
      title: 'Plant ID',
      subtitle: 'Identify Any Plant Instantly',
      description:
      'Point your camera at any plant on the trail. Our AI instantly identifies species, reveals medicinal uses, and shares fascinating ecological stories.',
      features: ['AI camera scan', 'Species database', 'Medicinal info'],
      accentColor: Color(0xFFA5D6A7),
      iconWidget: null,
    ),

    // 3. Animal ID — sand/fur color with paw icon
    _OnboardPage(
      gradient: [Color(0xFF5D4037), Color(0xFF795548), Color(0xFFA1887F)],
      iconBg: Color(0xFF6D4C41),
      badge: '🐾',
      title: 'Animal ID',
      subtitle: 'Discover Wildlife Around You',
      description:
      'Spot and identify birds, insects and animals with a single photo. Learn about their habitat, behavior and conservation status in real time.',
      features: ['Photo recognition', 'Wildlife database', 'Habitat info'],
      accentColor: Color(0xFFD7CCC8),
      iconWidget: null,
    ),

    // 4. Peak Finder — earthy brown, peak/triangle icon only
    _OnboardPage(
      gradient: [Color(0xFF37474F), Color(0xFF546E7A), Color(0xFF78909C)],
      iconBg: Color(0xFF455A64),
      badge: '▲',
      title: 'Peak Finder',
      subtitle: 'Know Every Summit by Name',
      description:
      'Point your phone at the horizon and instantly identify every mountain peak, ridge and valley in your view with elevation and distance data.',
      features: ['AR peak overlay', 'Elevation data', 'Distance info'],
      accentColor: Color(0xFFCFD8DC),
      iconWidget: null,
    ),

    // 5. Star Mapping — midnight blue with constellation
    _OnboardPage(
      gradient: [Color(0xFF0D0D2B), Color(0xFF0D1B4B), Color(0xFF1A237E)],
      iconBg: Color(0xFF1A237E),
      badge: '✦',
      title: 'Star Mapping',
      subtitle: 'Navigate by the Night Sky',
      description:
      'When darkness falls, let the stars guide you. Identify constellations, planets and celestial bodies with your compass for true wilderness navigation.',
      features: ['Constellation ID', 'Planet tracker', 'Compass navigation'],
      accentColor: Color(0xFFE8EAF6),
      iconWidget: null,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnim =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);
    _iconController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 700));
    _iconScale = Tween<double>(begin: 0.5, end: 1.0).animate(
        CurvedAnimation(parent: _iconController, curve: Curves.easeOutBack));
    _iconFade =
        CurvedAnimation(parent: _iconController, curve: Curves.easeIn);
    _fadeController.forward();
    _iconController.forward();
  }

  void _onPageChanged(int index) {
    setState(() => _currentPage = index);
    _iconController.reset();
    _fadeController.reset();
    _iconController.forward();
    _fadeController.forward();
  }

  void _goNext() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _goToMain();
    }
  }

  void _goToMain() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const HomeMenuScreen(),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 600),
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    _iconController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final page = _pages[_currentPage];
    final isLast = _currentPage == _pages.length - 1;

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: page.gradient,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [

              // ── Top bar ──────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${_currentPage + 1} / ${_pages.length}',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    GestureDetector(
                      onTap: _goToMain,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 7),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.3),
                          ),
                        ),
                        child: const Text(
                          'Skip',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ── Pages ────────────────────────────────────────
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  itemCount: _pages.length,
                  itemBuilder: (_, index) =>
                      _buildPage(_pages[index], index),
                ),
              ),

              // ── Dots ─────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_pages.length, (i) {
                    final isActive = i == _currentPage;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: isActive ? 28 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isActive
                            ? page.accentColor
                            : Colors.white.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
              ),

              // ── Next / Get Started ────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: GestureDetector(
                  onTap: _goNext,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: page.accentColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: page.accentColor.withValues(alpha: 0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isLast ? 'Get Started' : 'Next',
                          style: TextStyle(
                            color: page.gradient.first,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          isLast
                              ? Icons.rocket_launch_rounded
                              : Icons.arrow_forward_rounded,
                          color: page.gradient.first,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage(_OnboardPage page, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          // ── Icon illustration ──────────────────────────────
          ScaleTransition(
            scale: _iconScale,
            child: FadeTransition(
              opacity: _iconFade,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer glow
                  Container(
                    width: 170,
                    height: 170,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: page.accentColor.withValues(alpha: 0.08),
                    ),
                  ),
                  // Mid ring
                  Container(
                    width: 136,
                    height: 136,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: page.accentColor.withValues(alpha: 0.13),
                    ),
                  ),
                  // Icon circle
                  Container(
                    width: 104,
                    height: 104,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: page.iconBg,
                      boxShadow: [
                        BoxShadow(
                          color: page.accentColor.withValues(alpha: 0.35),
                          blurRadius: 24,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: Center(child: _buildIcon(index, page)),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 36),

          // ── Text content ───────────────────────────────────
          FadeTransition(
            opacity: _fadeAnim,
            child: Column(
              children: [
                // Subtitle pill
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 5),
                  decoration: BoxDecoration(
                    color: page.accentColor.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: page.accentColor.withValues(alpha: 0.4)),
                  ),
                  child: Text(
                    page.subtitle,
                    style: TextStyle(
                      color: page.accentColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // Title
                Text(
                  page.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                    height: 1.1,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 16),

                // Description
                Text(
                  page.description,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.75),
                    fontSize: 15,
                    height: 1.65,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 28),

                // Feature chips
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  children: page.features.map((f) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.25)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.check_circle_rounded,
                              color: page.accentColor, size: 14),
                          const SizedBox(width: 6),
                          Text(f,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              )),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Custom icon per screen ───────────────────────────────────────────────
  Widget _buildIcon(int index, _OnboardPage page) {
    switch (index) {

    // 1. Offline Maps — globe/map icon
      case 0:
        return const Icon(Icons.explore, color: Colors.white, size: 52);

    // 2. Plant ID — eco leaf
      case 1:
        return const Icon(Icons.eco, color: Colors.white, size: 52);

    // 3. Animal ID — PAW icon
      case 2:
        return const Icon(Icons.pets, color: Colors.white, size: 52);

    // 4. Peak Finder — single triangle peak using CustomPaint
      case 3:
        return SizedBox(
          width: 60,
          height: 60,
          child: CustomPaint(painter: _PeakPainter(page.accentColor)),
        );

    // 5. Star Mapping — constellation CustomPaint
      case 4:
        return SizedBox(
          width: 70,
          height: 70,
          child: CustomPaint(painter: _ConstellationPainter(page.accentColor)),
        );

      default:
        return Text(page.badge,
            style: const TextStyle(fontSize: 42));
    }
  }
}

// ── Peak painter — single sharp triangle ─────────────────────────────────────
class _PeakPainter extends CustomPainter {
  final Color color;
  _PeakPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final shadowPaint = Paint()
      ..color = color.withValues(alpha: 0.4)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);

    // Main peak triangle
    final peak = Path()
      ..moveTo(size.width * 0.50, size.height * 0.05) // tip
      ..lineTo(size.width * 0.05, size.height * 0.95) // bottom left
      ..lineTo(size.width * 0.95, size.height * 0.95) // bottom right
      ..close();

    // Shadow
    canvas.drawPath(peak, shadowPaint);
    canvas.drawPath(peak, paint);

    // Snow cap highlight
    final snowPaint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..style = PaintingStyle.fill;
    final snow = Path()
      ..moveTo(size.width * 0.50, size.height * 0.05)
      ..lineTo(size.width * 0.35, size.height * 0.32)
      ..lineTo(size.width * 0.65, size.height * 0.32)
      ..close();
    canvas.drawPath(snow, snowPaint);

    // Small secondary peak on right
    final paint2 = Paint()
      ..color = Colors.white.withValues(alpha: 0.55)
      ..style = PaintingStyle.fill;
    final peak2 = Path()
      ..moveTo(size.width * 0.75, size.height * 0.38)
      ..lineTo(size.width * 0.58, size.height * 0.95)
      ..lineTo(size.width * 0.95, size.height * 0.95)
      ..close();
    canvas.drawPath(peak2, paint2);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ── Constellation painter — stars + lines ─────────────────────────────────────
class _ConstellationPainter extends CustomPainter {
  final Color color;
  _ConstellationPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Star positions (Orion-like pattern)
    final stars = [
      Offset(w * 0.50, h * 0.05), // top center — big star
      Offset(w * 0.20, h * 0.28), // top left
      Offset(w * 0.80, h * 0.22), // top right
      Offset(w * 0.35, h * 0.52), // mid left (belt)
      Offset(w * 0.50, h * 0.55), // mid center (belt)
      Offset(w * 0.65, h * 0.52), // mid right (belt)
      Offset(w * 0.18, h * 0.78), // bottom left
      Offset(w * 0.82, h * 0.75), // bottom right
      Offset(w * 0.50, h * 0.92), // bottom center
    ];

    final sizes = [7.0, 4.5, 5.0, 3.5, 3.5, 3.5, 4.5, 4.0, 3.5];

    // Draw connecting lines first
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final connections = [
      [0, 1], [0, 2], // top star to shoulders
      [1, 3], [2, 5], // shoulders to belt
      [3, 4], [4, 5], // belt
      [3, 6], [5, 7], // belt to feet
      [6, 8], [7, 8], // feet to bottom
    ];

    for (final conn in connections) {
      canvas.drawLine(stars[conn[0]], stars[conn[1]], linePaint);
    }

    // Draw stars
    for (int i = 0; i < stars.length; i++) {
      // Glow
      final glowPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.2)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, sizes[i]);
      canvas.drawCircle(stars[i], sizes[i] * 1.8, glowPaint);

      // Star core
      final starPaint = Paint()..color = Colors.white..style = PaintingStyle.fill;
      canvas.drawCircle(stars[i], sizes[i], starPaint);

      // Twinkle cross for big stars
      if (sizes[i] >= 5.0) {
        final crossPaint = Paint()
          ..color = Colors.white.withValues(alpha: 0.6)
          ..strokeWidth = 1.0
          ..style = PaintingStyle.stroke;
        final s = sizes[i] * 2.5;
        canvas.drawLine(
            Offset(stars[i].dx - s, stars[i].dy),
            Offset(stars[i].dx + s, stars[i].dy), crossPaint);
        canvas.drawLine(
            Offset(stars[i].dx, stars[i].dy - s),
            Offset(stars[i].dx, stars[i].dy + s), crossPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ── Data model ────────────────────────────────────────────────────────────────
class _OnboardPage {
  final List<Color> gradient;
  final Color iconBg;
  final String badge;
  final String title;
  final String subtitle;
  final String description;
  final List<String> features;
  final Color accentColor;
  final Widget? iconWidget;

  const _OnboardPage({
    required this.gradient,
    required this.iconBg,
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.features,
    required this.accentColor,
    this.iconWidget,
  });
}