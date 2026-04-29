import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'plant_screen.dart';
import 'animal_screen.dart';
import 'peak_finder_screen.dart';
import 'skywalk_screen.dart';
import 'ranthan_map_screen.dart';
import 'splash_screen.dart';
import 'ali_bedni_map_screen.dart';

void main() {
  runApp(const MyApp());
}
// FIVE ELEMENTS — make this bigger
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),// ← changed from MapScreen()
    );
  }
}

// ══════════════════════════════════════════════
// TREK SELECTION SCREEN — NEW
// ══════════════════════════════════════════════
// ══════════════════════════════════════════════════════════
// REPLACE your TrekSelectionScreen class in main.dart
// with this entire block (TrekSelectionScreen + _TrekCard)
// ══════════════════════════════════════════════════════════

class TrekSelectionScreen extends StatelessWidget {
  const TrekSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
            stops: [0.0, 0.30, 0.65, 1.0],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const SizedBox(height: 16),

                // ── Header ──────────────────────────────────────
                Row(
                  children: [
                    // Logo small
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF2E7D32).withOpacity(0.15),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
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
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Offline badge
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

                const SizedBox(height: 28),

                // ── Page title ───────────────────────────────────
                const Text(
                  'Select Your Trek',
                  style: TextStyle(

                    color: Color(0xFF1B5E20),
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Choose your adventure below',
                  style: TextStyle(
                    color: Color(0xFF558B2F),
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                const SizedBox(height: 28),

                // ── Ranthan Kharak Card ──────────────────────────
                _TrekCard(
                  title: 'Ranthan Kharak Trek',
                  location: 'Bageshwar, Uttarakhand',
                  difficulty: 'Moderate',
                  difficultyColor: const Color(0xFFE65100),
                  difficultyBg: const Color(0xFFFFF3E0),
                  altitude: '3,928m',
                  distance: '38 km',
                  days: '5 Days',
                  icon: Icons.terrain,
                  accentColor: const Color(0xFF1565C0),
                  cardBg: Colors.white,
                  description:
                  'Best Rhododendron trek of India. '
                      'Alpine meadows, ridges and '
                      'stunning Himalayan panoramic views.',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const RanthanMapScreen()),
                  ),
                ),

                const SizedBox(height: 20),

                _TrekCard(
                  title: 'Ali Bedni Bugyal Trek',
                  location: 'Chamoli, Uttarakhand',
                  difficulty: 'Moderate',
                  difficultyColor: const Color(0xFFE65100),
                  difficultyBg: const Color(0xFFFFF3E0),
                  altitude: '3,800m',
                  distance: '31 km',
                  days: '5 Days',
                  icon: Icons.grass,
                  accentColor: const Color(0xFF388E3C),
                  cardBg: Colors.white,
                  description:
                  'Asia\'s largest alpine meadow with full-face views '
                      'of Trishul and Nanda Ghunti rising 7,000 ft '
                      'directly from the meadow.',
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const AliBedniMapScreen())),
                ),

                const SizedBox(height: 28),

                // ── Bottom all maps badge ────────────────────────
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.65),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: const Color(0xFF2E7D32).withOpacity(0.25),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF2E7D32).withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.offline_bolt,
                            color: Color(0xFF2E7D32), size: 16),
                        SizedBox(width: 8),
                        Text(
                          'All maps available offline',
                          style: TextStyle(
                            color: Color(0xFF2E7D32),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════
// REPLACE your _TrekCard class in main.dart with this
// ══════════════════════════════════════════════════════════

class _TrekCard extends StatelessWidget {
  final String title;
  final String location;
  final String difficulty;
  final Color difficultyColor;
  final Color difficultyBg;
  final String altitude;
  final String distance;
  final String days;
  final IconData icon;
  final Color accentColor;
  final Color cardBg;
  final String description;
  final VoidCallback onTap;

  const _TrekCard({
    required this.title,
    required this.location,
    required this.difficulty,
    required this.difficultyColor,
    required this.difficultyBg,
    required this.altitude,
    required this.distance,
    required this.days,
    required this.icon,
    required this.accentColor,
    required this.cardBg,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: accentColor.withOpacity(0.12),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Colored top banner ─────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.08),
                borderRadius:
                const BorderRadius.vertical(top: Radius.circular(24)),
                border: Border(
                  bottom: BorderSide(
                    color: accentColor.withOpacity(0.12),
                    width: 1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  // Icon
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: accentColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(icon, color: accentColor, size: 26),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            color: Color(0xFF1A1A2E),
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            Icon(Icons.location_on,
                                color: Colors.grey.shade500, size: 13),
                            const SizedBox(width: 3),
                            Text(
                              location,
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Difficulty badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: difficultyBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: difficultyColor.withOpacity(0.4),
                      ),
                    ),
                    child: Text(
                      difficulty,
                      style: TextStyle(
                        color: difficultyColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Body ───────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // Description
                  Text(
                    description,
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontSize: 13,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Stats row ─────────────────────────────────
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F5E9),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _stat(Icons.terrain, altitude, 'Altitude',
                            const Color(0xFF2E7D32)),
                        _divider(),
                        _stat(Icons.straighten, distance, 'Distance',
                            const Color(0xFF1565C0)),
                        _divider(),
                        _stat(Icons.calendar_today, days, 'Duration',
                            const Color(0xFFE65100)),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ── Start button ──────────────────────────────
                  GestureDetector(
                    onTap: onTap,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: accentColor.withOpacity(0.35),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Start Navigation',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                              letterSpacing: 0.3,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward,
                              color: Colors.white, size: 18),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Container(
      height: 30,
      width: 1,
      color: const Color(0xFF2E7D32).withOpacity(0.2),
    );
  }

  Widget _stat(IconData icon, String value, String label, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ══════════════════════════════════════════════
// PARVATI HILL MAP SCREEN — UNCHANGED
// ══════════════════════════════════════════════
class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  LatLng? currentLatLng;
  final MapController _mapController = MapController();
  bool _following = true;
  final List<LatLng> _breadcrumb = [];

  final List<Map<String, dynamic>> waypoints = [
    {
      'id': 1,
      'name': 'Your Starting Point',
      'latlng': LatLng(18.498248, 73.850416),
      'altitude': '570m',
      'story': 'Trek Begins',
      'info':
      'You are at the starting point. Parvati Hill entrance is '
          '400 metres west of here. Head west on Parvati Hill Road. '
          'The hill has 103 steps to the top — built in 1749 CE.',
      'activity':
      'GATHER GROUP: Quick briefing. Check water bottles. '
          'Estimated time to summit: 20-25 minutes.',
      'plant_hint':
      'Look for Bougainvillea along the road — introduced '
          'to Pune by the Peshwas from their coastal travels.',
      'reached': false,
    },
    {
      'id': 2,
      'name': 'Parvati Hill Entrance',
      'latlng': LatLng(18.497500, 73.847800),
      'altitude': '580m',
      'story': 'Gate of the Peshwas',
      'info':
      'You have reached the entrance gate of Parvati Hill. '
          'This site was built by Nanasaheb Peshwa in 1749 CE as '
          'a private hill retreat for the Peshwa rulers of Pune. '
          'The 103 steps ahead were hand-carved from basalt rock.',
      'activity':
      'GATHER GROUP: Read the historical board at the gate. '
          'Count the steps as you climb — first to reach top wins!',
      'plant_hint':
      'The large trees at the base are Rain Trees (Samanea saman) '
          '— their canopy closes before rain, a natural barometer.',
      'reached': false,
    },
    {
      'id': 3,
      'name': 'Halfway Rest Point',
      'latlng': LatLng(18.497400, 73.847200),
      'altitude': '620m',
      'story': 'The Lamp of the Peshwas',
      'info':
      'You are halfway up — approximately step 50 of 103. '
          'The stone lamp posts here were lit every evening during '
          'Peshwa rule as an offering to Goddess Parvati. '
          'Look back at the beautiful view of Pune city.',
      'activity':
      'GATHER GROUP: 5 minute rest. How many landmarks can '
          'the group identify from here? Shaniwar Wada is visible '
          'on a clear day to the north-east.',
      'plant_hint':
      'The succulent plants in rock cracks are Ghost Plants — '
          'they survive with zero soil on bare rock faces.',
      'reached': false,
    },
    {
      'id': 4,
      'name': 'Parvati Temple — Summit',
      'latlng': LatLng(18.497222, 73.846667),
      'altitude': '640m',
      'story': 'Summit of the Peshwas',
      'info':
      'SUMMIT! The Parvati Temple dedicated to Goddess Parvati '
          'was the private place of worship of the Peshwa rulers. '
          'The panoramic view covers all of Pune city and the '
          'Sahyadri range. Built in 1749 CE by Nanasaheb Peshwa.',
      'activity':
      'GATHER GROUP: Celebration! Group photo with Pune skyline. '
          'Each member shares one thing they learned today. '
          'Begin descent carefully — steps can be slippery.',
      'plant_hint':
      'The sacred Tulsi plants around the temple are tended '
          'daily by priests — worshipped in India for 3000 years '
          'for its powerful medicinal properties.',
      'reached': false,
    },
  ];

  final Distance _distanceCalc = Distance();
  Map<String, dynamic>? _activeWaypoint;
  bool _showGroupAlert = false;
  String _groupAlertMessage = '';
  double _currentAltitude = 0.0;
  double _distanceToNext = 0.0;

  int get _reachedCount =>
      waypoints.where((w) => w['reached'] == true).length;

  List<LatLng> get _trekPath =>
      waypoints.map((w) => w['latlng'] as LatLng).toList();

  @override
  void initState() {
    super.initState();
    _startTracking();
  }

  Future<void> _startTracking() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) return;

    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 5,
      ),
    ).listen((Position position) {
      final newLatLng = LatLng(position.latitude, position.longitude);
      final double gpsAltitude = position.altitude ?? 0.0;
      double distNext = 0.0;
      for (final wp in waypoints) {
        if (wp['reached'] == true) continue;
        distNext = _distanceCalc(newLatLng, wp['latlng'] as LatLng);
        break;
      }
      setState(() {
        currentLatLng = newLatLng;
        _breadcrumb.add(newLatLng);
        _currentAltitude = gpsAltitude;
        _distanceToNext = distNext;
      });
      if (_following) {
        _mapController.move(newLatLng, _mapController.camera.zoom);
      }
      _checkWaypointProximity(newLatLng);
    });
  }

  void _checkWaypointProximity(LatLng current) {
    for (final wp in waypoints) {
      if (wp['reached'] == true) continue;
      final double meters = _distanceCalc(current, wp['latlng'] as LatLng);
      if (meters < 80) {
        setState(() {
          wp['reached'] = true;
          _activeWaypoint = wp;
        });
        _triggerGroupAlert(wp);
        break;
      }
    }
  }

  void _triggerGroupAlert(Map<String, dynamic> wp) {
    setState(() {
      _groupAlertMessage = wp['activity'];
      _showGroupAlert = true;
    });
    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) setState(() => _showGroupAlert = false);
    });
  }

  void _closePanel() => setState(() => _activeWaypoint = null);

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    final panelOpen = _activeWaypoint != null;

    return Scaffold(
      backgroundColor: const Color(0xFF1a1a2e),
      body: Stack(
        children: [

          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(18.498248, 73.850416),
              initialZoom: 16,
              minZoom: 14,
              maxZoom: 18,  // ← updated for more zoom
              onTap: (_, __) => _closePanel(),
              onMapEvent: (event) {
                if (event is MapEventMoveStart) {
                  setState(() => _following = false);
                }
              },
            ),
            children: [
              TileLayer(
                urlTemplate:
                'assets/tiles/OSMPublicTransport/{z}/{x}/{y}.png',
                tileProvider: AssetTileProvider(),
                userAgentPackageName: 'com.example.flutter_projects',
                errorTileCallback: (tile, error, stack) {
                  debugPrint('Missing tile: ${tile.coordinates}');
                },
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: _trekPath,
                    color: Colors.white38,
                    strokeWidth: 3,
                  ),
                ],
              ),
              if (_breadcrumb.length > 1)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: _breadcrumb,
                      color: const Color(0xFFFF6B35),
                      strokeWidth: 4,
                      borderColor: Colors.white30,
                      borderStrokeWidth: 1.5,
                    ),
                  ],
                ),
              MarkerLayer(
                markers: waypoints.map((wp) {
                  final bool reached = wp['reached'] == true;
                  final bool isActive = _activeWaypoint == wp;
                  return Marker(
                    point: wp['latlng'] as LatLng,
                    width: 44,
                    height: 44,
                    child: GestureDetector(
                      onTap: () => setState(() => _activeWaypoint = wp),
                      child: Container(
                        decoration: BoxDecoration(
                          color: reached
                              ? const Color(0xFF4CAF50)
                              : isActive
                              ? const Color(0xFFFF6B35)
                              : Colors.white,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: reached
                                ? const Color(0xFF2E7D32)
                                : const Color(0xFFFF6B35),
                            width: 2.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black38, blurRadius: 8),
                          ],
                        ),
                        child: Center(
                          child: reached
                              ? const Icon(Icons.check,
                              color: Colors.white, size: 22)
                              : Text(
                            '${wp['id']}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                              color: isActive
                                  ? Colors.white
                                  : const Color(0xFFFF6B35),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              if (currentLatLng != null)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: currentLatLng!,
                      width: 22,
                      height: 22,
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF2196F3),
                          shape: BoxShape.circle,
                          border:
                          Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0x882196F3),
                              blurRadius: 12,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),

          // Top status bar
          Positioned(
            top: topPadding + 12,
            left: 16,
            right: 16,
            child: Column(
              children: [
                Row(
                  children: [
                    _pill(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: currentLatLng != null
                                  ? const Color(0xFF4CAF50)
                                  : const Color(0xFFFF9800),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            currentLatLng != null
                                ? 'GPS Active'
                                : 'Acquiring GPS...',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    _pill(
                      color: const Color(0xFFFF6B35),
                      child: Text(
                        '$_reachedCount / ${waypoints.length} points',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _pill(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.terrain,
                              color: Color(0xFF4CAF50), size: 14),
                          const SizedBox(width: 6),
                          Text(
                            '${_currentAltitude.toStringAsFixed(0)} m',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    _pill(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.near_me,
                              color: Color(0xFFFF6B35), size: 14),
                          const SizedBox(width: 6),
                          Text(
                            _distanceToNext >= 1000
                                ? '${(_distanceToNext / 1000).toStringAsFixed(2)} km'
                                : '${_distanceToNext.toStringAsFixed(0)} m to next',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Progress bar
          Positioned(
            top: topPadding + 108,
            left: 16,
            right: 16,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: _reachedCount / waypoints.length,
                backgroundColor: Colors.white24,
                valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFFFF6B35)),
                minHeight: 5,
              ),
            ),
          ),

          // Group alert banner
          AnimatedPositioned(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOutBack,
            top: _showGroupAlert ? topPadding + 80 : -200,
            left: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1565C0),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(color: Colors.black38, blurRadius: 16),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.group,
                        color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'GROUP NOTIFICATION',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _groupAlertMessage,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            height: 1.4,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () =>
                        setState(() => _showGroupAlert = false),
                    child: const Icon(Icons.close,
                        color: Colors.white54, size: 20),
                  ),
                ],
              ),
            ),
          ),

          // Right side FAB buttons
          Positioned(
            bottom: panelOpen ? 320 : 100,
            right: 16,
            child: Column(
              children: [
                FloatingActionButton.small(
                  heroTag: 'plant',
                  backgroundColor: const Color(0xFF2E7D32),
                  elevation: 6,
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const PlantScreen())),
                  child: const Icon(Icons.eco, color: Colors.white),
                ),
                const SizedBox(height: 10),
                FloatingActionButton.small(
                  heroTag: 'animal',
                  backgroundColor: const Color(0xFF1565C0),
                  elevation: 6,
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(
                          builder: (_) => const AnimalScreen())),
                  child: const Icon(Icons.pets, color: Colors.white),
                ),
                const SizedBox(height: 10),
                FloatingActionButton.small(
                  heroTag: 'peak',
                  backgroundColor: const Color(0xFF795548),
                  elevation: 6,
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(
                          builder: (_) => const PeakFinderScreen())),
                  child: const Icon(Icons.terrain, color: Colors.white),
                ),
                const SizedBox(height: 10),
                FloatingActionButton.small(
                  heroTag: 'skywalk',
                  backgroundColor: const Color(0xFF283593),
                  elevation: 6,
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(
                          builder: (_) => const SkyWalkScreen())),
                  child: const Icon(Icons.stars, color: Colors.white),
                ),
                const SizedBox(height: 10),
                FloatingActionButton.small(
                  heroTag: 'recenter',
                  backgroundColor: const Color(0xFF1a1a2e),
                  elevation: 6,
                  onPressed: () {
                    setState(() => _following = true);
                    if (currentLatLng != null) {
                      _mapController.move(
                          currentLatLng!, _mapController.camera.zoom);
                    }
                  },
                  child: const Icon(Icons.my_location,
                      color: Color(0xFFFF6B35)),
                ),
              ],
            ),
          ),

          // Waypoint bottom panel
          AnimatedPositioned(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            bottom: panelOpen ? 0 : -600,
            left: 0,
            right: 0,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 20,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 20, 12, 16),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF6B35),
                      borderRadius:
                      BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _activeWaypoint != null
                                    ? 'Waypoint ${_activeWaypoint!['id']} of ${waypoints.length}'
                                    : '',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                _activeWaypoint?['name'] ?? '',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  const Icon(Icons.terrain,
                                      color: Colors.white70, size: 13),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${_activeWaypoint?['altitude'] ?? ''}  •  '
                                        '${_activeWaypoint?['story'] ?? ''}',
                                    style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.my_location,
                                      color: Colors.white54, size: 12),
                                  const SizedBox(width: 4),
                                  Text(
                                    'You: ${_currentAltitude.toStringAsFixed(0)} m  •  '
                                        '${_distanceToNext >= 1000 ? "${(_distanceToNext / 1000).toStringAsFixed(2)} km away" : "${_distanceToNext.toStringAsFixed(0)} m away"}',
                                    style: const TextStyle(
                                      color: Colors.white60,
                                      fontSize: 11,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: _closePanel,
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: const BoxDecoration(
                              color: Colors.white24,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.close,
                                color: Colors.white, size: 18),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ConstrainedBox(
                    constraints:
                    const BoxConstraints(maxHeight: 300),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _activeWaypoint?['info'] ?? '',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Color(0xFF333333),
                              height: 1.7,
                            ),
                          ),
                          const SizedBox(height: 14),
                          _infoCard(
                            icon: Icons.eco,
                            iconColor: const Color(0xFF2E7D32),
                            bgColor: const Color(0xFFE8F5E9),
                            borderColor: const Color(0xFF4CAF50),
                            title: 'Plant to look for',
                            titleColor: const Color(0xFF2E7D32),
                            body: _activeWaypoint?['plant_hint'] ?? '',
                            bodyColor: const Color(0xFF1B5E20),
                          ),
                          const SizedBox(height: 10),
                          _infoCard(
                            icon: Icons.group,
                            iconColor: const Color(0xFF1565C0),
                            bgColor: const Color(0xFFE3F2FD),
                            borderColor: const Color(0xFF1565C0),
                            title: 'Group activity',
                            titleColor: const Color(0xFF1565C0),
                            body: _activeWaypoint?['activity'] ?? '',
                            bodyColor: const Color(0xFF0D47A1),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                const Color(0xFF2E7D32),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 13),
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              icon: const Icon(Icons.camera_alt),
                              label: const Text(
                                'Identify a Plant Here',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15),
                              ),
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                    const PlantScreen()),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height:
                    MediaQuery.of(context).padding.bottom + 8,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pill({required Widget child, Color? color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color ?? const Color(0xFF1a1a2e).withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black38, blurRadius: 8),
        ],
      ),
      child: child,
    );
  }

  Widget _infoCard({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required Color borderColor,
    required String title,
    required Color titleColor,
    required String body,
    required Color bodyColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: TextStyle(
                    fontSize: 13,
                    color: bodyColor,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}