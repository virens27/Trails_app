import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:camera/camera.dart';

// ══════════════════════════════════════════════════════
// COMPREHENSIVE HIMALAYAN PEAKS DATABASE
// Covers: Uttarakhand, HP, Kashmir, Sikkim, NE India
// Works for: Ranthan Kharak, Ali Bedni, Roopkund,
//            Kedarkantha, Har Ki Dun, any Himalayan trek
// ══════════════════════════════════════════════════════
const List<Map<String, dynamic>> _allPeaks = [

  // ── GARHWAL HIMALAYA ────────────────────────────────
  {'name': 'Nanda Devi',        'lat': 30.3733, 'lng': 79.9925, 'alt': 7816, 'range': 'Garhwal'},
  {'name': 'Nanda Devi East',   'lat': 30.3500, 'lng': 80.0333, 'alt': 7434, 'range': 'Garhwal'},
  {'name': 'Trishul I',         'lat': 30.3167, 'lng': 79.7833, 'alt': 7120, 'range': 'Garhwal'},
  {'name': 'Trishul II',        'lat': 30.3100, 'lng': 79.7900, 'alt': 6690, 'range': 'Garhwal'},
  {'name': 'Trishul III',       'lat': 30.3050, 'lng': 79.7950, 'alt': 6007, 'range': 'Garhwal'},
  {'name': 'Nanda Ghunti',      'lat': 30.3667, 'lng': 79.7500, 'alt': 6309, 'range': 'Garhwal'},
  {'name': 'Chaukhamba I',      'lat': 30.7333, 'lng': 79.3667, 'alt': 7138, 'range': 'Garhwal'},
  {'name': 'Chaukhamba II',     'lat': 30.7167, 'lng': 79.3500, 'alt': 7068, 'range': 'Garhwal'},
  {'name': 'Chaukhamba III',    'lat': 30.7200, 'lng': 79.3600, 'alt': 6995, 'range': 'Garhwal'},
  {'name': 'Chaukhamba IV',     'lat': 30.7250, 'lng': 79.3650, 'alt': 6854, 'range': 'Garhwal'},
  {'name': 'Neelkanth',         'lat': 30.6667, 'lng': 79.4833, 'alt': 6596, 'range': 'Garhwal'},
  {'name': 'Kamet',             'lat': 30.9167, 'lng': 79.6000, 'alt': 7756, 'range': 'Garhwal'},
  {'name': 'Mana Peak',         'lat': 30.8667, 'lng': 79.5833, 'alt': 7273, 'range': 'Garhwal'},
  {'name': 'Hathi Parbat',      'lat': 30.8833, 'lng': 79.6167, 'alt': 6727, 'range': 'Garhwal'},
  {'name': 'Ghori Parbat',      'lat': 30.8667, 'lng': 79.6333, 'alt': 6590, 'range': 'Garhwal'},
  {'name': 'Maiktoli',          'lat': 30.2333, 'lng': 79.9500, 'alt': 6803, 'range': 'Garhwal'},
  {'name': 'Mrigthuni',         'lat': 30.2500, 'lng': 79.8833, 'alt': 6855, 'range': 'Garhwal'},
  {'name': 'Dunagiri',          'lat': 30.5500, 'lng': 79.9000, 'alt': 7066, 'range': 'Garhwal'},
  {'name': 'Deoprayag Peak',    'lat': 30.3833, 'lng': 79.7167, 'alt': 5100, 'range': 'Garhwal'},
  {'name': 'Kedarnath Peak',    'lat': 30.7333, 'lng': 79.0667, 'alt': 6940, 'range': 'Garhwal'},
  {'name': 'Kedarnath Dome',    'lat': 30.7500, 'lng': 79.0833, 'alt': 6831, 'range': 'Garhwal'},
  {'name': 'Shivling',          'lat': 30.8833, 'lng': 79.0667, 'alt': 6543, 'range': 'Garhwal'},
  {'name': 'Bhagirathi I',      'lat': 30.8667, 'lng': 78.9333, 'alt': 6856, 'range': 'Garhwal'},
  {'name': 'Bhagirathi II',     'lat': 30.8833, 'lng': 78.9333, 'alt': 6512, 'range': 'Garhwal'},
  {'name': 'Bhagirathi III',    'lat': 30.8833, 'lng': 78.9500, 'alt': 6454, 'range': 'Garhwal'},
  {'name': 'Gangotri I',        'lat': 30.9167, 'lng': 79.0833, 'alt': 6672, 'range': 'Garhwal'},
  {'name': 'Satopanth',         'lat': 30.8333, 'lng': 79.4167, 'alt': 7075, 'range': 'Garhwal'},
  {'name': 'Nilkantha',         'lat': 30.6667, 'lng': 79.4833, 'alt': 6596, 'range': 'Garhwal'},
  {'name': 'Thalaiya Sagar',    'lat': 30.9000, 'lng': 79.1333, 'alt': 6904, 'range': 'Garhwal'},
  {'name': 'Jogin I',           'lat': 30.9500, 'lng': 79.1000, 'alt': 6465, 'range': 'Garhwal'},
  {'name': 'Mandani Parbat',    'lat': 30.7833, 'lng': 79.2833, 'alt': 6193, 'range': 'Garhwal'},
  {'name': 'Bandarpunch',       'lat': 31.0167, 'lng': 78.3667, 'alt': 6316, 'range': 'Garhwal'},
  {'name': 'Swargarohini',      'lat': 31.0500, 'lng': 78.4000, 'alt': 6252, 'range': 'Garhwal'},
  {'name': 'Draupadi Ka Danda', 'lat': 30.9167, 'lng': 79.1667, 'alt': 5716, 'range': 'Garhwal'},
  {'name': 'Dang Thyal',        'lat': 30.2667, 'lng': 79.9167, 'alt': 6089, 'range': 'Garhwal'},
  {'name': 'Nanda Bhanar',      'lat': 30.3000, 'lng': 79.8833, 'alt': 5650, 'range': 'Garhwal'},

  // ── KUMAON HIMALAYA ─────────────────────────────────
  // These are headline peaks visible from Ranthan Top
  {'name': 'Nanda Kot',         'lat': 30.2833, 'lng': 80.0833, 'alt': 6861, 'range': 'Kumaon'},
  {'name': 'Panchachuli I',     'lat': 30.1833, 'lng': 80.4333, 'alt': 6355, 'range': 'Kumaon'},
  {'name': 'Panchachuli II',    'lat': 30.1667, 'lng': 80.4500, 'alt': 6904, 'range': 'Kumaon'},
  {'name': 'Panchachuli III',   'lat': 30.1500, 'lng': 80.4667, 'alt': 6312, 'range': 'Kumaon'},
  {'name': 'Panchachuli IV',    'lat': 30.1333, 'lng': 80.4833, 'alt': 6334, 'range': 'Kumaon'},
  {'name': 'Panchachuli V',     'lat': 30.1167, 'lng': 80.5000, 'alt': 6437, 'range': 'Kumaon'},
  {'name': 'Rajrambha',         'lat': 30.0500, 'lng': 80.4167, 'alt': 6537, 'range': 'Kumaon'},
  {'name': 'Hardeol',           'lat': 30.4000, 'lng': 80.1667, 'alt': 7151, 'range': 'Kumaon'},
  {'name': 'Tirsuli',           'lat': 30.3833, 'lng': 80.1500, 'alt': 7074, 'range': 'Kumaon'},
  {'name': 'Menaka',            'lat': 30.0833, 'lng': 80.4333, 'alt': 6000, 'range': 'Kumaon'},
  {'name': 'Ranthan Top',       'lat': 30.1390, 'lng': 79.8950, 'alt': 3930, 'range': 'Kumaon'},
  {'name': 'Namik Glacier Peak','lat': 30.1800, 'lng': 79.9100, 'alt': 4800, 'range': 'Kumaon'},

  // ── HIMACHAL PRADESH ────────────────────────────────
  {'name': 'Deo Tibba',         'lat': 32.0833, 'lng': 77.1833, 'alt': 6001, 'range': 'Kullu'},
  {'name': 'Indrasan',          'lat': 32.1167, 'lng': 77.1500, 'alt': 6221, 'range': 'Kullu'},
  {'name': 'Dibibokri',         'lat': 32.1500, 'lng': 77.1833, 'alt': 6405, 'range': 'Kullu'},
  {'name': 'Mulkila',           'lat': 32.5000, 'lng': 76.9333, 'alt': 6517, 'range': 'Lahaul'},
  {'name': 'Gepang Goh',        'lat': 32.3500, 'lng': 77.4167, 'alt': 6859, 'range': 'Lahaul'},
  {'name': 'Shigri Parbat',     'lat': 32.1667, 'lng': 77.6500, 'alt': 6526, 'range': 'Spiti'},
  {'name': 'Kanamo Peak',       'lat': 32.5333, 'lng': 78.1333, 'alt': 5964, 'range': 'Spiti'},
  {'name': 'Kullu Pumori',      'lat': 32.0167, 'lng': 77.1167, 'alt': 5651, 'range': 'Kullu'},
  {'name': 'Hanuman Tibba',     'lat': 32.2167, 'lng': 77.2000, 'alt': 5928, 'range': 'Kullu'},
  {'name': 'Friendship Peak',   'lat': 32.2333, 'lng': 77.2167, 'alt': 5289, 'range': 'Kullu'},
  {'name': 'Ladakhi',           'lat': 32.4833, 'lng': 77.5167, 'alt': 6108, 'range': 'Lahaul'},
  {'name': 'Manirang',          'lat': 31.9833, 'lng': 78.1000, 'alt': 6593, 'range': 'Spiti'},

  // ── KASHMIR / LADAKH ────────────────────────────────
  {'name': 'K2',                'lat': 35.8817, 'lng': 76.5133, 'alt': 8611, 'range': 'Karakoram'},
  {'name': 'Gasherbrum I',      'lat': 35.7236, 'lng': 76.6964, 'alt': 8080, 'range': 'Karakoram'},
  {'name': 'Gasherbrum II',     'lat': 35.7578, 'lng': 76.6536, 'alt': 8034, 'range': 'Karakoram'},
  {'name': 'Broad Peak',        'lat': 35.8117, 'lng': 76.5683, 'alt': 8051, 'range': 'Karakoram'},
  {'name': 'Stok Kangri',       'lat': 33.9667, 'lng': 77.6000, 'alt': 6153, 'range': 'Ladakh'},
  {'name': 'Nun',               'lat': 33.9833, 'lng': 76.0167, 'alt': 7135, 'range': 'Kashmir'},
  {'name': 'Kun',               'lat': 33.9667, 'lng': 76.0333, 'alt': 7077, 'range': 'Kashmir'},
  {'name': 'Kolahoi',           'lat': 34.2500, 'lng': 75.3333, 'alt': 5425, 'range': 'Kashmir'},
  {'name': 'Kang Yatze',        'lat': 33.6167, 'lng': 77.5333, 'alt': 6400, 'range': 'Ladakh'},
  {'name': 'Mentok Kangri',     'lat': 32.8833, 'lng': 78.1167, 'alt': 6250, 'range': 'Ladakh'},

  // ── SIKKIM / NORTHEAST ──────────────────────────────
  {'name': 'Kangchenjunga',     'lat': 27.7025, 'lng': 88.1475, 'alt': 8586, 'range': 'Sikkim'},
  {'name': 'Kabru',             'lat': 27.6167, 'lng': 88.1167, 'alt': 7412, 'range': 'Sikkim'},
  {'name': 'Talung',            'lat': 27.6500, 'lng': 88.0833, 'alt': 7349, 'range': 'Sikkim'},
  {'name': 'Pandim',            'lat': 27.6833, 'lng': 88.2167, 'alt': 6691, 'range': 'Sikkim'},
  {'name': 'Simvo',             'lat': 27.7500, 'lng': 88.2167, 'alt': 6812, 'range': 'Sikkim'},
  {'name': 'Tent Peak',         'lat': 27.8167, 'lng': 88.1500, 'alt': 7365, 'range': 'Sikkim'},
  {'name': 'Goecha La',         'lat': 27.7000, 'lng': 88.2833, 'alt': 4940, 'range': 'Sikkim'},

  // ── NEPAL BORDER VISIBLE FROM INDIA ─────────────────
  {'name': 'Everest',           'lat': 27.9881, 'lng': 86.9250, 'alt': 8849, 'range': 'Nepal'},
  {'name': 'Lhotse',            'lat': 27.9617, 'lng': 86.9333, 'alt': 8516, 'range': 'Nepal'},
  {'name': 'Makalu',            'lat': 27.8897, 'lng': 87.0883, 'alt': 8485, 'range': 'Nepal'},
  {'name': 'Cho Oyu',           'lat': 28.0942, 'lng': 86.6608, 'alt': 8188, 'range': 'Nepal'},
  {'name': 'Dhaulagiri',        'lat': 28.6983, 'lng': 83.4889, 'alt': 8167, 'range': 'Nepal'},
  {'name': 'Manaslu',           'lat': 28.5500, 'lng': 84.5592, 'alt': 8163, 'range': 'Nepal'},
  {'name': 'Annapurna I',       'lat': 28.5958, 'lng': 83.8203, 'alt': 8091, 'range': 'Nepal'},
  {'name': 'Api',               'lat': 30.0000, 'lng': 80.9167, 'alt': 7132, 'range': 'Nepal'},
  {'name': 'Saipal',            'lat': 29.8500, 'lng': 81.5000, 'alt': 7031, 'range': 'Nepal'},
];

// ══════════════════════════════════════════════════════
// HELPER FUNCTIONS
// ══════════════════════════════════════════════════════

double _degreesToRadians(double deg) => deg * pi / 180;

double _distanceKm(double lat1, double lng1, double lat2, double lng2) {
  const R = 6371.0;
  final dLat = _degreesToRadians(lat2 - lat1);
  final dLng = _degreesToRadians(lng2 - lng1);
  final a = sin(dLat / 2) * sin(dLat / 2) +
      cos(_degreesToRadians(lat1)) *
          cos(_degreesToRadians(lat2)) *
          sin(dLng / 2) *
          sin(dLng / 2);
  return R * 2 * atan2(sqrt(a), sqrt(1 - a));
}

double _bearingDeg(double lat1, double lng1, double lat2, double lng2) {
  final dLng = _degreesToRadians(lng2 - lng1);
  final rlat1 = _degreesToRadians(lat1);
  final rlat2 = _degreesToRadians(lat2);
  final y = sin(dLng) * cos(rlat2);
  final x =
      cos(rlat1) * sin(rlat2) - sin(rlat1) * cos(rlat2) * cos(dLng);
  return (atan2(y, x) * 180 / pi + 360) % 360;
}

double _elevationAngleDeg(double distKm, double myAlt, double peakAlt) {
  if (distKm <= 0) return 0;
  return atan2(peakAlt - myAlt, distKm * 1000) * 180 / pi;
}

// ══════════════════════════════════════════════════════
// PEAK FINDER SCREEN
// ══════════════════════════════════════════════════════
class PeakFinderScreen extends StatefulWidget {
  const PeakFinderScreen({super.key});

  @override
  State<PeakFinderScreen> createState() => _PeakFinderScreenState();
}

class _PeakFinderScreenState extends State<PeakFinderScreen> {
  CameraController? _camCtrl;
  double _compassHeading = 0;
  double _pitch          = 0;
  double _myLat          = 0;
  double _myLng          = 0;
  double _myAlt          = 0;
  bool   _gpsReady       = false;
  bool   _camReady       = false;
  double _searchRadiusKm = 300;

  List<Map<String, dynamic>> _visiblePeaks = [];

  // Field of view constants
  static const double _hFov = 60.0;
  static const double _vFov = 45.0;

  @override
  void initState() {
    super.initState();
    _initCamera();
    _initGps();
    _initSensors();
  }

  // ── Camera ──────────────────────────────────────────
  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;
      _camCtrl = CameraController(
          cameras.first, ResolutionPreset.high, enableAudio: false);
      await _camCtrl!.initialize();
      if (mounted) setState(() => _camReady = true);
    } catch (e) {
      debugPrint('Camera error: $e');
    }
  }

  // ── GPS ─────────────────────────────────────────────
  Future<void> _initGps() async {
    bool svc = await Geolocator.isLocationServiceEnabled();
    if (!svc) return;
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.deniedForever) return;

    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.best, distanceFilter: 10),
    ).listen((pos) {
      if (!mounted) return;
      setState(() {
        _myLat    = pos.latitude;
        _myLng    = pos.longitude;
        _myAlt    = pos.altitude;
        _gpsReady = true;
      });
      _updateVisiblePeaks();
    });
  }

  // ── Sensors — compass + accelerometer ───────────────
  void _initSensors() {
    FlutterCompass.events?.listen((e) {
      if (e.heading != null && mounted) {
        setState(() => _compassHeading = e.heading!);
        _updateVisiblePeaks();
      }
    });

    accelerometerEventStream().listen((e) {
      if (!mounted) return;
      final pitch =
          atan2(-e.x, sqrt(e.y * e.y + e.z * e.z)) * 180 / pi;
      setState(() => _pitch = pitch);
    });
  }

  // ── Core: find peaks in camera FOV ──────────────────
  void _updateVisiblePeaks() {
    if (!_gpsReady) return;

    // Start at 300km, auto-expand to 500km if no peaks found
    _searchRadiusKm = 300;
    var candidates  = _peaksInRadius(_searchRadiusKm);
    if (candidates.isEmpty) {
      _searchRadiusKm = 500;
      candidates      = _peaksInRadius(_searchRadiusKm);
    }

    final visible = <Map<String, dynamic>>[];

    for (final peak in candidates) {
      final lat  = peak['lat'] as double;
      final lng  = peak['lng'] as double;
      final alt  = peak['alt'] as int;

      final bearing   = _bearingDeg(_myLat, _myLng, lat, lng);
      final dist      = _distanceKm(_myLat, _myLng, lat, lng);
      final elevAngle = _elevationAngleDeg(dist, _myAlt, alt.toDouble());

      // Bearing difference from where camera is pointing
      double dBearing = bearing - _compassHeading;
      if (dBearing > 180) dBearing -= 360;
      if (dBearing < -180) dBearing += 360;

      // Vertical difference from camera pitch
      final dPitch = elevAngle - _pitch;

      // Is it inside the camera FOV?
      if (dBearing.abs() <= _hFov / 2 && dPitch.abs() <= _vFov / 2) {
        final screenX = (0.5 + dBearing / _hFov).clamp(0.05, 0.95);
        final screenY = (0.5 - dPitch / _vFov).clamp(0.05, 0.95);

        visible.add({
          ...peak,
          'dist':      dist,
          'bearing':   bearing,
          'elevAngle': elevAngle,
          'screenX':   screenX,
          'screenY':   screenY,
        });
      }
    }

    // Closer peaks rendered on top
    visible.sort((a, b) =>
        (a['dist'] as double).compareTo(b['dist'] as double));

    if (mounted) setState(() => _visiblePeaks = visible);
  }

  List<Map<String, dynamic>> _peaksInRadius(double radiusKm) {
    if (!_gpsReady) return [];
    return _allPeaks.where((p) {
      final d = _distanceKm(
          _myLat, _myLng, p['lat'] as double, p['lng'] as double);
      return d <= radiusKm;
    }).toList();
  }

  @override
  void dispose() {
    _camCtrl?.dispose();
    super.dispose();
  }

  // ── Color by altitude ────────────────────────────────
  Color _peakColor(int alt) {
    if (alt >= 8000) return Colors.red;
    if (alt >= 7000) return const Color(0xFFFF6B35);
    if (alt >= 6000) return Colors.amber;
    if (alt >= 5000) return Colors.lightGreenAccent;
    return Colors.cyanAccent;
  }

  String _formatAlt(int alt) =>
      '${(alt / 1000).toStringAsFixed(1)}k m';

  String _headingLabel(double h) {
    if (h < 22.5 || h >= 337.5) return 'N';
    if (h < 67.5)  return 'NE';
    if (h < 112.5) return 'E';
    if (h < 157.5) return 'SE';
    if (h < 202.5) return 'S';
    if (h < 247.5) return 'SW';
    if (h < 292.5) return 'W';
    return 'NW';
  }

  // ── BUILD ────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final top  = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(children: [

        // ── 1. Camera background ───────────────────────
        if (_camReady && _camCtrl != null)
          Positioned.fill(child: CameraPreview(_camCtrl!))
        else
          Container(color: Colors.black),

        // ── 2. Horizon line ────────────────────────────
        Positioned(
          top: size.height * 0.5,
          left: 0,
          right: 0,
          child: Container(height: 0.5, color: Colors.white24),
        ),

        // ── 3. Crosshair ───────────────────────────────
        Center(
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white54, width: 1),
            ),
          ),
        ),

        // ── 4. Peak labels ─────────────────────────────
        if (_gpsReady)
          ..._visiblePeaks.map((peak) {
            final x   = (peak['screenX'] as double) * size.width;
            final y   = (peak['screenY'] as double) * size.height;
            final alt = peak['alt'] as int;
            final dist = peak['dist'] as double;

            return Positioned(
              left: x - 60,
              top:  y - 54,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.7),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                          color: _peakColor(alt), width: 1.2),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          peak['name'] as String,
                          style: TextStyle(
                            color: _peakColor(alt),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          '${_formatAlt(alt)}  •  ${dist.toStringAsFixed(0)} km',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 18,
                    color: _peakColor(alt).withValues(alpha: 0.6),
                  ),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: _peakColor(alt),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            );
          }),

        // ── 5. Top bar ─────────────────────────────────
        Positioned(
          top: top + 8,
          left: 0,
          right: 0,
          child: Row(children: [
            // Back button
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.only(left: 12),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.arrow_back,
                    color: Colors.white, size: 22),
              ),
            ),
            const SizedBox(width: 10),
            // Title
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(children: [
                Icon(Icons.terrain, color: Colors.white, size: 18),
                SizedBox(width: 6),
                Text(
                  'PeakFinder',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ]),
            ),
            const Spacer(),
            // Compass bearing
            Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(
                  horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${_compassHeading.toStringAsFixed(0)}°  '
                    '${_headingLabel(_compassHeading)}',
                style: const TextStyle(
                    color: Colors.white, fontSize: 13),
              ),
            ),
          ]),
        ),

        // ── 6. Bottom status bar ───────────────────────
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 16, vertical: 12),
            color: Colors.black54,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statusItem(
                  icon: Icons.gps_fixed,
                  label: _gpsReady
                      ? 'GPS Active'
                      : 'Waiting for GPS...',
                  color: _gpsReady
                      ? Colors.greenAccent
                      : Colors.orange,
                ),
                _statusItem(
                  icon: Icons.landscape,
                  label: '${_visiblePeaks.length} peaks visible',
                  color: Colors.white,
                ),
                _statusItem(
                  icon: Icons.radar,
                  label: '${_searchRadiusKm.toInt()} km range',
                  color: Colors.white70,
                ),
              ],
            ),
          ),
        ),

        // ── 7. No peaks message ────────────────────────
        if (_gpsReady && _visiblePeaks.isEmpty)
          Center(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.explore,
                      color: Colors.white54, size: 36),
                  const SizedBox(height: 10),
                  Text(
                    '0 peaks within ${_searchRadiusKm.toInt()} km',
                    style: const TextStyle(
                        color: Colors.orange, fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Point camera toward the mountains\n'
                        'or move to higher ground',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: Colors.white54, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),

        // ── 8. GPS waiting message ─────────────────────
        if (!_gpsReady)
          Center(
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.75),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(
                      color: Colors.greenAccent),
                  SizedBox(height: 14),
                  Text(
                    'Acquiring GPS...',
                    style: TextStyle(
                        color: Colors.white70, fontSize: 14),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Please wait — may take 15-30 seconds',
                    style: TextStyle(
                        color: Colors.white38, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
      ]),
    );
  }

  Widget _statusItem({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 14),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: color, fontSize: 11)),
      ],
    );
  }
}