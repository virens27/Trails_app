import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'main.dart';
import 'onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {

  late AnimationController _bgController;
  late Animation<double> _bgFade;

  late AnimationController _mountainController;
  late Animation<double> _mountainRise;

  late AnimationController _travellerController;
  late Animation<double> _travellerX;
  late Animation<double> _travellerFade;

  late AnimationController _birdsController;

  late AnimationController _logoController;
  late Animation<double> _logoFade;
  late Animation<double> _logoY;

  late AnimationController _taglineController;
  late Animation<double> _taglineFade;

  late AnimationController _progressController;
  late Animation<double> _progressValue;

  late AnimationController _sunController;

  late AnimationController _cloudController;
  late Animation<double> _cloudSlide;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    _bgController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));
    _bgFade = CurvedAnimation(parent: _bgController, curve: Curves.easeIn);

    _mountainController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200));
    _mountainRise = CurvedAnimation(
        parent: _mountainController, curve: Curves.easeOutCubic);

    _travellerController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1000));
    _travellerX = Tween<double>(begin: -0.3, end: 0.0).animate(
        CurvedAnimation(parent: _travellerController, curve: Curves.easeOut));
    _travellerFade =
        CurvedAnimation(parent: _travellerController, curve: Curves.easeIn);

    _birdsController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 4000))
      ..repeat();

    _logoController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _logoFade =
        CurvedAnimation(parent: _logoController, curve: Curves.easeIn);
    _logoY = Tween<double>(begin: -30, end: 0).animate(
        CurvedAnimation(parent: _logoController, curve: Curves.easeOutBack));

    _taglineController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _taglineFade =
        CurvedAnimation(parent: _taglineController, curve: Curves.easeIn);

    _progressController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2200));
    _progressValue = CurvedAnimation(
        parent: _progressController, curve: Curves.easeInOut);

    _sunController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2000))
      ..repeat(reverse: true);

    // Clouds drift slowly across
    _cloudController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 8000))
      ..repeat();
    _cloudSlide = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: _cloudController, curve: Curves.linear));

    _runSequence();
  }

  Future<void> _runSequence() async {
    await Future.delayed(const Duration(milliseconds: 100));
    _bgController.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    _mountainController.forward();

    await Future.delayed(const Duration(milliseconds: 700));
    _travellerController.forward();
    _logoController.forward();
    _progressController.forward();

    await Future.delayed(const Duration(milliseconds: 500));
    _taglineController.forward();

    await Future.delayed(const Duration(milliseconds: 2200));
    if (mounted) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const OnboardingScreen(),
          transitionsBuilder: (_, animation, __, child) =>
              FadeTransition(opacity: animation, child: child),
          transitionDuration: const Duration(milliseconds: 700),
        ),
      );
    }
  }

  @override
  void dispose() {
    _bgController.dispose();
    _mountainController.dispose();
    _travellerController.dispose();
    _birdsController.dispose();
    _logoController.dispose();
    _taglineController.dispose();
    _progressController.dispose();
    _sunController.dispose();
    _cloudController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: FadeTransition(
        opacity: _bgFade,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFB3E5FC), // sky blue top
                Color(0xFFE1F5FE), // light blue mid
                Color(0xFFE8F5E9), // pale green
                Color(0xFFC8E6C9), // forest green base
              ],
              stops: [0.0, 0.35, 0.65, 1.0],
            ),
          ),
          child: Stack(
            children: [

              // ── Clouds ───────────────────────────────────────────
              AnimatedBuilder(
                animation: _cloudSlide,
                builder: (_, __) {
                  final t = _cloudSlide.value;
                  return Stack(
                    children: [
                      // Cloud 1 — drifts slowly right
                      Positioned(
                        top: size.height * 0.04,
                        left: size.width * ((-0.3 + t * 1.4) % 1.3 - 0.1),
                        child: CustomPaint(
                          size: Size(size.width * 0.30, 40),
                          painter: _CloudPainter(opacity: 0.80),
                        ),
                      ),
                      // Cloud 2 — slower, higher
                      Positioned(
                        top: size.height * 0.02,
                        left: size.width * ((-0.6 + t * 0.9) % 1.3 - 0.1),
                        child: CustomPaint(
                          size: Size(size.width * 0.22, 30),
                          painter: _CloudPainter(opacity: 0.65),
                        ),
                      ),
                      // Cloud 3 — small, fast
                      Positioned(
                        top: size.height * 0.07,
                        left: size.width * ((-0.1 + t * 1.1) % 1.3 - 0.1),
                        child: CustomPaint(
                          size: Size(size.width * 0.18, 24),
                          painter: _CloudPainter(opacity: 0.55),
                        ),
                      ),
                    ],
                  );
                },
              ),

              // ── Sun ─────────────────────────────────────────────
              Positioned(
                top: size.height * 0.07,
                left: 0,
                right: 0,
                child: AnimatedBuilder(
                  animation: _sunController,
                  builder: (_, __) {
                    final pulse = _sunController.value;
                    return Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 78 + pulse * 16,
                            height: 78 + pulse * 16,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFFFE082)
                                  .withOpacity(0.28 + pulse * 0.08),
                            ),
                          ),
                          Container(
                            width: 55 + pulse * 8,
                            height: 55 + pulse * 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFFFD54F)
                                  .withOpacity(0.40 + pulse * 0.08),
                            ),
                          ),
                          Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFFF8F00),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // ── Birds ────────────────────────────────────────────
              AnimatedBuilder(
                animation: _birdsController,
                builder: (_, __) {
                  final t = _birdsController.value;
                  return Stack(
                    children: [
                      _buildBird(size, t, startX: -0.1, startY: 0.13, speed: 1.0, scale: 1.0),
                      _buildBird(size, t, startX: -0.2, startY: 0.11, speed: 0.85, scale: 0.75),
                      _buildBird(size, t, startX: -0.3, startY: 0.15, speed: 0.95, scale: 0.85),
                      _buildBird(size, t, startX: -0.05, startY: 0.10, speed: 0.75, scale: 0.65),
                      _buildBird(size, t, startX: -0.15, startY: 0.17, speed: 1.1, scale: 0.55),
                    ],
                  );
                },
              ),

              // ── Mountains ────────────────────────────────────────
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: AnimatedBuilder(
                  animation: _mountainRise,
                  builder: (_, __) {
                    return Transform.translate(
                      offset: Offset(0, (1 - _mountainRise.value) * 300),
                      child: Opacity(
                        opacity: _mountainRise.value.clamp(0.0, 1.0),
                        child: SizedBox(
                          height: size.height * 0.52,
                          child: Stack(
                            children: [
                              // Back mountains
                              CustomPaint(
                                size: Size(size.width, size.height * 0.52),
                                painter: _MountainPainter(layer: 0),
                              ),
                              // Mid mountains
                              CustomPaint(
                                size: Size(size.width, size.height * 0.52),
                                painter: _MountainPainter(layer: 1),
                              ),
                              // Front hills
                              CustomPaint(
                                size: Size(size.width, size.height * 0.52),
                                painter: _MountainPainter(layer: 2),
                              ),
                              // Ground
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  height: size.height * 0.09,
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Color(0xFF2E7D32),
                                        Color(0xFF1B5E20),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              // Pine trees
                              Positioned(
                                bottom: size.height * 0.08,
                                left: 0,
                                right: 0,
                                child: CustomPaint(
                                  size: Size(size.width, 65),
                                  painter: _TreesPainter(),
                                ),
                              ),
                              // Traveller
                              AnimatedBuilder(
                                animation: _travellerController,
                                builder: (_, __) {
                                  return Positioned(
                                    bottom: size.height * 0.082,
                                    left: size.width * (0.38 + _travellerX.value),
                                    child: Opacity(
                                      opacity: _travellerFade.value,
                                      child: CustomPaint(
                                        size: const Size(36, 72),
                                        painter: _TravellerPainter(),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // ── Center: Tralix + Logo + Badge ────────────────────
              Positioned(
                top: size.height * 0.18,
                left: 0,
                right: 0,
                child: AnimatedBuilder(
                  animation: _logoController,
                  builder: (_, __) {
                    return Transform.translate(
                      offset: Offset(0, _logoY.value),
                      child: FadeTransition(
                        opacity: _logoFade,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            // 1. BIG TRAILS TITLE
                            const Text(
                              'Trails',
                              style: TextStyle(
                                fontSize: 54,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF1B5E20),
                                letterSpacing: -1.5,
                                height: 1.0,
                              ),
                            ),

                            const SizedBox(height: 16),

                            // 2. LOGO IMAGE
                            Image.asset(
                              'assets/logo.png',
                              width: 150,
                              height: 150,
                              fit: BoxFit.contain,
                            ),

                            const SizedBox(height: 16),

                            // 3. OFFLINE NAVIGATION BADGE
                            FadeTransition(
                              opacity: _taglineFade,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 8),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2E7D32).withOpacity(0.10),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: const Color(0xFF2E7D32).withOpacity(0.28),
                                  ),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.offline_bolt,
                                        color: Color(0xFF388E3C), size: 14),
                                    SizedBox(width: 6),
                                    Text(
                                      'Offline navigation ready',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Color(0xFF2E7D32),
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.3,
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
                  },
                ),
              ),

              // ── Loading bar ──────────────────────────────────────
              Positioned(
                bottom: 44,
                left: 48,
                right: 48,
                child: FadeTransition(
                  opacity: _taglineFade,
                  child: Column(
                    children: [
                      const Text(
                        'Loading maps...',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF558B2F),
                          letterSpacing: 0.4,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: AnimatedBuilder(
                          animation: _progressValue,
                          builder: (_, __) => LinearProgressIndicator(
                            value: _progressValue.value,
                            backgroundColor:
                            const Color(0xFF2E7D32).withOpacity(0.15),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                                Color(0xFF2E7D32)),
                            minHeight: 3,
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
      ),
    );
  }

  Widget _buildBird(Size size, double t, {
    required double startX,
    required double startY,
    required double speed,
    required double scale,
  }) {
    final x = (startX + t * speed * 1.4) % 1.3 - 0.15;
    final y = startY + math.sin(t * math.pi * 2 * speed) * 0.018;
    final wingPhase = (t * speed * 6) % 1.0;
    return Positioned(
      left: size.width * x,
      top: size.height * y,
      child: CustomPaint(
        size: Size(22 * scale, 10 * scale),
        painter: _BirdPainter(wingPhase: wingPhase),
      ),
    );
  }
}

// ── Cloud painter ─────────────────────────────────────────────────────────────
class _CloudPainter extends CustomPainter {
  final double opacity;
  _CloudPainter({this.opacity = 1.0});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(opacity)
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    // Main cloud body — overlapping circles
    canvas.drawCircle(Offset(w * 0.30, h * 0.65), h * 0.50, paint);
    canvas.drawCircle(Offset(w * 0.50, h * 0.45), h * 0.65, paint);
    canvas.drawCircle(Offset(w * 0.68, h * 0.55), h * 0.55, paint);
    canvas.drawCircle(Offset(w * 0.82, h * 0.68), h * 0.42, paint);
    canvas.drawCircle(Offset(w * 0.18, h * 0.72), h * 0.38, paint);

    // Fill bottom flat base
    final basePaint = Paint()
      ..color = Colors.white.withOpacity(opacity)
      ..style = PaintingStyle.fill;
    canvas.drawRect(
        Rect.fromLTRB(w * 0.16, h * 0.70, w * 0.86, h * 1.05), basePaint);
  }

  @override
  bool shouldRepaint(covariant _CloudPainter old) => old.opacity != opacity;
}

// ── Bird ──────────────────────────────────────────────────────────────────────
class _BirdPainter extends CustomPainter {
  final double wingPhase;
  _BirdPainter({required this.wingPhase});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF4E342E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.height * 0.20
      ..strokeCap = StrokeCap.round;

    final wingDip = math.sin(wingPhase * math.pi * 2) * size.height * 0.45;
    final cx = size.width / 2;
    final cy = size.height / 2;

    final leftPath = Path()
      ..moveTo(cx, cy)
      ..quadraticBezierTo(cx * 0.5, cy - wingDip, 0, cy + wingDip * 0.3);
    canvas.drawPath(leftPath, paint);

    final rightPath = Path()
      ..moveTo(cx, cy)
      ..quadraticBezierTo(
          cx + (size.width - cx) * 0.5, cy - wingDip,
          size.width, cy + wingDip * 0.3);
    canvas.drawPath(rightPath, paint);
  }

  @override
  bool shouldRepaint(_BirdPainter old) => old.wingPhase != wingPhase;
}

// ── Mountains ─────────────────────────────────────────────────────────────────
class _MountainPainter extends CustomPainter {
  final int layer;
  _MountainPainter({required this.layer});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint;
    Path path = Path();

    if (layer == 0) {
      paint = Paint()
        ..color = const Color(0xFF81C784).withOpacity(0.5)
        ..style = PaintingStyle.fill;
      path.moveTo(0, size.height);
      path.lineTo(0, size.height * 0.58);
      path.lineTo(size.width * 0.10, size.height * 0.20);
      path.lineTo(size.width * 0.22, size.height * 0.46);
      path.lineTo(size.width * 0.35, size.height * 0.10);
      path.lineTo(size.width * 0.50, size.height * 0.36);
      path.lineTo(size.width * 0.63, size.height * 0.06);
      path.lineTo(size.width * 0.76, size.height * 0.30);
      path.lineTo(size.width * 0.88, size.height * 0.16);
      path.lineTo(size.width, size.height * 0.38);
      path.lineTo(size.width, size.height);
    } else if (layer == 1) {
      paint = Paint()
        ..color = const Color(0xFF388E3C).withOpacity(0.80)
        ..style = PaintingStyle.fill;
      path.moveTo(0, size.height);
      path.lineTo(0, size.height * 0.70);
      path.lineTo(size.width * 0.08, size.height * 0.42);
      path.lineTo(size.width * 0.18, size.height * 0.58);
      path.lineTo(size.width * 0.30, size.height * 0.28);
      path.lineTo(size.width * 0.42, size.height * 0.50);
      path.lineTo(size.width * 0.55, size.height * 0.22);
      path.lineTo(size.width * 0.68, size.height * 0.44);
      path.lineTo(size.width * 0.80, size.height * 0.32);
      path.lineTo(size.width * 0.92, size.height * 0.52);
      path.lineTo(size.width, size.height * 0.42);
      path.lineTo(size.width, size.height);
    } else {
      paint = Paint()
        ..color = const Color(0xFF1B5E20)
        ..style = PaintingStyle.fill;
      path.moveTo(0, size.height);
      path.lineTo(0, size.height * 0.80);
      path.lineTo(size.width * 0.12, size.height * 0.58);
      path.lineTo(size.width * 0.22, size.height * 0.70);
      path.lineTo(size.width * 0.34, size.height * 0.48);
      path.lineTo(size.width * 0.46, size.height * 0.66);
      path.lineTo(size.width * 0.58, size.height * 0.44);
      path.lineTo(size.width * 0.70, size.height * 0.63);
      path.lineTo(size.width * 0.82, size.height * 0.50);
      path.lineTo(size.width * 0.92, size.height * 0.66);
      path.lineTo(size.width, size.height * 0.56);
      path.lineTo(size.width, size.height);
    }

    path.close();
    canvas.drawPath(path, paint);

    // Snow caps on back layer only
    if (layer == 0) {
      final snowPaint = Paint()
        ..color = Colors.white.withOpacity(0.75)
        ..style = PaintingStyle.fill;
      _snowCap(canvas, snowPaint,
          size.width * 0.35, size.height * 0.10,
          size.width * 0.29, size.height * 0.24);
      _snowCap(canvas, snowPaint,
          size.width * 0.63, size.height * 0.06,
          size.width * 0.57, size.height * 0.20);
      _snowCap(canvas, snowPaint,
          size.width * 0.88, size.height * 0.16,
          size.width * 0.83, size.height * 0.28);
    }
  }

  void _snowCap(Canvas canvas, Paint paint,
      double px, double py, double bx, double by) {
    final path = Path()
      ..moveTo(px, py)
      ..lineTo(bx, by)
      ..lineTo(px + (px - bx), by)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ── Pine trees ────────────────────────────────────────────────────────────────
class _TreesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final darkGreen = Paint()
      ..color = const Color(0xFF1B5E20)
      ..style = PaintingStyle.fill;
    final trunk = Paint()
      ..color = const Color(0xFF5D4037)
      ..style = PaintingStyle.fill;

    final positions = [
      0.03, 0.09, 0.16, 0.23, 0.30,
      0.60, 0.67, 0.74, 0.81, 0.88, 0.94
    ];
    final scales = [
      1.0, 0.75, 0.90, 0.65, 0.80,
      0.85, 1.0, 0.70, 0.90, 0.75, 0.85
    ];

    for (int i = 0; i < positions.length; i++) {
      final cx = size.width * positions[i];
      final sc = scales[i];
      final h = size.height * sc;
      final hw = h * 0.28;

      canvas.drawRect(Rect.fromLTWH(cx - 2, h * 0.68, 4, h * 0.34), trunk);
      _tri(canvas, darkGreen, cx, 0,        hw * 0.55, h * 0.40);
      _tri(canvas, darkGreen, cx, h * 0.26, hw * 0.70, h * 0.54);
      _tri(canvas, darkGreen, cx, h * 0.46, hw * 0.88, h * 0.70);
    }
  }

  void _tri(Canvas canvas, Paint p,
      double cx, double top, double hw, double bot) {
    canvas.drawPath(
      Path()
        ..moveTo(cx, top)
        ..lineTo(cx - hw, bot)
        ..lineTo(cx + hw, bot)
        ..close(),
      p,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ── Traveller ─────────────────────────────────────────────────────────────────
class _TravellerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final body = Paint()
      ..color = const Color(0xFF1A237E)
      ..style = PaintingStyle.fill;
    final pack = Paint()
      ..color = const Color(0xFFE65100)
      ..style = PaintingStyle.fill;
    final hat = Paint()
      ..color = const Color(0xFF4E342E)
      ..style = PaintingStyle.fill;
    final pole = Paint()
      ..color = const Color(0xFF78909C)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;

    // Head
    canvas.drawCircle(Offset(w * 0.50, h * 0.08), w * 0.13, body);

    // Hat
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.30, h * 0.00, w * 0.40, h * 0.06),
            const Radius.circular(3)),
        hat);
    final brimPath = Path()
      ..moveTo(w * 0.22, h * 0.06)
      ..lineTo(w * 0.78, h * 0.06)
      ..lineTo(w * 0.72, h * 0.02)
      ..lineTo(w * 0.28, h * 0.02)
      ..close();
    canvas.drawPath(brimPath, hat);

    // Backpack
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.58, h * 0.14, w * 0.28, h * 0.26),
            const Radius.circular(4)),
        pack);

    // Body
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.26, h * 0.18)
        ..lineTo(w * 0.62, h * 0.18)
        ..lineTo(w * 0.58, h * 0.52)
        ..lineTo(w * 0.30, h * 0.52)
        ..close(),
      body,
    );

    // Left leg
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.30, h * 0.50)
        ..lineTo(w * 0.18, h * 0.78)
        ..lineTo(w * 0.06, h * 0.98)
        ..lineTo(w * 0.20, h * 0.98)
        ..lineTo(w * 0.34, h * 0.76)
        ..lineTo(w * 0.42, h * 0.52)
        ..close(),
      body,
    );

    // Right leg
    canvas.drawPath(
      Path()
        ..moveTo(w * 0.52, h * 0.50)
        ..lineTo(w * 0.68, h * 0.76)
        ..lineTo(w * 0.82, h * 0.98)
        ..lineTo(w * 0.94, h * 0.98)
        ..lineTo(w * 0.80, h * 0.74)
        ..lineTo(w * 0.62, h * 0.50)
        ..close(),
      body,
    );

    // Trekking pole
    canvas.drawLine(
        Offset(w * 0.22, h * 0.28), Offset(w * 0.02, h * 0.98), pole);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}