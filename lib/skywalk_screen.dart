import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';

// ═══════════════════════════════════════════
//  MODEL
// ═══════════════════════════════════════════
class StarObject {
  final String name;
  final double ra;
  final double dec;
  final double magnitude;
  final String constellation;

  StarObject({
    required this.name,
    required this.ra,
    required this.dec,
    required this.magnitude,
    required this.constellation,
  });

  factory StarObject.fromJson(Map<String, dynamic> j) => StarObject(
    name: j['name'],
    ra: (j['ra'] as num).toDouble(),
    dec: (j['dec'] as num).toDouble(),
    magnitude: (j['magnitude'] as num).toDouble(),
    constellation: j['constellation'],
  );
}

// ═══════════════════════════════════════════
//  SCREEN
// ═══════════════════════════════════════════
class SkyWalkScreen extends StatefulWidget {
  const SkyWalkScreen({super.key});
  @override
  State<SkyWalkScreen> createState() => _SkyWalkScreenState();
}

class _SkyWalkScreenState extends State<SkyWalkScreen> {
  CameraController? _cam;
  List<StarObject> _stars = [];
  Position? _position;

  double _heading = 0;
  double _pitch = 0; // raw pitch from sensor

  bool _loading = true;
  String _status = 'Starting...';

  StreamSubscription? _compassSub;
  StreamSubscription? _gpsSub;
  StreamSubscription? _accelSub;

  static const double hFOV = 70.0;
  static const double vFOV = 55.0;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    await _initCamera();
    await _initGPS();
    _initCompass();
    _initTilt();
    await _loadStars();
    if (mounted) setState(() => _loading = false);
  }

  // ── Camera ─────────────────────────────────
  Future<void> _initCamera() async {
    setState(() => _status = 'Opening camera...');
    try {
      final cams = await availableCameras();
      _cam = CameraController(
        cams[0],
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await _cam!.initialize();
    } catch (e) {
      setState(() => _status = 'Camera error: $e');
    }
  }

  // ── GPS — fully offline ────────────────────
  Future<void> _initGPS() async {
    setState(() => _status = 'Getting location...');
    try {
      LocationPermission perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      // Try last known first — works offline instantly
      final last = await Geolocator.getLastKnownPosition();
      if (last != null && mounted) {
        setState(() => _position = last);
      }
      // Try fresh position with short timeout
      try {
        final fresh = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.medium,
          timeLimit: const Duration(seconds: 8),
        );
        if (mounted) setState(() => _position = fresh);
      } catch (_) {}

      _gpsSub = Geolocator.getPositionStream(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          distanceFilter: 20,
        ),
      ).listen((p) {
        if (mounted) setState(() => _position = p);
      });
    } catch (e) {
      _position = null;
    }
  }

  // ── Compass ────────────────────────────────
  void _initCompass() {
    _compassSub = FlutterCompass.events?.listen((e) {
      if (e.heading != null && mounted) {
        setState(() => _heading = e.heading!);
      }
    });
  }

  // ✅ FIXED TILT — uses abs() so works regardless of sign
  // Your phone: sky = -34°, ground = +50°
  // We use _pitch.abs() everywhere so both directions work
  void _initTilt() {
    _accelSub = accelerometerEventStream().listen((event) {
      if (!mounted) return;
      final g = sqrt(event.x * event.x +
          event.y * event.y +
          event.z * event.z);
      if (g > 0) {
        setState(() {
          _pitch =
              asin((event.z / g).clamp(-1.0, 1.0)) * 180 / pi;
        });
      }
    });
  }

  // ── Load stars ─────────────────────────────
  Future<void> _loadStars() async {
    setState(() => _status = 'Loading star catalog...');
    try {
      final raw =
      await rootBundle.loadString('assets/data/stars.json');
      final list = jsonDecode(raw) as List;
      if (mounted) {
        setState(() {
          _stars = list.map((e) => StarObject.fromJson(e)).toList();
        });
      }
    } catch (e) {
      setState(() => _status = 'stars.json error: $e');
    }
  }

  // ═══════════════════════════════════════════
  //  STAR MATH — RA/Dec → Alt/Az
  // ═══════════════════════════════════════════
  Map<String, double> _toAltAz(StarObject star) {
    final lat = (_position?.latitude ?? 18.4972) * pi / 180;
    final lon = _position?.longitude ?? 73.8467;

    final now = DateTime.now().toUtc();
    final jd = _julianDate(now);
    final gmst =
        (280.46061837 + 360.98564736629 * (jd - 2451545.0)) % 360;
    final lst = (gmst + lon) % 360;
    final ha = (lst - star.ra * 15.0 + 360) % 360;
    final haRad = ha * pi / 180;
    final decRad = star.dec * pi / 180;

    final sinAlt = sin(decRad) * sin(lat) +
        cos(decRad) * cos(lat) * cos(haRad);
    final alt = asin(sinAlt.clamp(-1.0, 1.0)) * 180 / pi;

    final cosAlt = cos(alt * pi / 180);
    double az = 0;
    if (cosAlt.abs() > 0.001) {
      final cosAz =
          (sin(decRad) - sin(alt * pi / 180) * sin(lat)) /
              (cosAlt * cos(lat));
      az = acos(cosAz.clamp(-1.0, 1.0)) * 180 / pi;
      if (sin(haRad) > 0) az = 360 - az;
    }
    return {'alt': alt, 'az': az};
  }

  double _julianDate(DateTime dt) {
    final y = dt.year;
    final m = dt.month;
    final d = dt.day +
        dt.hour / 24.0 +
        dt.minute / 1440.0 +
        dt.second / 86400.0;
    final a = ((14 - m) / 12).floor();
    final yr = y + 4800 - a;
    final mo = m + 12 * a - 3;
    return d +
        ((153 * mo + 2) / 5).floor() +
        365 * yr +
        (yr / 4).floor() -
        (yr / 100).floor() +
        (yr / 400).floor() -
        32045;
  }

  // ✅ Use abs pitch — works for both +ve and -ve tilt phones
  double get _effectivePitch => _pitch.abs();

  // Phone is pointing at sky if abs tilt > 20°
  bool get _pointingAtSky => _effectivePitch > 20;

  bool _isInView(double starAz, double starAlt) {
    double azDiff = (starAz - _heading + 360) % 360;
    if (azDiff > 180) azDiff -= 360;
    final altDiff = starAlt - _effectivePitch;
    return azDiff.abs() < hFOV / 2 && altDiff.abs() < vFOV / 2;
  }

  double _screenX(double starAz, double w) {
    double diff = (starAz - _heading + 360) % 360;
    if (diff > 180) diff -= 360;
    return w / 2 + (diff / (hFOV / 2)) * (w / 2);
  }

  double _screenY(double starAlt, double h) {
    final altDiff = starAlt - _effectivePitch;
    return h / 2 - (altDiff / (vFOV / 2)) * (h / 2);
  }

  double _starSize(double magnitude) {
    return (6 - magnitude).clamp(4.0, 14.0);
  }

  @override
  void dispose() {
    _cam?.dispose();
    _compassSub?.cancel();
    _gpsSub?.cancel();
    _accelSub?.cancel();
    super.dispose();
  }

  // ═══════════════════════════════════════════
  //  BUILD
  // ═══════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    if (_loading || _cam == null || !_cam!.value.isInitialized) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const CircularProgressIndicator(color: Colors.indigo),
            const SizedBox(height: 20),
            Text(_status,
                style: const TextStyle(
                    color: Colors.white, fontSize: 16)),
          ]),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(children: [

        // ── 1. Camera Feed ────────────────────
        SizedBox.expand(child: CameraPreview(_cam!)),

        // ── 2. Night overlay ──────────────────
        Container(color: Colors.black.withOpacity(0.30)),

        // ── 3. Stars + Labels ─────────────────
        LayoutBuilder(builder: (_, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;

          final visible = _stars.where((s) {
            final c = _toAltAz(s);
            return c['alt']! > -5 &&
                _isInView(c['az']!, c['alt']!);
          }).toList()
            ..sort((a, b) => a.magnitude.compareTo(b.magnitude));

          return Stack(
            children: visible.map((star) {
              final c = _toAltAz(star);
              final x = _screenX(c['az']!, w);
              final y = _screenY(c['alt']!, h);
              final size = _starSize(star.magnitude);

              final safeX = x.clamp(65.0, w - 65.0);
              final safeY = y.clamp(60.0, h - 80.0);

              return Positioned(
                left: safeX - 65,
                top: safeY - 50,
                child: _StarLabel(
                  name: star.name,
                  constellation: star.constellation,
                  dotSize: size,
                ),
              );
            }).toList(),
          );
        }),

        // ── 4. Top Bar ────────────────────────
        Positioned(
          top: 0, left: 0, right: 0,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.85),
                  Colors.transparent,
                ],
              ),
            ),
            padding: EdgeInsets.fromLTRB(
                16,
                MediaQuery.of(context).padding.top + 8,
                16,
                20),
            child: Row(children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.arrow_back,
                      color: Colors.white, size: 20),
                ),
              ),
              const SizedBox(width: 12),
              const Text('✨  SkyWalk',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black45,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(children: [
                  const Icon(Icons.explore,
                      color: Colors.indigo, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    '${_heading.toStringAsFixed(0)}°',
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    _pointingAtSky
                        ? Icons.arrow_upward
                        : Icons.screen_rotation,
                    color: _pointingAtSky
                        ? Colors.greenAccent
                        : Colors.indigo,
                    size: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${_effectivePitch.toStringAsFixed(0)}°',
                    style: TextStyle(
                      color: _pointingAtSky
                          ? Colors.greenAccent
                          : Colors.white70,
                      fontSize: 12,
                      fontWeight: _pointingAtSky
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ]),
              ),
            ]),
          ),
        ),

        // ── 5. Guide when not pointing at sky ─
        if (!_pointingAtSky)
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 80),
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.75),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                    color: Colors.indigo.withOpacity(0.7)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.arrow_upward,
                      color: Colors.indigo, size: 32),
                  const SizedBox(height: 8),
                  const Text(
                    'Tilt phone upward\nto see stars',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Current tilt: ${_effectivePitch.toStringAsFixed(0)}°  (need > 20°)',
                    style: const TextStyle(
                        color: Colors.white38, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),

        // ── 6. Horizon line ───────────────────
        if (_effectivePitch < 15)
          Positioned(
            top: MediaQuery.of(context).size.height * 0.55,
            left: 0,
            right: 0,
            child: Row(children: [
              const SizedBox(width: 16),
              Expanded(
                  child: Container(
                      height: 1, color: Colors.white24)),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text('HORIZON',
                    style: TextStyle(
                        color: Colors.white24, fontSize: 10)),
              ),
              Expanded(
                  child: Container(
                      height: 1, color: Colors.white24)),
              const SizedBox(width: 16),
            ]),
          ),

        // ── 7. Crosshair ─────────────────────
        Center(
          child: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              border:
              Border.all(color: Colors.white24, width: 1),
              shape: BoxShape.circle,
            ),
          ),
        ),

        // ── 8. Bottom Bar ─────────────────────
        Positioned(
          bottom: 0, left: 0, right: 0,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [
                  Colors.black.withOpacity(0.85),
                  Colors.transparent,
                ],
              ),
            ),
            padding: EdgeInsets.fromLTRB(
                16, 20, 16,
                MediaQuery.of(context).padding.bottom + 12),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.indigo.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: Colors.indigo.withOpacity(0.6)),
                    ),
                    child: Text(
                      _pointingAtSky
                          ? '🌟 Identifying stars above you...'
                          : '👆 Point phone at the sky to identify stars',
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 12),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tilt: ${_effectivePitch.toStringAsFixed(0)}°  •  '
                        'Heading: ${_heading.toStringAsFixed(0)}°  •  '
                        '${_stars.length} stars loaded',
                    style: const TextStyle(
                        color: Colors.white38, fontSize: 11),
                  ),
                ]),
          ),
        ),
      ]),
    );
  }
}

// ═══════════════════════════════════════════
//  STAR LABEL WIDGET
// ═══════════════════════════════════════════
class _StarLabel extends StatelessWidget {
  final String name;
  final String constellation;
  final double dotSize;

  const _StarLabel({
    required this.name,
    required this.constellation,
    required this.dotSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 130,
          padding: const EdgeInsets.symmetric(
              horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.78),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
                color: Colors.indigo.withOpacity(0.9),
                width: 1.2),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              constellation,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.indigo[200], fontSize: 10),
            ),
          ]),
        ),
        Container(
            width: 1,
            height: 10,
            color: Colors.indigo.withOpacity(0.7)),
        Container(
          width: dotSize,
          height: dotSize,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.lightBlueAccent.withOpacity(0.9),
                blurRadius: dotSize * 2.5,
                spreadRadius: dotSize * 0.8,
              ),
            ],
          ),
        ),
      ],
    );
  }
}