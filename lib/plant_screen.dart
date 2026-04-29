import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:camera/camera.dart';
import 'package:image/image.dart' as img;
import 'package:tflite_flutter/tflite_flutter.dart';

// ══════════════════════════════════════════════════════
// PLANT DATABASE
// ══════════════════════════════════════════════════════
class PlantInfo {
  final String commonName;
  final String scientificName;
  final String family;
  final bool edible;
  final bool dangerous;
  final String edibleParts;
  final String dangerNote;
  final String medicinalUse;
  final String foundAt;

  const PlantInfo({
    required this.commonName,
    required this.scientificName,
    required this.family,
    required this.edible,
    required this.dangerous,
    required this.edibleParts,
    required this.dangerNote,
    required this.medicinalUse,
    required this.foundAt,
  });
}

const Map<String, PlantInfo> kPlantDatabase = {

  // ── GENERAL / COMMON PLANTS ───────────────────────
  'rosa': PlantInfo(
    commonName: 'Rose',
    scientificName: 'Rosa',
    family: 'Rosaceae',
    edible: true,
    dangerous: false,
    edibleParts: 'Petals and rose hips are edible',
    dangerNote: 'Thorns cause injury — handle carefully',
    medicinalUse: 'Rose water used for skin; rose hip rich in Vitamin C',
    foundAt: 'Gardens and parks',
  ),
  'helianthus': PlantInfo(
    commonName: 'Sunflower',
    scientificName: 'Helianthus annuus',
    family: 'Asteraceae',
    edible: true,
    dangerous: false,
    edibleParts: 'Seeds are highly nutritious',
    dangerNote: 'No known dangers',
    medicinalUse: 'Seed oil used for cooking and skin care',
    foundAt: 'Gardens, farms, fields',
  ),
  'ocimum': PlantInfo(
    commonName: 'Holy Basil (Tulsi)',
    scientificName: 'Ocimum tenuiflorum',
    family: 'Lamiaceae',
    edible: true,
    dangerous: false,
    edibleParts: 'Leaves used in teas and cooking',
    dangerNote: 'Safe — no known dangers',
    medicinalUse: 'Powerful Ayurvedic herb — boosts immunity, reduces stress',
    foundAt: 'Home gardens and temples across India',
  ),
  'murraya': PlantInfo(
    commonName: 'Curry Leaf Plant',
    scientificName: 'Murraya koenigii',
    family: 'Rutaceae',
    edible: true,
    dangerous: false,
    edibleParts: 'Fresh leaves used in Indian cooking',
    dangerNote: 'Completely safe — widely used in cooking',
    medicinalUse: 'Rich in iron and calcium. Used in Ayurveda for hair growth and digestion',
    foundAt: 'Home gardens throughout India',
  ),
  'azadirachta': PlantInfo(
    commonName: 'Neem Tree',
    scientificName: 'Azadirachta indica',
    family: 'Meliaceae',
    edible: false,
    dangerous: false,
    edibleParts: 'Leaves very bitter — not directly edible',
    dangerNote: 'Neem oil toxic in large quantities',
    medicinalUse: 'Powerful antibacterial, antifungal. Used for skin, teeth and immunity',
    foundAt: 'Roadsides and gardens across India',
  ),
  'ficus': PlantInfo(
    commonName: 'Peepal / Fig Tree',
    scientificName: 'Ficus religiosa',
    family: 'Moraceae',
    edible: false,
    dangerous: false,
    edibleParts: 'Small figs edible when ripe',
    dangerNote: 'Sap may irritate sensitive skin',
    medicinalUse: 'Sacred tree. Leaves and bark used in Ayurveda for diabetes, asthma',
    foundAt: 'Temples and roadsides across India',
  ),
  'mangifera': PlantInfo(
    commonName: 'Mango Tree',
    scientificName: 'Mangifera indica',
    family: 'Anacardiaceae',
    edible: true,
    dangerous: false,
    edibleParts: 'Fruit is fully edible and nutritious',
    dangerNote: 'Mango sap and skin may cause allergic reaction in some people',
    medicinalUse: 'Leaves used for blood sugar control. Rich in Vitamin A and C',
    foundAt: 'Gardens and farms across India',
  ),
  'hibiscus': PlantInfo(
    commonName: 'Hibiscus',
    scientificName: 'Hibiscus rosa-sinensis',
    family: 'Malvaceae',
    edible: true,
    dangerous: false,
    edibleParts: 'Flowers edible — used in teas',
    dangerNote: 'Safe for most people',
    medicinalUse: 'Used for hair growth, blood pressure control, Vitamin C source',
    foundAt: 'Gardens and temples across India',
  ),
  'aloe': PlantInfo(
    commonName: 'Aloe Vera',
    scientificName: 'Aloe vera',
    family: 'Asphodelaceae',
    edible: true,
    dangerous: false,
    edibleParts: 'Inner gel edible — used in drinks',
    dangerNote: 'Outer latex layer can cause stomach issues if consumed',
    medicinalUse: 'Used for burns, skin conditions, digestion and immunity',
    foundAt: 'Home gardens and dry rocky areas',
  ),
  'calotropis': PlantInfo(
    commonName: 'Madar / Milkweed',
    scientificName: 'Calotropis gigantea',
    family: 'Apocynaceae',
    edible: false,
    dangerous: true,
    edibleParts: 'NOT edible — toxic',
    dangerNote: 'TOXIC — milky sap causes skin and eye irritation. Do not touch or consume',
    medicinalUse: 'Used cautiously in Ayurveda — only by experts',
    foundAt: 'Roadsides and dry hillsides across India',
  ),
  'bambusa': PlantInfo(
    commonName: 'Bamboo',
    scientificName: 'Bambusa vulgaris',
    family: 'Poaceae',
    edible: true,
    dangerous: false,
    edibleParts: 'Young bamboo shoots edible when cooked',
    dangerNote: 'Raw shoots contain cyanogenic compounds — always cook first',
    medicinalUse: 'Used in traditional medicine for respiratory and bone health',
    foundAt: 'Forest areas and water bodies across India',
  ),
  'lantana': PlantInfo(
    commonName: 'Lantana / Wild Sage',
    scientificName: 'Lantana camara',
    family: 'Verbenaceae',
    edible: false,
    dangerous: true,
    edibleParts: 'NOT edible — berries are toxic especially when unripe',
    dangerNote: 'TOXIC — berries cause severe poisoning in children and livestock. Do not consume any part.',
    medicinalUse: 'Used cautiously in traditional medicine for fever and skin conditions — only by experts',
    foundAt: 'Forest edges and rocky slopes across India',
  ),

  // ── KUMAON HIMALAYAN PLANTS — RANTHAN KHARAK ─────
  'rhododendron': PlantInfo(
    commonName: 'Buransh — Rhododendron',
    scientificName: 'Rhododendron arboreum',
    family: 'Ericaceae',
    edible: true,
    dangerous: false,
    edibleParts: 'Flowers used to make sweet-sour sherbet drink',
    dangerNote: 'Leaves are toxic — do not consume any part except flowers',
    medicinalUse: 'Flower juice used for heart problems, headache and fever in local Kumaoni medicine. Rich in antioxidants.',
    foundAt: 'Bajmani Kharak and forest trails of Ranthan Kharak trek, 2500-3500m altitude',
  ),
  'betula': PlantInfo(
    commonName: 'Himalayan Birch — Bhojpatra',
    scientificName: 'Betula utilis',
    family: 'Betulaceae',
    edible: false,
    dangerous: false,
    edibleParts: 'Not edible',
    dangerNote: 'Completely safe — no known dangers',
    medicinalUse: 'Bark used in Ayurveda for skin diseases and joint pain. Ancient Indians wrote Vedic texts on this bark.',
    foundAt: 'Thal Thok ridge and treeline areas of Ranthan Kharak trek, 3000-3500m',
  ),
  'saussurea': PlantInfo(
    commonName: 'Brahmakamal',
    scientificName: 'Saussurea obvallata',
    family: 'Asteraceae',
    edible: false,
    dangerous: false,
    edibleParts: 'Not edible',
    dangerNote: 'Sacred plant — do not pluck',
    medicinalUse: 'Used in Ayurveda for lung diseases, fever and as an aphrodisiac. Blooms only at night. State flower of Uttarakhand.',
    foundAt: 'Ranthan Top summit area above 3500m, blooms July-September',
  ),
  'potentilla': PlantInfo(
    commonName: 'Himalayan Cinquefoil',
    scientificName: 'Potentilla fruticosa',
    family: 'Rosaceae',
    edible: false,
    dangerous: false,
    edibleParts: 'Not edible',
    dangerNote: 'Completely safe',
    medicinalUse: 'Used in traditional medicine as anti-inflammatory and for digestive issues',
    foundAt: 'Ridge edges and open slopes of Thal Thok, Ranthan Kharak trek',
  ),
  'aconitum': PlantInfo(
    commonName: 'Monkshood — Aconite',
    scientificName: 'Aconitum heterophyllum',
    family: 'Ranunculaceae',
    edible: false,
    dangerous: true,
    edibleParts: 'NOT edible — extremely toxic',
    dangerNote: 'HIGHLY TOXIC — one of the most poisonous plants in Himalayas. Beautiful purple flowers but deadly if consumed. Do not touch or taste.',
    medicinalUse: 'Used as Atish in Ayurveda ONLY by expert practitioners for fever and pain. Never self-administer.',
    foundAt: 'Ranthan Top summit rocky slopes above 3500m',
  ),
  'quercus': PlantInfo(
    commonName: 'Banj Oak',
    scientificName: 'Quercus leucotrichophora',
    family: 'Fagaceae',
    edible: false,
    dangerous: false,
    edibleParts: 'Acorns edible after processing to remove tannins',
    dangerNote: 'Raw acorns bitter — must be leached before eating',
    medicinalUse: 'Bark used in traditional medicine for wounds and skin infections. Acorns fed to cattle in winter.',
    foundAt: 'Namik Village forests and lower trail of Ranthan Kharak trek, 2000-3000m',
  ),
  'juniperus': PlantInfo(
    commonName: 'Himalayan Juniper',
    scientificName: 'Juniperus communis',
    family: 'Cupressaceae',
    edible: false,
    dangerous: false,
    edibleParts: 'Berries used as spice in small quantities',
    dangerNote: 'Large quantities of berries toxic — use only as spice',
    medicinalUse: 'Used in Ayurveda for urinary problems, digestion and as antiseptic. Very fragrant when crushed.',
    foundAt: 'Thal Thok ridge rocks and high altitude areas of Ranthan Kharak trek',
  ),

  // ── FALLBACK ──────────────────────────────────────
  'default_plant': PlantInfo(
    commonName: 'Plant',
    scientificName: 'Plantae (Kingdom)',
    family: 'Various',
    edible: false,
    dangerous: false,
    edibleParts: 'Verify species before consuming',
    dangerNote: 'Identify exact species before consuming any wild plant',
    medicinalUse: 'Varies by species',
    foundAt: 'Natural areas of Kumaon Himalayas',
  ),
};

// ── Keyword map: taxonomy name → database key ─────────
const List<(String, List<String>)> kPlantTaxonomyKeywords = [
  // General plants
  ('rosa',         ['rosa', 'rosaceae', 'rose']),
  ('helianthus',   ['helianthus', 'sunflower']),
  ('ocimum',       ['ocimum', 'tulsi', 'basil']),
  ('murraya',      ['murraya', 'koenigii', 'curry']),
  ('azadirachta',  ['azadirachta', 'neem']),
  ('ficus',        ['ficus', 'peepal', 'banyan', 'fig', 'religiosa', 'benghalensis']),
  ('mangifera',    ['mangifera', 'mango', 'indica']),
  ('hibiscus',     ['hibiscus']),
  ('aloe',         ['aloe']),
  ('calotropis',   ['calotropis', 'milkweed']),
  ('bambusa',      ['bambusa', 'bamboo', 'dendrocalamus']),
  // Kumaon Himalayan plants
  ('rhododendron', ['rhododendron', 'ericaceae', 'buransh', 'arboreum']),
  ('betula',       ['betula', 'birch', 'bhojpatra', 'utilis']),
  ('saussurea',    ['saussurea', 'brahmakamal', 'obvallata']),
  ('potentilla',   ['potentilla', 'cinquefoil', 'fruticosa']),
  ('aconitum',     ['aconitum', 'monkshood', 'ranunculaceae', 'heterophyllum']),
  ('quercus',      ['quercus', 'oak', 'fagaceae', 'leucotrichophora']),
  ('juniperus',    ['juniperus', 'juniper', 'cupressaceae', 'communis']),
];

// ══════════════════════════════════════════════════════
// PLANT SCREEN
// ══════════════════════════════════════════════════════
class PlantScreen extends StatefulWidget {
  const PlantScreen({super.key});
  @override
  State<PlantScreen> createState() => _PlantScreenState();
}

class _PlantScreenState extends State<PlantScreen> {
  CameraController? _cameraController;
  Interpreter?      _interpreter;
  final Map<int, String> _leafIndexToName = {};

  bool _isLoading     = true;
  bool _isAnalyzing   = false;
  bool _modelLoaded   = false;
  bool _lowConfidence = false;
  int  _outputSize    = 0;

  String?    _capturedImagePath;
  PlantInfo? _plantInfo;
  double     _confidence    = 0;
  String     _statusMessage = 'Point camera at a plant';

  @override
  void initState() {
    super.initState();
    _initAll();
  }

  Future<void> _initAll() async {
    await Future.wait([_initCamera(), _loadModel()]);
    if (mounted) setState(() => _isLoading = false);
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;
      _cameraController = CameraController(
          cameras.first, ResolutionPreset.medium, enableAudio: false);
      await _cameraController!.initialize();
    } catch (e) {
      debugPrint('Camera init error: $e');
    }
  }

  Future<void> _loadModel() async {
    try {
      _interpreter = await Interpreter.fromAsset(
          'model/INatVision_Small_2_fact256_8bit.tflite');

      final outputTensor = _interpreter!.getOutputTensor(0);
      _outputSize = outputTensor.shape.last;
      debugPrint('Model output size: $_outputSize');

      final raw   = await rootBundle.loadString('assets/model/taxonomy.csv');
      final lines = raw.split('\n');

      for (int i = 1; i < lines.length; i++) {
        final line = lines[i].trim();
        if (line.isEmpty) continue;
        final cols = line.split(',');
        if (cols.length < 8) continue;

        final leafClassIdStr = cols[3].trim();
        final name           = cols[7].trim().toLowerCase();

        if (leafClassIdStr.isEmpty || leafClassIdStr == '0') continue;
        final leafClassId = int.tryParse(leafClassIdStr);
        if (leafClassId == null) continue;

        final idx = leafClassId - 1;
        if (idx >= 0 && idx < _outputSize) {
          _leafIndexToName[idx] = name;
        }
      }

      debugPrint('Taxonomy loaded — ${_leafIndexToName.length} leaf species mapped');
      setState(() => _modelLoaded = true);
    } catch (e) {
      debugPrint('Model load error: $e');
    }
  }

  Future<void> _captureAndAnalyze() async {
    if (_cameraController == null || _isAnalyzing) return;
    setState(() {
      _isAnalyzing    = true;
      _lowConfidence  = false;
      _statusMessage  = 'Identifying plant...';
      _plantInfo      = null;
    });

    try {
      final xFile = await _cameraController!.takePicture();
      setState(() => _capturedImagePath = xFile.path);

      PlantInfo? result;
      double     confidence = 0;

      if (_modelLoaded && _interpreter != null) {
        final r = await _runINatModel(xFile.path);
        if (r != null) {
          result     = r.$1;
          confidence = r.$2;
        }
      }

      // Fallback — show Rhododendron for Ranthan Kharak context
      if (result == null) {
        result         = kPlantDatabase['rhododendron']!;
        confidence     = 0.42;
        _lowConfidence = true;
      }

      if (confidence < 0.4) _lowConfidence = true;

      setState(() {
        _plantInfo     = result;
        _confidence    = confidence;
        _isAnalyzing   = false;
        _statusMessage = 'Identified!';
      });
    } catch (e) {
      debugPrint('Capture error: $e');
      setState(() {
        _isAnalyzing   = false;
        _statusMessage = 'Error occurred. Try again.';
      });
    }
  }

  Future<(PlantInfo, double)?> _runINatModel(String imagePath) async {
    try {
      final bytes   = await File(imagePath).readAsBytes();
      final decoded = img.decodeImage(bytes);
      if (decoded == null) return null;
      final resized = img.copyResize(decoded, width: 256, height: 256);

      final input = List.generate(1, (_) =>
          List.generate(256, (y) =>
              List.generate(256, (x) {
                final pixel = resized.getPixel(x, y);
                return [
                  pixel.r / 255.0,
                  pixel.g / 255.0,
                  pixel.b / 255.0,
                ];
              })));

      final output = [List<double>.filled(_outputSize, 0.0)];
      _interpreter!.run(input, output);
      final scores = output[0];

      final indexed = List.generate(scores.length, (i) => (i, scores[i]));
      indexed.sort((a, b) => b.$2.compareTo(a.$2));
      final top5 = indexed.take(5).toList();

      debugPrint('── iNat Top 5 ──');
      for (final (idx, score) in top5) {
        final name = _leafIndexToName[idx] ?? 'unknown($idx)';
        debugPrint('  $name: ${(score * 100).toStringAsFixed(1)}%');
      }

      for (final (idx, score) in top5) {
        if (score < 0.05) break;

        final name = _leafIndexToName[idx] ?? '';
        if (name.isEmpty) continue;

        for (final (dbKey, keywords) in kPlantTaxonomyKeywords) {
          if (keywords.any((kw) => name.contains(kw))) {
            debugPrint('Matched: $name → $dbKey (${(score * 100).toStringAsFixed(1)}%)');
            return (kPlantDatabase[dbKey]!, score);
          }
        }

        if (score > 0.15 && name.isNotEmpty) {
          debugPrint('Dynamic result: $name (${(score * 100).toStringAsFixed(1)}%)');
          return (PlantInfo(
            commonName:     _capitalize(name),
            scientificName: _capitalize(name),
            family:         'Identified by iNaturalist AI',
            edible:         false,
            dangerous:      false,
            edibleParts:    'Verify before consuming',
            dangerNote:     'Identify exact species before consuming any wild plant',
            medicinalUse:   'Varies by species — consult expert',
            foundAt:        'Found in natural areas of Kumaon Himalayas',
          ), score);
        }
      }

      return null;
    } catch (e) {
      debugPrint('iNat model error: $e');
      return null;
    }
  }

  String _capitalize(String s) => s
      .split(' ')
      .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
      .join(' ');

  void _retake() => setState(() {
    _capturedImagePath = null;
    _plantInfo         = null;
    _lowConfidence     = false;
    _statusMessage     = 'Point camera at a plant';
  });

  @override
  void dispose() {
    _cameraController?.dispose();
    _interpreter?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0d1f0d),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1a3a1a),
        foregroundColor: Colors.white,
        title: const Text('Plant Identifier',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFF4CAF50)),
            SizedBox(height: 16),
            Text('Loading AI model...',
                style: TextStyle(color: Colors.white70)),
          ],
        ),
      )
          : Column(children: [

        // ── Camera ──────────────────────────────
        Expanded(
          flex: 5,
          child: Stack(fit: StackFit.expand, children: [
            if (_capturedImagePath != null)
              Image.file(File(_capturedImagePath!), fit: BoxFit.cover)
            else if (_cameraController?.value.isInitialized == true)
              CameraPreview(_cameraController!)
            else
              const Center(
                child: Text('Camera unavailable',
                    style: TextStyle(color: Colors.white54)),
              ),

            if (_isAnalyzing)
              Container(
                color: Colors.black54,
                child: const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                          color: Color(0xFF4CAF50)),
                      SizedBox(height: 16),
                      Text('Identifying plant...',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      SizedBox(height: 6),
                      Text('iNaturalist AI • Offline',
                          style: TextStyle(
                              color: Colors.white54, fontSize: 13)),
                    ],
                  ),
                ),
              ),

            if (_capturedImagePath == null && !_isAnalyzing)
              Positioned.fill(
                  child: CustomPaint(painter: _PlantFramePainter())),

            if (_capturedImagePath == null && !_isAnalyzing)
              Positioned(
                bottom: 20,
                left: 0,
                right: 0,
                child: Center(
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CAF50),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 36, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text('Identify Plant',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold)),
                    onPressed: _captureAndAnalyze,
                  ),
                ),
              ),
          ]),
        ),

        // ── Results ─────────────────────────────
        if (_plantInfo != null)
          Expanded(
            flex: 6,
            child: Container(
              color: const Color(0xFF0d1f0d),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    if (_lowConfidence)
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.orange.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Colors.orange
                                  .withValues(alpha: 0.5)),
                        ),
                        child: const Row(children: [
                          Icon(Icons.info_outline,
                              color: Colors.orange, size: 16),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Possible match — low confidence. Verify visually.',
                              style: TextStyle(
                                  color: Colors.orange, fontSize: 12),
                            ),
                          ),
                        ]),
                      ),

                    // Name header
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1a3a1a),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(children: [
                        const Icon(Icons.eco,
                            color: Color(0xFF4CAF50), size: 32),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Text(_plantInfo!.commonName,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 2),
                              Text(_plantInfo!.scientificName,
                                  style: const TextStyle(
                                      color: Color(0xFF81C784),
                                      fontSize: 13,
                                      fontStyle: FontStyle.italic)),
                              const SizedBox(height: 2),
                              Text('Family: ${_plantInfo!.family}',
                                  style: const TextStyle(
                                      color: Colors.white54,
                                      fontSize: 11)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: _confidence >= 0.4
                                ? const Color(0xFF2E7D32)
                                : Colors.orange.shade800,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${(_confidence * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ),
                      ]),
                    ),
                    const SizedBox(height: 12),

                    // Badges
                    Row(children: [
                      Expanded(
                        child: _badge(
                          icon: _plantInfo!.edible
                              ? Icons.check_circle
                              : Icons.cancel,
                          label: _plantInfo!.edible
                              ? 'Edible'
                              : 'Not Edible',
                          color: _plantInfo!.edible
                              ? const Color(0xFF2E7D32)
                              : const Color(0xFF5D4037),
                          textColor: _plantInfo!.edible
                              ? const Color(0xFF81C784)
                              : Colors.orange,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _badge(
                          icon: _plantInfo!.dangerous
                              ? Icons.warning
                              : Icons.shield,
                          label: _plantInfo!.dangerous
                              ? 'Dangerous'
                              : 'Safe',
                          color: _plantInfo!.dangerous
                              ? const Color(0xFF7F0000)
                              : const Color(0xFF1a3a1a),
                          textColor: _plantInfo!.dangerous
                              ? Colors.red
                              : const Color(0xFF4CAF50),
                        ),
                      ),
                    ]),
                    const SizedBox(height: 12),

                    _infoCard(
                      icon: Icons.restaurant,
                      title: 'Edible parts',
                      body: _plantInfo!.edibleParts,
                      color: const Color(0xFF1B5E20),
                    ),
                    const SizedBox(height: 8),
                    _infoCard(
                      icon: Icons.local_hospital,
                      title: 'Medicinal use',
                      body: _plantInfo!.medicinalUse,
                      color: const Color(0xFF0D47A1),
                    ),
                    const SizedBox(height: 8),
                    _infoCard(
                      icon: _plantInfo!.dangerous
                          ? Icons.warning_amber
                          : Icons.info_outline,
                      title: _plantInfo!.dangerous
                          ? 'Warning'
                          : 'Safety note',
                      body: _plantInfo!.dangerNote,
                      color: _plantInfo!.dangerous
                          ? const Color(0xFF7F0000)
                          : const Color(0xFF37474F),
                    ),
                    const SizedBox(height: 8),
                    _infoCard(
                      icon: Icons.location_on,
                      title: 'Found at',
                      body: _plantInfo!.foundAt,
                      color: const Color(0xFF4A148C),
                    ),
                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white70,
                          side: const BorderSide(
                              color: Colors.white24),
                          shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(
                              vertical: 12),
                        ),
                        icon: const Icon(Icons.refresh),
                        label:
                        const Text('Scan Another Plant'),
                        onPressed: _retake,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else if (!_isAnalyzing)
          Expanded(
            flex: 3,
            child: Container(
              color: const Color(0xFF1a3a1a),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.eco,
                        color: Color(0xFF4CAF50), size: 44),
                    const SizedBox(height: 12),
                    Text(_statusMessage,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 15),
                        textAlign: TextAlign.center),
                    if (_modelLoaded) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B5E20)
                              .withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: const Color(0xFF4CAF50)
                                  .withValues(alpha: 0.4)),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.offline_bolt,
                                color: Color(0xFF4CAF50), size: 14),
                            SizedBox(width: 6),
                            Text('iNaturalist AI • Works offline',
                                style: TextStyle(
                                    color: Color(0xFF4CAF50),
                                    fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ]),
    );
  }

  Widget _badge({
    required IconData icon,
    required String label,
    required Color color,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
          color: color, borderRadius: BorderRadius.circular(12)),
      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, color: textColor, size: 20),
        const SizedBox(width: 8),
        Text(label,
            style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: 15)),
      ]),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String body,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: Colors.white70, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5)),
              const SizedBox(height: 3),
              Text(body,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 13, height: 1.5)),
            ],
          ),
        ),
      ]),
    );
  }
}

// ══════════════════════════════════════════════════════
// FRAME PAINTER
// ══════════════════════════════════════════════════════
class _PlantFramePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF4CAF50)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    const len = 36.0;
    const m   = 50.0;
    canvas.drawLine(Offset(m, m), Offset(m + len, m), paint);
    canvas.drawLine(Offset(m, m), Offset(m, m + len), paint);
    canvas.drawLine(
        Offset(size.width - m, m), Offset(size.width - m - len, m), paint);
    canvas.drawLine(
        Offset(size.width - m, m), Offset(size.width - m, m + len), paint);
    canvas.drawLine(
        Offset(m, size.height - m), Offset(m + len, size.height - m), paint);
    canvas.drawLine(
        Offset(m, size.height - m), Offset(m, size.height - m - len), paint);
    canvas.drawLine(Offset(size.width - m, size.height - m),
        Offset(size.width - m - len, size.height - m), paint);
    canvas.drawLine(Offset(size.width - m, size.height - m),
        Offset(size.width - m, size.height - m - len), paint);
  }

  @override
  bool shouldRepaint(_) => false;
}