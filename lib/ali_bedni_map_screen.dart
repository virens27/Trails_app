import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'plant_screen.dart';
import 'animal_screen.dart';
import 'peak_finder_screen.dart';
import 'skywalk_screen.dart';

class AliBedniMapScreen extends StatefulWidget {
  const AliBedniMapScreen({super.key});

  @override
  State<AliBedniMapScreen> createState() => _AliBedniMapScreenState();
}

class _AliBedniMapScreenState extends State<AliBedniMapScreen> {
  LatLng? currentLatLng;
  final MapController _mapController = MapController();
  bool _following = true;
  final List<LatLng> _breadcrumb = [];

  // ══════════════════════════════════════════════
  // ALI BEDNI BUGYAL WAYPOINTS
  // ══════════════════════════════════════════════
  final List<Map<String, dynamic>> waypoints = [
    {
      'id': 1,
      'name': 'Lohajung — Base Camp',
      'latlng': LatLng(30.0583, 79.6472),
      'altitude': '2270m (7,448 ft)',
      'story': 'Gateway to Asia\'s Largest Meadow',
      'info':
      'Lohajung is the base camp for Ali Bedni Bugyal Trek at 2,270m '
          'in the Chamoli district. The name means "War with Loha" — '
          'locals believe Goddess Parvati defeated the demon Lohasur here. '
          'It is also the base for Roopkund Trek. Total trek: 31 km over '
          '4-5 days reaching 3,825m at Bedni Top. Last point with ATM, '
          'charging and mobile network — prepare everything here.',
      'activity':
      'GATHER GROUP: Full team briefing at Lohajung. '
          'Check all gear — rain jackets essential. '
          'Withdraw cash here — no ATM ahead. '
          'Charge all devices — no electricity on trail.',
      'plant_hint':
      'The forests immediately around Lohajung have tall Oak (Quercus '
          'leucotrichophora) and Rhododendron arboreum. '
          'In April-May the rhododendrons bloom spectacularly red — '
          'called "buransh" locally, the state flower of Uttarakhand.',
      'wildlife_alert':
      'BIRD ZONE: Lammergeier (Bearded Vulture) soars above the valley '
          'with a wingspan over 2.5m. Also listen for the Himalayan '
          'Whistling Thrush — deep melodious whistle from riverbanks.',
      'altitude_warning': '',
      'reached': false,
    },
    {
      'id': 2,
      'name': 'Neel Ganga Stream Crossing',
      'latlng': LatLng(30.0750, 79.6300),
      'altitude': '1950m (6,398 ft)',
      'story': 'The Blue River Crossing',
      'info':
      'The trail descends to cross the Neel Ganga — "Blue River" — '
          'via a small bridge. The water is crystal clear glacial melt. '
          'This is the lowest point of the entire trek — after this, '
          'every step is upward for the next two days. The forest here '
          'is dense oak and cypress, some trees centuries old.',
      'activity':
      'GATHER GROUP: Refill all water bottles at Neel Ganga — '
          'cleanest water source on the trek. '
          'Brief rest before the steep climb to Didna begins. '
          'Listen — you may hear waterfalls from inside the forest.',
      'plant_hint':
      'At this altitude and moisture level look for Cypress (Cupressus '
          'torulosa) — tall straight trees with red bark that feel like '
          '"a secret portal to a distant past" according to trekkers. '
          'Wild strawberries grow on the trail edges in summer.',
      'wildlife_alert':
      'RIVER ZONE: Spotted near Neel Ganga — Brown Dipper, a small '
          'bird that walks underwater on river beds hunting insects. '
          'Also watch for Himalayan Otter fishing in the shallows '
          'at dawn. Do not disturb — extremely rare.',
      'altitude_warning':
      '⚠️ DESCENT ZONE: 1,950m — the lowest point. '
          'The climb to Didna ahead gains 700m in short distance. '
          'Take it slow, stay hydrated, pace yourself.',
      'reached': false,
    },
    {
      'id': 3,
      'name': 'Didna Village Camp',
      'latlng': LatLng(30.1000, 79.6167),
      'altitude': '2650m (8,694 ft)',
      'story': 'The Hidden Village',
      'info':
      'Didna is one of the most isolated villages in Uttarakhand. '
          'A clear stream runs beside it and the valley views are '
          'spectacular — Lohajung, Kulling and Wan can all be seen '
          'across the valley in a single sweep. The village grows '
          'potatoes, wheat and rajma in step-terraced fields. '
          'Homestays available here for the first night.',
      'activity':
      'GATHER GROUP: Evening walk through Didna village. '
          'Interact with locals — they rarely see trekkers. '
          'Look across the valley to identify Lohajung where '
          'you started. Tomorrow is the steepest day — sleep early.',
      'plant_hint':
      'Didna is famous for wild Himalayan Strawberries (Fragaria '
          'nubicola) — tiny but intensely flavored. '
          'Also find Brahmi (Bacopa monnieri) growing near water — '
          'used in Ayurveda for memory and brain function for 3,000 years.',
      'wildlife_alert':
      'FOREST EDGE: Barking Deer are active at dusk near the village '
          'edge. Himalayan Black Bear territory begins here — '
          'keep food packed and sealed. Do not trek solo at dawn.',
      'altitude_warning':
      '⚠️ AMS NOTICE: You are at 2,650m. '
          'Gained 700m today — some people feel mild headache. '
          'Drink 3-4 liters of water tonight. '
          'Tell your trek leader if you feel nauseous.',
      'reached': false,
    },
    {
      'id': 4,
      'name': 'Tolapani — Steep Climb',
      'latlng': LatLng(30.1333, 79.6000),
      'altitude': '3050m (10,007 ft)',
      'story': 'The Gate Above the Treeline',
      'info':
      'Tolapani is a critical waypoint on the steep climb from '
          'Didna to Ali Bugyal. The word means "cold water" — '
          'a spring here is the last reliable water source before '
          'the meadows. Above Tolapani the forest thins and '
          'the first glimpses of the vast Ali Bugyal meadow '
          'appear on the horizon, filling trekkers with anticipation.',
      'activity':
      'GATHER GROUP: Mandatory rest and water fill at Tolapani spring. '
          'This is the hardest section of the entire trek — '
          'steady pace, short steps. '
          'First person to spot the meadow wins bragging rights!',
      'plant_hint':
      'Above 3,000m the forest gives way to dwarf Rhododendron '
          'campanulatum — low-growing, with large white-pink flowers. '
          'Also look for Potentilla (cinquefoil) — five-petalled yellow '
          'flowers that carpet the ground near the treeline.',
      'wildlife_alert':
      'MUSK DEER ZONE: The steep forested slopes between Didna and '
          'Tolapani are prime Musk Deer habitat. Walk quietly — '
          'you may see one grazing. Musk Deer have small tusks '
          'and no antlers. Critically endangered — never approach.',
      'altitude_warning':
      '🔴 AMS RISK: 3,050m (10,000 ft). '
          'You have crossed the 3,000m threshold. '
          'AMS can affect anyone — fit or unfit. '
          'No rushing. Stop if you feel dizzy.',
      'reached': false,
    },
    {
      'id': 5,
      'name': 'Ali Bugyal — Entry',
      'latlng': LatLng(30.1583, 79.5833),
      'altitude': '3350m (10,991 ft)',
      'story': 'Asia\'s Largest Alpine Meadow',
      'info':
      'WELCOME TO ALI BUGYAL! You are now standing on one of Asia\'s '
          'largest high-altitude alpine meadows at 3,350m. '
          'The vista is overwhelming — endless rolling green grassland '
          'meeting the sky, with Mt. Trishul (7,120m) and Nanda Ghunti '
          '(6,309m) rising directly from the meadow edge. '
          'Bill Aitken, the travel writer, compared Bedni Bugyal to '
          'the Elysian Fields of Greek mythology.',
      'activity':
      'GATHER GROUP: Stop, be silent, take it in. '
          'Many trekkers cry here — it\'s normal. '
          'Walk barefoot on the soft bugyal grass — '
          'it\'s so fine it feels like carpet. '
          'Identify all visible peaks: Trishul, Nanda Ghunti, '
          'Chaukhamba, Neelkanth.',
      'plant_hint':
      'The meadow grass is Festuca — soft fine-bladed alpine grass. '
          'In summer wildflowers carpet every inch: '
          'Primula (blue), Anemone (white), Bistorta (pink spikes). '
          'Look for Brahmakamal (Saussurea obvallata) — '
          'holiest flower of Uttarakhand, blooms July-September.',
      'wildlife_alert':
      'RAPTOR PARADISE: Golden Eagle, Himalayan Griffon Vulture and '
          'Lammergeier all hunt over the meadow. '
          'Look up constantly — wing spans up to 3m! '
          'Musk Deer, Blue Sheep (Bharal) and rarely Snow Leopard '
          'are seen at meadow edges at dawn.',
      'altitude_warning':
      '🔴 SERIOUS AMS RISK: 3,350m (11,000 ft). '
          'Do not overexert yourself in excitement at the meadow. '
          'Rest fully at camp tonight — tomorrow climbs to 3,800m. '
          'Hydrate aggressively — minimum 4 liters today.',
      'reached': false,
    },
    {
      'id': 6,
      'name': 'Bedni Bugyal & Bedni Kund',
      'latlng': LatLng(30.1833, 79.5667),
      'altitude': '3540m (11,614 ft)',
      'story': 'The Sacred Lake of the Himalayas',
      'info':
      'Bedni Bugyal at 3,540m is equally vast and more sacred than '
          'Ali Bugyal. At its heart is Bedni Kund — a pristine glacial '
          'lake that perfectly mirrors Mt. Trishul on still mornings. '
          'A small Nanda Devi temple sits at the lake edge, '
          'visited during the Nanda Devi Raj Jat Yatra every 12 years — '
          'called the Himalayan Kumbh Mela.',
      'activity':
      'GATHER GROUP: Sunrise at Bedni Kund for Trishul reflection '
          'in the water — one of the most photographed moments in '
          'Uttarakhand trekking. '
          'Visit the Nanda Devi temple. '
          'Walk the full meadow perimeter — takes 45 minutes.',
      'plant_hint':
      'Bedni Bugyal in June-July is carpeted with wildflowers — '
          'Geranium wallichianum (blue-purple), Ligularia (yellow), '
          'and Polygonum (pink). '
          'The Nanda Devi temple is surrounded by sacred Deodar Cedar '
          'trees — some believed to be 500+ years old.',
      'wildlife_alert':
      'BLUE SHEEP ZONE: Large herds of Bharal (Blue Sheep) graze '
          'on Bedni Bugyal. They are the primary prey of Snow Leopard. '
          'Where Bharal are visible, Snow Leopard may be watching. '
          'Scan rocky outcrops above the meadow with binoculars.',
      'altitude_warning':
      '🔴 HIGH ALTITUDE: 3,540m (11,614 ft). '
          'Overnight camping at this altitude requires slow movement. '
          'Temperature drops to 0°C at night — all warm layers on. '
          'Diamox recommended if you have any headache.',
      'reached': false,
    },
    {
      'id': 7,
      'name': 'Bedni Top — Summit',
      'latlng': LatLng(30.2000, 79.5500),
      'altitude': '3800m (12,467 ft)',
      'story': 'The Highest Point',
      'info':
      'SUMMIT! Bedni Top at 3,800m is the highest point of the trek. '
          'The panorama here is the finest of the entire route — '
          'to the west: Chaukhamba (7,138m), Neelkanth (6,596m), '
          'Kedarnath peak; to the north: Trishul\'s full face rising '
          '7,000 feet directly from the meadow below; '
          'to the east: Nanda Devi group and Panchachuli range.',
      'activity':
      'GATHER GROUP: Celebration and summit photo! '
          'Use PeakFinder now — maximum peaks visible from this point. '
          'You should see 15-20 peaks clearly on a good day. '
          'Spend 30 minutes maximum — weather changes fast at this altitude. '
          'Begin descent to Gairoli Patal before noon.',
      'plant_hint':
      'At 3,800m only cushion plants, high-altitude sedges and '
          'Saussurea survive. Look for Edelweiss (Leontopodium) — '
          'the legendary Himalayan alpine flower, white and woolly, '
          'found only above 3,500m on rocky slopes.',
      'wildlife_alert':
      'SUMMIT ZONE: Snow Pigeon flocks circle the summit ridge. '
          'Alpine Chough (yellow-billed black crow) will approach '
          'very close looking for food — do not feed them. '
          'This is prime Snow Leopard territory — scan all rocky '
          'slopes carefully with binoculars.',
      'altitude_warning':
      '🔴 EXTREME: 3,800m (12,467 ft). '
          'Maximum altitude of trek. '
          'Hypoxia affects everyone at this height. '
          'Move slowly, breathe deeply. '
          'Turn back immediately if severe headache or vomiting occurs.',
      'reached': false,
    },
    {
      'id': 8,
      'name': 'Gairoli Patal — Descent Camp',
      'latlng': LatLng(30.1500, 79.5833),
      'altitude': '3200m (10,499 ft)',
      'story': 'Forest Return',
      'info':
      'Gairoli Patal at 3,200m is the descent campsite — '
          'a beautiful forest clearing after the descent from Bedni Top. '
          'From here the trail leads to Wan Village and eventually '
          'back to Lohajung. The forest surrounding Gairoli Patal '
          'is ancient oak and mixed conifer — the sounds of the '
          'meadow replaced by birdsong and flowing streams.',
      'activity':
      'GATHER GROUP: Hot meal and rest after the longest day. '
          'Share your summit moment — best photo contest! '
          'Tomorrow is the final descent to Wan Village (9 km). '
          'Clean and dry all gear — wet socks cause blisters on '
          'the long downhill tomorrow.',
      'plant_hint':
      'Back in the forest zone — look for medicinal plants: '
          'Atish (Aconitum heterophyllum) with purple helmet-shaped '
          'flowers — highly valuable Ayurvedic herb, now rare. '
          'Also Kutki (Picrorhiza kurroa) in damp spots — '
          'liver medicine used in Ayurveda for 2,000 years.',
      'wildlife_alert':
      'FOREST RETURN: Himalayan Black Bear most active at forest '
          'campsites at dusk and dawn. Store all food in sealed bags '
          'away from tents. Make noise when moving at night. '
          'Himalayan Monal — Uttarakhand\'s state bird — '
          'feeds in forest clearings here at sunrise.',
      'altitude_warning':
      '✅ DESCENDING: 3,200m — AMS risk reducing significantly. '
          'Watch footing on steep descent tomorrow to Wan. '
          'Knee strain is common — trekking poles essential. '
          'Final day is mostly downhill on loose trail.',
      'reached': false,
    },
  ];

  // ══════════════════════════════════════════════
  // STATE
  // ══════════════════════════════════════════════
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
      if (meters < 150) {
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
    Future.delayed(const Duration(seconds: 8), () {
      if (mounted) setState(() => _showGroupAlert = false);
    });
  }

  void _closePanel() => setState(() => _activeWaypoint = null);

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    final panelOpen = _activeWaypoint != null;

    return Scaffold(
      backgroundColor: const Color(0xFF0d1f10),
      body: Stack(
        children: [

          // ── MAP ─────────────────────────────────
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: LatLng(30.0583, 79.6472),
              initialZoom: 12,
              minZoom: 11,
              maxZoom: 17,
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

          // ── TOP STATUS BAR ───────────────────────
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
                            width: 8, height: 8,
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
                        '$_reachedCount / ${waypoints.length} camps',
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

          // ── GROUP ALERT ──────────────────────────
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
                    width: 40, height: 40,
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

          // ── FAB BUTTONS ──────────────────────────
          Positioned(
            bottom: panelOpen ? 400 : 100,
            right: 16,
            child: Column(
              children: [
                FloatingActionButton.small(
                  heroTag: 'ab_plant',
                  backgroundColor: const Color(0xFF2E7D32),
                  elevation: 6,
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(
                          builder: (_) => const PlantScreen())),
                  child: const Icon(Icons.eco, color: Colors.white),
                ),
                const SizedBox(height: 10),
                FloatingActionButton.small(
                  heroTag: 'ab_animal',
                  backgroundColor: const Color(0xFF1565C0),
                  elevation: 6,
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(
                          builder: (_) => const AnimalScreen())),
                  child: const Icon(Icons.pets, color: Colors.white),
                ),
                const SizedBox(height: 10),
                FloatingActionButton.small(
                  heroTag: 'ab_peak',
                  backgroundColor: const Color(0xFF795548),
                  elevation: 6,
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(
                          builder: (_) => const PeakFinderScreen())),
                  child: const Icon(Icons.terrain,
                      color: Colors.white),
                ),
                const SizedBox(height: 10),
                FloatingActionButton.small(
                  heroTag: 'ab_skywalk',
                  backgroundColor: const Color(0xFF283593),
                  elevation: 6,
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(
                          builder: (_) => const SkyWalkScreen())),
                  child: const Icon(Icons.stars, color: Colors.white),
                ),
                const SizedBox(height: 10),
                FloatingActionButton.small(
                  heroTag: 'ab_recenter',
                  backgroundColor: const Color(0xFF0d1f10),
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

          // ── BOTTOM PANEL ─────────────────────────
          AnimatedPositioned(
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            bottom: panelOpen ? 0 : -800,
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
                  // Orange header
                  Container(
                    width: double.infinity,
                    padding:
                    const EdgeInsets.fromLTRB(20, 20, 12, 16),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF6B35),
                      borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(
                                _activeWaypoint != null
                                    ? 'Camp ${_activeWaypoint!['id']} of ${waypoints.length}'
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
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  const Icon(Icons.terrain,
                                      color: Colors.white70,
                                      size: 13),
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
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(Icons.my_location,
                                      color: Colors.white54,
                                      size: 12),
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
                            width: 32, height: 32,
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
                    const BoxConstraints(maxHeight: 360),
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
                            icon: Icons.pets,
                            iconColor: const Color(0xFF6D4C41),
                            bgColor: const Color(0xFFFFF3E0),
                            borderColor: const Color(0xFF795548),
                            title: 'Wildlife alert',
                            titleColor: const Color(0xFF4E342E),
                            body: _activeWaypoint?['wildlife_alert'] ?? '',
                            bodyColor: const Color(0xFF3E2723),
                          ),
                          if ((_activeWaypoint?['altitude_warning'] ?? '')
                              .isNotEmpty) ...[
                            const SizedBox(height: 10),
                            _infoCard(
                              icon: Icons.warning_amber,
                              iconColor: const Color(0xFFC62828),
                              bgColor: const Color(0xFFFFEBEE),
                              borderColor: const Color(0xFFEF9A9A),
                              title: 'Altitude warning',
                              titleColor: const Color(0xFFC62828),
                              body: _activeWaypoint?['altitude_warning'] ?? '',
                              bodyColor: const Color(0xFFB71C1C),
                            ),
                          ],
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
      padding:
      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color ??
            const Color(0xFF0d1f10).withValues(alpha: 0.92),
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
        border:
        Border.all(color: borderColor.withValues(alpha: 0.4)),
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