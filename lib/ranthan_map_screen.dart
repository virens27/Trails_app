import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'plant_screen.dart';
import 'animal_screen.dart';
import 'peak_finder_screen.dart';
import 'skywalk_screen.dart';

class RanthanMapScreen extends StatefulWidget {
  const RanthanMapScreen({super.key});

  @override
  State<RanthanMapScreen> createState() => _RanthanMapScreenState();
}

class _RanthanMapScreenState extends State<RanthanMapScreen> {
  LatLng? currentLatLng;
  final MapController _mapController = MapController();
  bool _following = true;
  final List<LatLng> _breadcrumb = [];

  // ══════════════════════════════════════════════════════
  // RANTHAN KHARAK — 5 WAYPOINTS
  // Circuit: Namik → Bajmani → Thal Thok → Summit → Namik
  // District: Bageshwar/Pithoragarh, Kumaon, Uttarakhand
  // ══════════════════════════════════════════════════════
  final List<Map<String, dynamic>> waypoints = [

    // ── WAYPOINT 1 ────────────────────────────────────
    {
      'id': 1,
      'name': 'Namik Village',
      'latlng': LatLng(30.0240, 79.8920),
      'altitude': '2,253 m  •  7,392 ft',
      'story': 'Start & End — Gateway to Ranthan',
      'info':
      'Namik is a quiet Kumaoni village in Pithoragarh district '
          'sitting at 2,253m on the edge of a forested ridge. '
          'It serves as both the START and RETURN point of the '
          'Ranthan Kharak circuit. The trail descends 2 km to cross '
          'the Ramganga River on a suspension bridge before the climb '
          'to Bajmani begins. A small Nanda Devi temple stands at '
          'the village square — seek blessings before starting. '
          'Last point with any mobile network — inform families now.',
      'activity':
      'GATHER GROUP at Namik village square. '
          'Fill ALL water bottles at the stream — '
          'next reliable source is at Bajmani. '
          'Check rain jackets, gaiters and first-aid kit. '
          'No ATM or network beyond this point. '
          'Brief the group: total circuit is ~35 km over 3-4 days.',
      'plant_hint':
      'Namik forests are dominated by Banj Oak '
          '(Quercus leucotrichophora) — large spreading trees '
          'whose acorns are fed to cattle in winter. '
          'Also spot Ringaal dwarf bamboo (Drepanostachyum '
          'falcatum) — locally used for baskets, roof beams '
          'and furniture. Wild Himalayan Strawberry '
          '(Fragaria nubicola) grows on sunny trail edges '
          'in May — tiny, intensely fragrant.',
      'wildlife_alert':
      'BIRD ZONE: Himalayan Monal (Lophophorus impejanus) '
          '— Uttarakhand\'s state bird — seen on forested slopes '
          'around Namik at dawn. The male has iridescent '
          'copper-green-purple plumage with a white back patch. '
          'Also watch for Khalij Pheasant in the oak '
          'undergrowth and Yellow-throated Marten '
          'bounding through tree branches near village outskirts.',
      'altitude_warning': '',
      'reached': false,
    },

    // ── WAYPOINT 2 ────────────────────────────────────
    {
      'id': 2,
      'name': 'Bajmani Kharak',
      'latlng': LatLng(30.0570, 79.8710),
      'altitude': '3,230 m  •  10,597 ft',
      'story': 'The Great Rhododendron Clearing',
      'info':
      'Bajmani Kharak (also written Bajimanian Kharak) at 3,230m '
          'is the first true high-altitude clearing of the trek. '
          '"Kharak" means the open grazing ground where shepherds '
          'gather their cattle — and this one is vast, undulating '
          'like a football field ringed by rhododendron and oak. '
          'The nearby Balchan Kund — a small serene pond — '
          'is a 15-minute walk from camp and magical at sunset. '
          'Overnight camping here on Day 1 of the trek.',
      'activity':
      'GATHER GROUP: Evening walk to Balchan Kund '
          '(15 minutes from camp). '
          'The pond reflects the surrounding ridge at sunset '
          '— photography spot! '
          'After dark: listen for Collared Owlet calls '
          'from the forest edge — persistent, repetitive whistle. '
          'In April-May: rhododendron bloom makes the trail '
          'look like it is on fire with red and pink.',
      'plant_hint':
      'RHODODENDRON CAPITAL of the trek. Three species bloom '
          'simultaneously in April: '
          'Rhododendron arboreum (red, 10m tall trees — '
          'buransh, state flower of Uttarakhand), '
          'Rhododendron campanulatum (pink-purple, dwarf shrubs), '
          'Rhododendron barbatum (white with blood-red '
          'spotted throat). Locals make a sweet-sour sherbet '
          'from buransh flowers — try it at Namik on return. '
          'Also look for tree mosses and hanging lichens '
          'on oak branches — sign of pure air quality.',
      'wildlife_alert':
      'BEAR TERRITORY BEGINS HERE. '
          'Himalayan Black Bear (Ursus thibetanus) is active '
          'in rhododendron forests — attracted by berries. '
          'Seal all food in bags, keep distance from tents. '
          'Make noise while walking — bears avoid humans '
          'when warned. '
          'Barking Deer (Muntiacus muntjak) common at meadow '
          'edges at dusk — alarm call sounds exactly like a '
          'dog barking — very startling at night! '
          'Red Fox may visit camp attracted by food smells.',
      'altitude_warning':
      '⚠️ AMS ALERT: 3,230 m — gained ~1,000 m today. '
          'Mild headache is common and normal at this altitude. '
          'Drink minimum 3-4 liters of water today. '
          'Tell your trek leader if you feel nauseous '
          'or short of breath at rest.',
      'reached': false,
    },

    // ── WAYPOINT 3 ────────────────────────────────────
    {
      'id': 3,
      'name': 'Thal Thok',
      'latlng': LatLng(30.0850, 79.8510),
      'altitude': '3,383 m  •  11,099 ft',
      'story': 'The Ridge Where Kumaon Opens Up',
      'info':
      'Thal Thok at 3,383m is the most breathtaking viewpoint '
          'of the entire Ranthan Kharak trek — a sharp ridge walk '
          'where the full Kumaon and Garhwal ranges simultaneously '
          'come into view. To the EAST: Nanda Kot (6,861m) — '
          'jagged and dramatic. To the WEST: the five Panchachuli '
          'peaks (up to 6,904m) perfectly lined in a row. '
          'Straight ahead: Ranthan Top. Below: the valley '
          'drops away into rolling pine-oak forests. '
          'Chophu Top ridge is the campsite just beyond here.',
      'activity':
      'GATHER GROUP: PEAK IDENTIFICATION session at Thal Thok! '
          'Open PeakFinder — from this ridge you should see: '
          'Nanda Devi (7,816m), Nanda Devi East (7,434m), '
          'Nanda Kot (6,861m), Mrigthuni (6,855m), '
          'Dangthal (6,089m), Panchachuli range. '
          'Sunrise from Thal Thok / Chophu camp '
          'is one of the finest in all of Kumaon — '
          'wake up at 4:30 AM for full alpenglow.',
      'plant_hint':
      'At the treeline watch for Himalayan Birch '
          '(Betula utilis) — beautiful white-barked trees '
          'with peeling paper-thin bark. '
          'This "bhojpatra" bark was used in ancient India '
          'to write religious texts and Vedic mantras. '
          'Also find Potentilla fruticosa (shrubby cinquefoil) '
          '— low spreading shrub with bright butter-yellow '
          '5-petalled flowers that carpet ridge edges in summer. '
          'Juniper (Juniperus communis) grows flat along '
          'rocks at this altitude — very fragrant when crushed.',
      'wildlife_alert':
      'RAPTOR RIDGE — best bird watching point of the trek. '
          'Lammergeier / Bearded Vulture (Gypaetus barbatus): '
          'wingspan 2.5m+, distinctive diamond-shaped tail, '
          'orange-white underparts. Drops bones from height '
          'to crack them on rocks — unique feeding behavior. '
          'Golden Eagle (Aquila chrysaetos): dark brown, '
          'golden nape, soars on ridge thermals. '
          'Himalayan Griffon Vulture: massive, pale body '
          'with dark flight feathers, often in groups. '
          'Himalayan Pika (Ochotona): small tailless '
          'rabbit-like animal lives in rock piles '
          '— very active midday, calls like a squeak.',
      'altitude_warning':
      '🔴 AMS RISK: 3,383 m (11,100 ft). '
          'You have crossed the 3,300 m threshold. '
          'Symptoms: persistent headache, loss of appetite, '
          'dizziness, nausea, difficulty sleeping. '
          'If two or more symptoms appear — descend to '
          'Bajmani immediately. Never ascend with AMS.',
      'reached': false,
    },

    // ── WAYPOINT 4 ────────────────────────────────────
    {
      'id': 4,
      'name': 'Ranthan Top — Summit',
      'latlng': LatLng(30.1200, 79.8780),
      'altitude': '3,928 m  •  12,887 ft',
      'story': 'Roof of Kumaon — 360° Himalayan Panorama',
      'info':
      'SUMMIT! Ranthan Top at 3,928m is the highest point '
          'of the entire trek and one of the finest panoramic '
          'viewpoints in the Kumaon Himalayas. '
          'The ridge summit gives 360-degree views of: '
          'Nanda Devi (7,816m — India\'s highest within borders), '
          'Nanda Devi East / Sunanda Devi (7,434m), '
          'Nanda Kot (6,861m), Mrigthuni (6,855m), '
          'Dangthal (6,089m), and the entire Panchachuli range. '
          'The terrain beyond this ridge enters the Namik '
          'Glacier area — source of the Ramganga river.',
      'activity':
      'SUMMIT CELEBRATION! '
          'Open PeakFinder — maximum peak visibility here. '
          'You should see 10-15 peaks on a clear day. '
          'Spend max 30 minutes at summit — '
          'weather changes very fast at 3,928 m. '
          'Group photo with the Nanda Devi backdrop. '
          'Begin descent to Namik via Thal Thok '
          'before noon — do NOT rush downhill. '
          'Most trek injuries happen on descent.',
      'plant_hint':
      'At 3,928m only the hardiest alpine plants survive. '
          'Look for BRAHMAKAMAL (Saussurea obvallata) — '
          'the most sacred flower of Uttarakhand, blooms '
          'July-September. Cream-colored with papery bracts, '
          'grows only above 3,500m on rocky slopes. '
          'Edelweiss (Leontopodium himalayanum) — woolly '
          'white star-shaped flowers on rocky ground. '
          'Cushion plants — dome-shaped, hug the ground '
          'tightly to survive extreme wind and cold. '
          'Aconitum / Monkshood — tall purple flowers, '
          'beautiful but highly toxic.',
      'wildlife_alert':
      'SUMMIT WILDLIFE: '
          'Snow Pigeon (Columba leuconota): white body, '
          'grey wings, flocks circle the summit ridge. '
          'Alpine Chough (Pyrrhocorax graculus): glossy '
          'black with yellow bill — will hop very close '
          'to you looking for food. Do NOT feed them. '
          'BLUE SHEEP / BHARAL (Pseudois nayaur): '
          'large herds of 20-50 graze upper ridges — '
          'grey-blue coat blends with rocks. '
          'Where Bharal graze — SNOW LEOPARD is watching. '
          'Scan all rocky outcrops above the meadow '
          'with binoculars carefully.',
      'altitude_warning':
      '🔴 EXTREME ALTITUDE: 3,928 m (12,887 ft). '
          'This is the highest point of your trek. '
          'Move slowly. Breathe deeply and steadily. '
          'Hypoxia (oxygen shortage) affects EVERYONE here. '
          'DESCEND IMMEDIATELY if: severe splitting headache, '
          'vomiting, loss of coordination, or confusion. '
          'These are signs of HACE — a medical emergency.',
      'reached': false,
    },

    // ── WAYPOINT 5 ────────────────────────────────────
    {
      'id': 5,
      'name': 'Namik Village — Return',
      'latlng': LatLng(30.0240, 79.8920),
      'altitude': '2,253 m  •  7,392 ft',
      'story': 'Circuit Complete — Welcome Back!',
      'info':
      'You have completed the full Ranthan Kharak circuit — '
          '~35 km round trip from Namik Village back to Namik. '
          'The descent from Ranthan Top via Thal Thok and Bajmani '
          'back to Namik takes 6-8 hours on the final day. '
          'At Namik you can find basic local food, tea and '
          'shared taxis back to Bageshwar. '
          'Celebrate with a cup of buransh sherbet — '
          'the local rhododendron flower drink that trekkers '
          'call the "taste of Kumaon."',
      'activity':
      'CELEBRATION! Full circuit complete. '
          'Group debrief: everyone shares their favorite moment. '
          'Try BURANSH SHERBET at Namik (April-May season). '
          'Shared taxis to Bageshwar leave from road-head. '
          'Last ATM is in Bageshwar — withdraw cash there. '
          'Network returns at Namik — call families to '
          'confirm safe return from the trek.',
      'plant_hint':
      'On the final descent notice how the vegetation '
          'changes as you lose altitude — from bare rocky '
          'alpine to rhododendron forest to dense oak woodland. '
          'This altitudinal zonation (change of plant species '
          'with altitude) happens every 200-300m — '
          'Ranthan Kharak shows it perfectly across 1,700m '
          'of elevation change. '
          'Wild Himalayan Raspberry (Rubus ellipticus) '
          'grows abundantly on the lower trail — '
          'yellow-orange berries, eat them fresh on the walk.',
      'wildlife_alert':
      'RETURN ZONE: Lower forest is active with birds '
          'in the late afternoon. '
          'Great Barbet (Psilopogon virens): India\'s largest '
          'barbet — electric blue-green head, massive yellow '
          'bill, loud "pi-oh" call that echoes through oak forest. '
          'Rufous Treecreeper: small bird spiraling upward '
          'on tree trunks searching for insects in bark. '
          'Himalayan Bulbul: grey-brown with yellow vent '
          'and black crest — constant cheerful song. '
          'Streaked Laughingthrush: noisy gregarious flocks '
          'in the undergrowth.',
      'altitude_warning':
      '✅ SAFE ZONE: 2,253 m — AMS risk gone. '
          'Watch your footing — knees strain on '
          'long downhill stretches. Use trekking poles. '
          'Take short breaks every 45 minutes on descent '
          'to rest knee joints.',
      'reached': false,
    },
  ];

  // ═══════════════════════════════════════
  // STATE VARIABLES
  // ═══════════════════════════════════════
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

  // Teal theme — Ranthan Kharak signature color
  static const Color _primary = Color(0xFF00838F);
  static const Color _accent  = Color(0xFF26C6DA);
  static const Color _bg      = Color(0xFF071820);

  @override
  void initState() {
    super.initState();
    _startTracking();
  }

  // ═══════════════════════════════════════
  // GPS TRACKING
  // ═══════════════════════════════════════
  Future<void> _startTracking() async {
    bool svc = await Geolocator.isLocationServiceEnabled();
    if (!svc) return;
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.deniedForever) return;

    Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 5,
      ),
    ).listen((Position pos) {
      final newLatLng = LatLng(pos.latitude, pos.longitude);

      // Distance to next unreached waypoint
      double distNext = 0.0;
      for (final wp in waypoints) {
        if (wp['reached'] == true) continue;
        distNext = _distanceCalc(newLatLng, wp['latlng'] as LatLng);
        break;
      }

      setState(() {
        currentLatLng = newLatLng;
        _breadcrumb.add(newLatLng);
        _currentAltitude = pos.altitude;
        _distanceToNext = distNext;
      });

      if (_following) {
        _mapController.move(newLatLng, _mapController.camera.zoom);
      }
      _checkProximity(newLatLng);
    });
  }

  void _checkProximity(LatLng pos) {
    for (final wp in waypoints) {
      if (wp['reached'] == true) continue;
      final double m = _distanceCalc(pos, wp['latlng'] as LatLng);
      if (m < 150) {
        setState(() {
          wp['reached'] = true;
          _activeWaypoint = wp;
        });
        _fireAlert(wp);
        break;
      }
    }
  }

  void _fireAlert(Map<String, dynamic> wp) {
    setState(() {
      _groupAlertMessage = wp['activity'];
      _showGroupAlert = true;
    });
    Future.delayed(const Duration(seconds: 8), () {
      if (mounted) setState(() => _showGroupAlert = false);
    });
  }

  void _closePanel() => setState(() => _activeWaypoint = null);

  // ═══════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final panelOpen = _activeWaypoint != null;

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(children: [

        // ── MAP ───────────────────────────────────────
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: LatLng(30.0700, 79.8750),
            initialZoom: 13,
            minZoom: 11,
            maxZoom: 16,
            onTap: (_, __) => _closePanel(),
            onMapEvent: (e) {
              if (e is MapEventMoveStart) {
                setState(() => _following = false);
              }
            },
          ),
          children: [
            // Offline tiles
            TileLayer(
              urlTemplate:
              'assets/tiles/OSMPublicTransport/{z}/{x}/{y}.png',
              tileProvider: AssetTileProvider(),
              userAgentPackageName: 'com.example.flutter_projects',
              errorTileCallback: (tile, error, stack) =>
                  debugPrint('Tile missing: ${tile.coordinates}'),
            ),
            // Trek route line
            PolylineLayer(polylines: [
              Polyline(
                points: _trekPath,
                color: Colors.white24,
                strokeWidth: 3,
              ),
            ]),
            // Breadcrumb trail
            if (_breadcrumb.length > 1)
              PolylineLayer(polylines: [
                Polyline(
                  points: _breadcrumb,
                  color: _accent,
                  strokeWidth: 4,
                  borderColor: Colors.white30,
                  borderStrokeWidth: 1.5,
                ),
              ]),
            // Waypoint markers
            MarkerLayer(
              markers: waypoints.map((wp) {
                final reached = wp['reached'] == true;
                final active  = _activeWaypoint == wp;
                final isSummit = wp['id'] == 4;
                return Marker(
                  point: wp['latlng'] as LatLng,
                  width: 46, height: 46,
                  child: GestureDetector(
                    onTap: () =>
                        setState(() => _activeWaypoint = wp),
                    child: Container(
                      decoration: BoxDecoration(
                        color: reached
                            ? _primary
                            : active
                            ? _accent
                            : Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSummit
                              ? Colors.amber
                              : _accent,
                          width: isSummit ? 3 : 2.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: isSummit
                                ? Colors.amber.withValues(alpha: 0.4)
                                : Colors.black38,
                            blurRadius: isSummit ? 14 : 8,
                          ),
                        ],
                      ),
                      child: Center(
                        child: reached
                            ? const Icon(Icons.check,
                            color: Colors.white, size: 22)
                            : isSummit
                            ? const Icon(Icons.terrain,
                            color: Colors.amber, size: 20)
                            : Text('${wp['id']}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                              color: active
                                  ? Colors.white
                                  : _primary,
                            )),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            // GPS blue dot
            if (currentLatLng != null)
              MarkerLayer(markers: [
                Marker(
                  point: currentLatLng!,
                  width: 22, height: 22,
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF2196F3),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x882196F3),
                          blurRadius: 14,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                  ),
                ),
              ]),
          ],
        ),

        // ── STATUS PILLS ──────────────────────────────
        Positioned(
          top: top + 12, left: 16, right: 16,
          child: Column(children: [
            Row(children: [
              _pill(child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8, height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: currentLatLng != null
                          ? const Color(0xFF4CAF50)
                          : Colors.orange,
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
                        fontWeight: FontWeight.w500),
                  ),
                ],
              )),
              const Spacer(),
              _pill(
                color: _primary,
                child: Text(
                  '$_reachedCount / ${waypoints.length} stops',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ]),
            const SizedBox(height: 8),
            Row(children: [
              _pill(child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.terrain, color: _accent, size: 14),
                  const SizedBox(width: 6),
                  Text(
                    '${_currentAltitude.toStringAsFixed(0)} m',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              )),
              const SizedBox(width: 8),
              _pill(child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.near_me, color: _accent, size: 14),
                  const SizedBox(width: 6),
                  Text(
                    _distanceToNext >= 1000
                        ? '${(_distanceToNext / 1000).toStringAsFixed(2)} km to next'
                        : '${_distanceToNext.toStringAsFixed(0)} m to next',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600),
                  ),
                ],
              )),
            ]),
          ]),
        ),

        // Progress bar
        Positioned(
          top: top + 108, left: 16, right: 16,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _reachedCount / waypoints.length,
              backgroundColor: Colors.white24,
              valueColor: AlwaysStoppedAnimation<Color>(_accent),
              minHeight: 5,
            ),
          ),
        ),

        // ── GROUP ALERT BANNER ────────────────────────
        AnimatedPositioned(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutBack,
          top: _showGroupAlert ? top + 78 : -220,
          left: 16, right: 16,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1565C0),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(color: Colors.black38, blurRadius: 16)
              ],
            ),
            child: Row(children: [
              Container(
                width: 38, height: 38,
                decoration: const BoxDecoration(
                    color: Colors.white24, shape: BoxShape.circle),
                child: const Icon(Icons.group,
                    color: Colors.white, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('GROUP ACTIVITY',
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: 10,
                            letterSpacing: 1.5,
                            fontWeight: FontWeight.bold)),
                    const SizedBox(height: 3),
                    Text(_groupAlertMessage,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            height: 1.4),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () =>
                    setState(() => _showGroupAlert = false),
                child: const Icon(Icons.close,
                    color: Colors.white54, size: 20),
              ),
            ]),
          ),
        ),

        // ── FLOATING ACTION BUTTONS ───────────────────
        Positioned(
          bottom: panelOpen ? 430 : 100,
          right: 16,
          child: Column(children: [
            _fab('rk_plant', const Color(0xFF2E7D32),
                Icons.eco, () => _push(const PlantScreen())),
            const SizedBox(height: 10),
            _fab('rk_animal', _primary,
                Icons.pets, () => _push(const AnimalScreen())),
            const SizedBox(height: 10),
            _fab('rk_peak', const Color(0xFF6D4C41),
                Icons.terrain, () => _push(const PeakFinderScreen())),
            const SizedBox(height: 10),
            _fab('rk_sky', const Color(0xFF283593),
                Icons.stars, () => _push(const SkyWalkScreen())),
            const SizedBox(height: 10),
            _fab('rk_center', _bg, Icons.my_location, () {
              setState(() => _following = true);
              if (currentLatLng != null) {
                _mapController.move(
                    currentLatLng!, _mapController.camera.zoom);
              }
            }, iconColor: _accent),
          ]),
        ),

        // ── WAYPOINT PANEL ────────────────────────────
        AnimatedPositioned(
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
          bottom: panelOpen ? 0 : -1000,
          left: 0, right: 0,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.vertical(top: Radius.circular(24)),
              boxShadow: [
                BoxShadow(
                    color: Colors.black26,
                    blurRadius: 24,
                    offset: Offset(0, -4))
              ],
            ),
            child: Column(mainAxisSize: MainAxisSize.min, children: [

              // Panel header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 20, 14, 16),
                decoration: BoxDecoration(
                  // Summit gets gold header, others get teal
                  color: _activeWaypoint?['id'] == 4
                      ? const Color(0xFF6D4C41)
                      : _primary,
                  borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(24)),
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
                                ? 'Stop ${_activeWaypoint!['id']} of ${waypoints.length}'
                                : '',
                            style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                letterSpacing: 0.8),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _activeWaypoint?['name'] ?? '',
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Row(children: [
                            const Icon(Icons.terrain,
                                color: Colors.white70, size: 13),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '${_activeWaypoint?['altitude'] ?? ''}  •  '
                                    '${_activeWaypoint?['story'] ?? ''}',
                                style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ]),
                          const SizedBox(height: 4),
                          Text(
                            'GPS: ${_currentAltitude.toStringAsFixed(0)} m  •  '
                                '${_distanceToNext >= 1000 ? "${(_distanceToNext / 1000).toStringAsFixed(2)} km away" : "${_distanceToNext.toStringAsFixed(0)} m away"}',
                            style: const TextStyle(
                                color: Colors.white54,
                                fontSize: 11,
                                fontStyle: FontStyle.italic),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: _closePanel,
                      child: Container(
                        width: 32, height: 32,
                        decoration: const BoxDecoration(
                            color: Colors.white24,
                            shape: BoxShape.circle),
                        child: const Icon(Icons.close,
                            color: Colors.white, size: 18),
                      ),
                    ),
                  ],
                ),
              ),

              // Panel body
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 390),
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
                            height: 1.75),
                      ),
                      const SizedBox(height: 14),
                      _card(
                        icon: Icons.eco,
                        iconColor: const Color(0xFF2E7D32),
                        bg: const Color(0xFFE8F5E9),
                        border: const Color(0xFF66BB6A),
                        title: '🌿  Plant to look for',
                        titleColor: const Color(0xFF2E7D32),
                        body: _activeWaypoint?['plant_hint'] ?? '',
                        bodyColor: const Color(0xFF1B5E20),
                      ),
                      const SizedBox(height: 10),
                      _card(
                        icon: Icons.pets,
                        iconColor: _primary,
                        bg: const Color(0xFFE0F7FA),
                        border: _accent,
                        title: '🦅  Wildlife & Birds',
                        titleColor: _primary,
                        body:
                        _activeWaypoint?['wildlife_alert'] ?? '',
                        bodyColor: const Color(0xFF006064),
                      ),
                      if ((_activeWaypoint?['altitude_warning'] ?? '')
                          .isNotEmpty) ...[
                        const SizedBox(height: 10),
                        _card(
                          icon: Icons.warning_amber_rounded,
                          iconColor: const Color(0xFFC62828),
                          bg: const Color(0xFFFFEBEE),
                          border: const Color(0xFFEF9A9A),
                          title: '⚠️  Altitude Warning',
                          titleColor: const Color(0xFFC62828),
                          body: _activeWaypoint?['altitude_warning'] ??
                              '',
                          bodyColor: const Color(0xFFB71C1C),
                        ),
                      ],
                      const SizedBox(height: 10),
                      _card(
                        icon: Icons.group,
                        iconColor: const Color(0xFF1565C0),
                        bg: const Color(0xFFE3F2FD),
                        border: const Color(0xFF42A5F5),
                        title: '👥  Group Activity',
                        titleColor: const Color(0xFF1565C0),
                        body: _activeWaypoint?['activity'] ?? '',
                        bodyColor: const Color(0xFF0D47A1),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2E7D32),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(12)),
                            elevation: 0,
                          ),
                          icon: const Icon(Icons.camera_alt),
                          label: const Text(
                            'Identify a Plant Here',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15),
                          ),
                          onPressed: () => _push(const PlantScreen()),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                  height:
                  MediaQuery.of(context).padding.bottom + 8),
            ]),
          ),
        ),
      ]),
    );
  }

  // ═══════════════════════════════════════
  // HELPER WIDGETS
  // ═══════════════════════════════════════
  void _push(Widget screen) =>
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => screen));

  Widget _pill({required Widget child, Color? color}) =>
      Container(
        padding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: color ?? _bg.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black38, blurRadius: 8)
          ],
        ),
        child: child,
      );

  Widget _fab(String tag, Color bg, IconData icon,
      VoidCallback onTap,
      {Color iconColor = Colors.white}) =>
      FloatingActionButton.small(
        heroTag: tag,
        backgroundColor: bg,
        elevation: 6,
        onPressed: onTap,
        child: Icon(icon, color: iconColor),
      );

  Widget _card({
    required IconData icon,
    required Color iconColor,
    required Color bg,
    required Color border,
    required String title,
    required Color titleColor,
    required String body,
    required Color bodyColor,
  }) =>
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: border.withValues(alpha: 0.45)),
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
                  Text(title,
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: titleColor,
                          fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(body,
                      style: TextStyle(
                          fontSize: 13,
                          color: bodyColor,
                          height: 1.55)),
                ],
              ),
            ),
          ],
        ),
      );
}