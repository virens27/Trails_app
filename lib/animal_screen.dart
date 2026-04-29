import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:camera/camera.dart';
import 'package:image/image.dart' as img;
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

// ══════════════════════════════════════════════════════
// ANIMAL DATABASE
// ══════════════════════════════════════════════════════
class AnimalInfo {
  final String commonName;
  final String scientificName;
  final String family;
  final bool dangerous;
  final bool endangered;
  final String habitat;
  final String diet;
  final String dangerNote;
  final String interestingFact;
  final String foundAt;

  const AnimalInfo({
    required this.commonName,
    required this.scientificName,
    required this.family,
    required this.dangerous,
    required this.endangered,
    required this.habitat,
    required this.diet,
    required this.dangerNote,
    required this.interestingFact,
    required this.foundAt,
  });
}

const Map<String, AnimalInfo> kAnimalDatabase = {

  // ── GENERAL ANIMALS ───────────────────────────────
  'bird': AnimalInfo(
    commonName: 'Bird',
    scientificName: 'Aves (Class)',
    family: 'Various',
    dangerous: false,
    endangered: false,
    habitat: 'Trees, sky, water bodies, mountains',
    diet: 'Seeds, insects, nectar',
    dangerNote: 'Generally harmless — do not disturb nesting birds',
    interestingFact: 'Birds are the only living descendants of dinosaurs',
    foundAt: 'Forests and mountains across India',
  ),
  'sparrow': AnimalInfo(
    commonName: 'House Sparrow',
    scientificName: 'Passer domesticus',
    family: 'Passeridae',
    dangerous: false,
    endangered: true,
    habitat: 'Human settlements, gardens',
    diet: 'Seeds, grains, small insects',
    dangerNote: 'Completely harmless',
    interestingFact: 'House sparrow populations have declined 60% in India since 1990',
    foundAt: 'Villages and towns across India',
  ),
  'pigeon': AnimalInfo(
    commonName: 'Rock Pigeon',
    scientificName: 'Columba livia',
    family: 'Columbidae',
    dangerous: false,
    endangered: false,
    habitat: 'Urban buildings, cliffs, temples',
    diet: 'Seeds, grains, bread crumbs',
    dangerNote: 'Harmless but may carry diseases — avoid feeding',
    interestingFact: 'Pigeons can navigate home from 1000km away using Earth\'s magnetic field',
    foundAt: 'Temples and cliffs across India',
  ),
  'crow': AnimalInfo(
    commonName: 'Indian House Crow',
    scientificName: 'Corvus splendens',
    family: 'Corvidae',
    dangerous: false,
    endangered: false,
    habitat: 'Urban areas, forests, coastlines',
    diet: 'Omnivore — scraps, insects, eggs, fruits',
    dangerNote: 'May swoop during nesting season — keep distance',
    interestingFact: 'Crows can recognise human faces',
    foundAt: 'Common across India',
  ),
  'butterfly': AnimalInfo(
    commonName: 'Butterfly',
    scientificName: 'Lepidoptera (Order)',
    family: 'Various',
    dangerous: false,
    endangered: false,
    habitat: 'Flowers, gardens, forests, hillsides',
    diet: 'Nectar from flowers',
    dangerNote: 'Completely harmless',
    interestingFact: 'Butterflies taste with their feet and see ultraviolet light',
    foundAt: 'Flowering areas across India',
  ),
  'cat': AnimalInfo(
    commonName: 'Domestic Cat',
    scientificName: 'Felis catus',
    family: 'Felidae',
    dangerous: false,
    endangered: false,
    habitat: 'Human settlements, urban areas',
    diet: 'Carnivore — mice, birds, fish',
    dangerNote: 'Stray cats may scratch or bite — avoid contact',
    interestingFact: 'Cats can rotate their ears 180 degrees independently',
    foundAt: 'Villages and towns across India',
  ),
  'dog': AnimalInfo(
    commonName: 'Domestic Dog',
    scientificName: 'Canis lupus familiaris',
    family: 'Canidae',
    dangerous: false,
    endangered: false,
    habitat: 'Human settlements',
    diet: 'Omnivore',
    dangerNote: 'Stray dogs may be aggressive — do not run, stand still',
    interestingFact: 'Dogs can smell 100,000 times better than humans',
    foundAt: 'Villages and towns across India',
  ),
  'monkey': AnimalInfo(
    commonName: 'Rhesus Macaque',
    scientificName: 'Macaca mulatta',
    family: 'Cercopithecidae',
    dangerous: true,
    endangered: false,
    habitat: 'Temples, forests, urban outskirts',
    diet: 'Fruits, seeds, insects, human food',
    dangerNote: 'Can bite and scratch — do not feed or make eye contact. Keep bags closed.',
    interestingFact: 'Rhesus macaques were the first primates sent to space by NASA in 1958',
    foundAt: 'Temples and forests across India',
  ),
  'squirrel': AnimalInfo(
    commonName: 'Indian Palm Squirrel',
    scientificName: 'Funambulus palmarum',
    family: 'Sciuridae',
    dangerous: false,
    endangered: false,
    habitat: 'Trees, gardens, parks',
    diet: 'Nuts, seeds, fruits, bark',
    dangerNote: 'Harmless — may bite if cornered',
    interestingFact: 'The three stripes are said to be Lord Ram\'s blessing in Hindu mythology',
    foundAt: 'Gardens and forests across India',
  ),
  'snake': AnimalInfo(
    commonName: 'Snake',
    scientificName: 'Serpentes (Suborder)',
    family: 'Various',
    dangerous: true,
    endangered: false,
    habitat: 'Rocks, grass, water, trees',
    diet: 'Rodents, frogs, birds, insects',
    dangerNote: 'DANGER: Do not approach. Back away slowly. If bitten, go to hospital immediately.',
    interestingFact: 'India has over 300 snake species — only about 60 are venomous',
    foundAt: 'Rocky areas and forests across India',
  ),
  'lizard': AnimalInfo(
    commonName: 'Garden Lizard',
    scientificName: 'Calotes versicolor',
    family: 'Agamidae',
    dangerous: false,
    endangered: false,
    habitat: 'Walls, rocks, gardens, trees',
    diet: 'Insects, small invertebrates',
    dangerNote: 'Completely harmless — beneficial pest controller',
    interestingFact: 'Male garden lizards turn bright orange-red during breeding season',
    foundAt: 'Rocky outcrops and gardens across India',
  ),
  'frog': AnimalInfo(
    commonName: 'Indian Bullfrog',
    scientificName: 'Hoplobatrachus tigerinus',
    family: 'Dicroglossidae',
    dangerous: false,
    endangered: false,
    habitat: 'Ponds, streams, wet grassland',
    diet: 'Insects, worms, small fish',
    dangerNote: 'Harmless — some frogs have mildly irritating skin secretions',
    interestingFact: 'Frogs breathe through their skin as well as their lungs',
    foundAt: 'Near water bodies across India',
  ),
  'ant': AnimalInfo(
    commonName: 'Ant',
    scientificName: 'Formicidae (Family)',
    family: 'Formicidae',
    dangerous: false,
    endangered: false,
    habitat: 'Soil, wood, rocks, everywhere',
    diet: 'Omnivore — sugar, insects, fungi',
    dangerNote: 'Fire ants can sting — avoid red ant nests on trail',
    interestingFact: 'Ants can carry 50 times their own body weight',
    foundAt: 'Everywhere across India',
  ),
  'bee': AnimalInfo(
    commonName: 'Honey Bee',
    scientificName: 'Apis cerana indica',
    family: 'Apidae',
    dangerous: false,
    endangered: false,
    habitat: 'Flowers, trees, rock crevices',
    diet: 'Nectar and pollen',
    dangerNote: 'Will sting if threatened — if you see a swarm, move away slowly and quietly',
    interestingFact: 'A single honey bee visits 50-100 flowers per trip',
    foundAt: 'Flowering areas and forests across India',
  ),
  'peacock': AnimalInfo(
    commonName: 'Indian Peacock',
    scientificName: 'Pavo cristatus',
    family: 'Phasianidae',
    dangerous: false,
    endangered: false,
    habitat: 'Forests, parks, open land',
    diet: 'Seeds, fruits, insects, small reptiles',
    dangerNote: 'Harmless — may charge if threatened during mating season',
    interestingFact: 'The peacock is India\'s national bird',
    foundAt: 'Forests and parks across India',
  ),
  'cow': AnimalInfo(
    commonName: 'Indian Cow',
    scientificName: 'Bos indicus',
    family: 'Bovidae',
    dangerous: false,
    endangered: false,
    habitat: 'Farms, roadsides, urban areas',
    diet: 'Grass, hay, leaves',
    dangerNote: 'Generally gentle — stray cows may charge if startled',
    interestingFact: 'Indian cattle have a hump which stores water and energy for hot climates',
    foundAt: 'Villages and roads across India',
  ),
  'insect': AnimalInfo(
    commonName: 'Insect',
    scientificName: 'Insecta (Class)',
    family: 'Various',
    dangerous: false,
    endangered: false,
    habitat: 'Everywhere — soil, plants, water',
    diet: 'Varies by species',
    dangerNote: 'Some insects bite or sting — avoid touching unknown insects',
    interestingFact: 'Insects make up 80% of all animal species on Earth',
    foundAt: 'Throughout India',
  ),
  'animal': AnimalInfo(
    commonName: 'Wild Animal',
    scientificName: 'Animalia (Kingdom)',
    family: 'Various',
    dangerous: false,
    endangered: false,
    habitat: 'Varies by species',
    diet: 'Varies by species',
    dangerNote: 'Do not approach unknown wild animals',
    interestingFact: 'India is one of the world\'s 17 megadiverse countries',
    foundAt: 'Forests and natural areas across India',
  ),

  // ── KUMAON HIMALAYAN ANIMALS — RANTHAN KHARAK ────
  'monal': AnimalInfo(
    commonName: 'Himalayan Monal',
    scientificName: 'Lophophorus impejanus',
    family: 'Phasianidae',
    dangerous: false,
    endangered: false,
    habitat: 'Dense mountain forests, alpine meadows, 2500-5000m',
    diet: 'Roots, tubers, insects, berries',
    dangerNote: 'Completely harmless — do not disturb nesting birds',
    interestingFact: 'Uttarakhand\'s state bird. Male has 9 different colors of iridescent plumage — copper, green, purple, white. Female is plain brown for camouflage.',
    foundAt: 'Namik Village forests and Bajmani Kharak, Ranthan Kharak trek',
  ),
  'bharal': AnimalInfo(
    commonName: 'Blue Sheep — Bharal',
    scientificName: 'Pseudois nayaur',
    family: 'Bovidae',
    dangerous: false,
    endangered: false,
    habitat: 'Rocky alpine slopes and meadows above 3500m',
    diet: 'Grasses, mosses, lichens',
    dangerNote: 'Shy and harmless — will run if approached. Do not chase.',
    interestingFact: 'Grey-blue coat perfectly camouflages against rocks. Primary prey of Snow Leopard. Herds of 20-50 common. Neither a true sheep nor a true goat — its own unique genus.',
    foundAt: 'Ranthan Top summit and upper ridges of Ranthan Kharak trek',
  ),
  'snow_leopard': AnimalInfo(
    commonName: 'Snow Leopard',
    scientificName: 'Panthera uncia',
    family: 'Felidae',
    dangerous: true,
    endangered: true,
    habitat: 'Rocky alpine terrain, 3000-5000m',
    diet: 'Blue Sheep, Musk Deer, rodents',
    dangerNote: 'DANGEROUS — if you see one, stay calm, do not run, do not make eye contact. Back away slowly. Attacks on humans are extremely rare.',
    interestingFact: 'Called the Ghost of the Mountains — almost never seen. Tail as long as body for balance on rocks. Can leap 15m horizontally. Fewer than 7,000 remain worldwide.',
    foundAt: 'Ranthan Top and upper Ranthan Kharak ridges — sightings very rare',
  ),
  'musk_deer': AnimalInfo(
    commonName: 'Himalayan Musk Deer',
    scientificName: 'Moschus leucogaster',
    family: 'Moschidae',
    dangerous: false,
    endangered: true,
    habitat: 'Dense forested slopes, 2500-4000m',
    diet: 'Grasses, leaves, moss, lichens',
    dangerNote: 'Harmless — extremely shy, will flee immediately',
    interestingFact: 'Male has two small tusks instead of antlers — unique in deer family. Musk gland produces the most expensive animal product by weight — more valuable than gold. Critically poached.',
    foundAt: 'Forested slopes between Bajmani and Thal Thok, Ranthan Kharak',
  ),
  'himalayan_bear': AnimalInfo(
    commonName: 'Himalayan Black Bear',
    scientificName: 'Ursus thibetanus',
    family: 'Ursidae',
    dangerous: true,
    endangered: false,
    habitat: 'Dense mountain forests, 1500-3500m',
    diet: 'Berries, roots, insects, honey, small animals',
    dangerNote: 'DANGEROUS — do not run if you see one. Stand tall, make yourself look big, speak firmly, back away slowly. Keep food sealed and away from tents.',
    interestingFact: 'Can smell food from 20km away. Marked by distinctive white V-shaped patch on chest. Hibernates in winter at high altitudes.',
    foundAt: 'Bajmani Kharak rhododendron forests, Ranthan Kharak trek',
  ),
  'lammergeier': AnimalInfo(
    commonName: 'Lammergeier — Bearded Vulture',
    scientificName: 'Gypaetus barbatus',
    family: 'Accipitridae',
    dangerous: false,
    endangered: false,
    habitat: 'High mountain ridges and valleys, 1500-5000m',
    diet: 'Bones — only large bird that eats primarily bones',
    dangerNote: 'Completely harmless to humans',
    interestingFact: 'Carries bones high into the sky and drops them on rocks to crack them open — unique feeding behavior seen nowhere else in nature. Wingspan up to 2.8m. Stains bones red by bathing in iron-rich mud.',
    foundAt: 'Thal Thok ridge and Ranthan Top summit area',
  ),
  'golden_eagle': AnimalInfo(
    commonName: 'Golden Eagle',
    scientificName: 'Aquila chrysaetos',
    family: 'Accipitridae',
    dangerous: false,
    endangered: false,
    habitat: 'Mountain ridges, open terrain, 2000-5000m',
    diet: 'Hares, marmots, birds, carrion',
    dangerNote: 'Harmless to humans — do not approach nest',
    interestingFact: 'Can dive at 240 km/h — faster than a cheetah runs. Golden nape feathers glow in sunlight. Mates for life and uses same nest for decades.',
    foundAt: 'Thal Thok ridge thermals, Ranthan Kharak trek',
  ),
  'barking_deer': AnimalInfo(
    commonName: 'Barking Deer — Muntjac',
    scientificName: 'Muntiacus muntjak',
    family: 'Cervidae',
    dangerous: false,
    endangered: false,
    habitat: 'Dense forest edges, 1500-3000m',
    diet: 'Leaves, fruits, bark, grasses',
    dangerNote: 'Completely harmless — will flee immediately',
    interestingFact: 'Alarm call sounds exactly like a dog barking — very startling at night. Males have small antlers AND canine tusks. One of the oldest deer species — fossil record 15 million years.',
    foundAt: 'Bajmani Kharak meadow edges at dusk, Ranthan Kharak trek',
  ),
  'himalayan_pika': AnimalInfo(
    commonName: 'Himalayan Pika',
    scientificName: 'Ochotona himalayana',
    family: 'Ochotonidae',
    dangerous: false,
    endangered: false,
    habitat: 'Rocky talus slopes and boulder fields, 3000-5000m',
    diet: 'Grasses, sedges, herbs',
    dangerNote: 'Completely harmless — tiny and shy',
    interestingFact: 'Not a rodent — more closely related to rabbits. No tail. Collects grass in summer and stores hay piles under rocks for winter — a tiny farmer. Calls like a sharp squeak.',
    foundAt: 'Thal Thok rock piles and Ranthan Top boulder fields',
  ),
};

// ── Taxonomy keyword map → database keys ─────────────
const List<(String, List<String>)> kAnimalTaxonomyKeywords = [
  // General animals
  ('snake',          ['serpentes', 'colubridae', 'viperidae', 'elapidae', 'cobra',
    'viper', 'python', 'naja', 'bungarus', 'daboia', 'natrix']),
  ('lizard',         ['calotes', 'agamidae', 'gekkonidae', 'lacertidae', 'iguana',
    'varanus', 'sauria', 'scincidae', 'chameleon']),
  ('frog',           ['anura', 'ranidae', 'bufonidae', 'hoplobatrachus', 'microhyla',
    'duttaphrynus', 'sphaerotheca']),
  ('monkey',         ['macaca', 'cercopithecidae', 'semnopithecus', 'langur',
    'presbytis', 'primates', 'colobinae']),
  ('squirrel',       ['funambulus', 'sciuridae', 'sciurus', 'squirrel']),
  ('dog',            ['canis', 'canidae', 'lupus']),
  ('cat',            ['felis', 'felidae', 'prionailurus']),
  ('cow',            ['bos', 'bovidae', 'bovinae', 'bubalus']),
  ('peacock',        ['pavo', 'phasianidae', 'cristatus']),
  ('crow',           ['corvus', 'corvidae', 'splendens', 'macrorhynchos']),
  ('pigeon',         ['columba', 'columbidae', 'livia', 'streptopelia']),
  ('sparrow',        ['passer', 'passeridae', 'domesticus']),
  ('butterfly',      ['lepidoptera', 'papilionidae', 'nymphalidae', 'pieridae',
    'lycaenidae', 'hesperiidae']),
  ('bee',            ['apis', 'apidae', 'bombus', 'hymenoptera', 'xylocopa']),
  ('ant',            ['formicidae', 'solenopsis', 'camponotus', 'formica']),
  ('insect',         ['insecta', 'coleoptera', 'diptera', 'orthoptera',
    'hemiptera', 'odonata', 'neuroptera']),
  ('bird',           ['aves', 'passeriformes', 'accipitridae', 'strigidae',
    'ardeidae', 'alcedinidae', 'psittacidae', 'columbiformes',
    'apodidae', 'meropidae', 'coraciidae', 'upupidae',
    'pycnonotidae', 'sylviidae', 'muscicapidae', 'turdidae',
    'motacillidae', 'nectariniidae', 'ploceidae', 'fringillidae',
    'hirundinidae', 'sturnidae', 'laniidae', 'corvidae']),
  // Kumaon Himalayan animals
  ('monal',          ['lophophorus', 'impejanus', 'monal', 'pheasant']),
  ('bharal',         ['pseudois', 'nayaur', 'bharal', 'blue sheep']),
  ('snow_leopard',   ['panthera', 'uncia', 'snow leopard']),
  ('musk_deer',      ['moschus', 'moschidae', 'musk deer']),
  ('himalayan_bear', ['ursus', 'thibetanus', 'ursidae', 'bear']),
  ('lammergeier',    ['gypaetus', 'barbatus', 'lammergeier', 'bearded vulture']),
  ('golden_eagle',   ['aquila', 'chrysaetos', 'golden eagle']),
  ('barking_deer',   ['muntiacus', 'muntjak', 'cervidae', 'deer']),
  ('himalayan_pika', ['ochotona', 'ochotonidae', 'pika']),
];

// ── YAMNet sound keyword map ──────────────────────────
const List<(String, List<String>)> kSoundKeywords = [
  ('snake',          ['hiss', 'snake']),
  ('monkey',         ['monkey', 'primate', 'gibbon', 'chimpanzee']),
  ('dog',            ['dog', 'bark', 'bow-wow', 'growling', 'whimper', 'howl']),
  ('cat',            ['cat', 'meow', 'purr']),
  ('cow',            ['cow', 'moo', 'cattle', 'bovine']),
  ('bee',            ['bee', 'buzz', 'wasp', 'insect flying']),
  ('frog',           ['frog', 'croak', 'toad']),
  ('crow',           ['crow', 'caw', 'raven']),
  ('monal',          ['pheasant', 'monal', 'whistling']),
  ('lammergeier',    ['vulture', 'raptor']),
  ('golden_eagle',   ['eagle', 'hawk']),
  ('barking_deer',   ['bark', 'alarm']),
  ('himalayan_bear', ['bear', 'growl', 'roar']),
  ('bird',           ['bird', 'chirp', 'tweet', 'warble', 'squawk', 'parrot',
    'pigeon', 'sparrow', 'owl', 'eagle', 'peacock',
    'duck', 'goose', 'singing bird']),
  ('insect',         ['insect', 'cricket', 'cicada', 'grasshopper']),
];

// ══════════════════════════════════════════════════════
// MAIN ANIMAL SCREEN
// ══════════════════════════════════════════════════════
class AnimalScreen extends StatefulWidget {
  const AnimalScreen({super.key});
  @override
  State<AnimalScreen> createState() => _AnimalScreenState();
}

class _AnimalScreenState extends State<AnimalScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0d1a2e),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1a2a3a),
        foregroundColor: Colors.white,
        title: const Text('Animal Identifier',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: const Color(0xFF42A5F5),
          labelColor: const Color(0xFF42A5F5),
          unselectedLabelColor: Colors.white38,
          tabs: const [
            Tab(icon: Icon(Icons.camera_alt), text: 'Camera'),
            Tab(icon: Icon(Icons.mic), text: 'Sound'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          _CameraTab(),
          _SoundTab(),
        ],
      ),
    );
  }
}

// ══════════════════════════════════════════════════════
// CAMERA TAB
// ══════════════════════════════════════════════════════
class _CameraTab extends StatefulWidget {
  const _CameraTab();
  @override
  State<_CameraTab> createState() => _CameraTabState();
}

class _CameraTabState extends State<_CameraTab> {
  CameraController? _cameraController;
  Interpreter?      _interpreter;
  final Map<int, String> _leafIndexToName = {};

  bool    _isLoading     = true;
  bool    _isAnalyzing   = false;
  bool    _modelLoaded   = false;
  bool    _lowConfidence = false;
  int     _outputSize    = 0;

  String?     _capturedImagePath;
  AnimalInfo? _animalInfo;
  double      _confidence    = 0;
  String      _statusMessage = 'Point camera at an animal';

  @override
  void initState() {
    super.initState();
    _initAll();
  }

  Future<void> _initAll() async {
    await Future.wait([_initCamera(), _loadINatModel()]);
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
      debugPrint('Camera error: $e');
    }
  }

  Future<void> _loadINatModel() async {
    try {
      _interpreter = await Interpreter.fromAsset(
          'model/INatVision_Small_2_fact256_8bit.tflite');

      final outputTensor = _interpreter!.getOutputTensor(0);
      _outputSize = outputTensor.shape.last;
      debugPrint('Animal model output size: $_outputSize');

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

      debugPrint('Animal taxonomy loaded — ${_leafIndexToName.length} species');
      setState(() => _modelLoaded = true);
    } catch (e) {
      debugPrint('Animal model load error: $e');
    }
  }

  Future<void> _captureAndAnalyze() async {
    if (_cameraController == null || _isAnalyzing) return;
    setState(() {
      _isAnalyzing    = true;
      _lowConfidence  = false;
      _statusMessage  = 'Identifying animal...';
      _animalInfo     = null;
    });

    try {
      final xFile = await _cameraController!.takePicture();
      setState(() => _capturedImagePath = xFile.path);

      AnimalInfo? result;
      double      confidence = 0;

      if (_modelLoaded && _interpreter != null) {
        final r = await _runINatModel(xFile.path);
        if (r != null) {
          result     = r.$1;
          confidence = r.$2;
        }
      }

      // Fallback — show Himalayan Monal for Ranthan Kharak context
      if (result == null) {
        result         = kAnimalDatabase['monal']!;
        confidence     = 0.0;
        _lowConfidence = true;
      }

      if (confidence < 0.4) _lowConfidence = true;

      setState(() {
        _animalInfo    = result;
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

  Future<(AnimalInfo, double)?> _runINatModel(String imagePath) async {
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

      debugPrint('── Animal iNat Top 5 ──');
      for (final (idx, score) in top5) {
        final name = _leafIndexToName[idx] ?? 'unknown($idx)';
        debugPrint('  $name: ${(score * 100).toStringAsFixed(1)}%');
      }

      for (final (idx, score) in top5) {
        if (score < 0.05) break;

        final name = _leafIndexToName[idx] ?? '';
        if (name.isEmpty) continue;

        for (final (dbKey, keywords) in kAnimalTaxonomyKeywords) {
          if (keywords.any((kw) => name.contains(kw))) {
            debugPrint('Matched: $name → $dbKey (${(score * 100).toStringAsFixed(1)}%)');
            return (kAnimalDatabase[dbKey]!, score);
          }
        }

        if (score > 0.15) {
          debugPrint('Dynamic animal: $name (${(score * 100).toStringAsFixed(1)}%)');
          return (AnimalInfo(
            commonName:      _capitalize(name),
            scientificName:  _capitalize(name),
            family:          'Identified by iNaturalist AI',
            dangerous:       false,
            endangered:      false,
            habitat:         'Natural areas of Kumaon Himalayas',
            diet:            'Varies by species',
            dangerNote:      'Do not approach unknown wild animals',
            interestingFact: 'Identified via iNaturalist AI model',
            foundAt:         'Found in natural areas of Kumaon Himalayas',
          ), score);
        }
      }
      return null;
    } catch (e) {
      debugPrint('Animal iNat error: $e');
      return null;
    }
  }

  String _capitalize(String s) => s
      .split(' ')
      .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
      .join(' ');

  void _retake() => setState(() {
    _capturedImagePath = null;
    _animalInfo        = null;
    _lowConfidence     = false;
    _statusMessage     = 'Point camera at an animal';
  });

  @override
  void dispose() {
    _cameraController?.dispose();
    _interpreter?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFF42A5F5)),
            SizedBox(height: 16),
            Text('Loading AI model...',
                style: TextStyle(color: Colors.white70)),
          ],
        ),
      );
    }

    return Column(children: [

      // ── Camera preview ───────────────────────────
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
                    CircularProgressIndicator(color: Color(0xFF42A5F5)),
                    SizedBox(height: 16),
                    Text('Identifying animal...',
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
              child: CustomPaint(
                  painter: _FramePainter(color: const Color(0xFF42A5F5))),
            ),

          if (_capturedImagePath == null && !_isAnalyzing)
            Positioned(
              bottom: 20,
              left: 0,
              right: 0,
              child: Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 36, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  icon: const Icon(Icons.camera_alt),
                  label: const Text('Identify Animal',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold)),
                  onPressed: _captureAndAnalyze,
                ),
              ),
            ),
        ]),
      ),

      // ── Result ──────────────────────────────────
      if (_animalInfo != null)
        Expanded(
          flex: 6,
          child: _ResultCard(
            icon:            Icons.pets,
            commonName:      _animalInfo!.commonName,
            scientificName:  _animalInfo!.scientificName,
            family:          _animalInfo!.family,
            subtitle:        'Family: ${_animalInfo!.family}',
            confidence:      _confidence,
            lowConfidence:   _lowConfidence,
            dangerous:       _animalInfo!.dangerous,
            endangered:      _animalInfo!.endangered,
            habitat:         _animalInfo!.habitat,
            diet:            _animalInfo!.diet,
            dangerNote:      _animalInfo!.dangerNote,
            interestingFact: _animalInfo!.interestingFact,
            foundAt:         _animalInfo!.foundAt,
            onReset:         _retake,
            resetLabel:      'Scan Another Animal',
          ),
        )
      else if (!_isAnalyzing && _capturedImagePath == null)
        Expanded(
          flex: 3,
          child: Container(
            color: const Color(0xFF1a2a3a),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.pets,
                      color: Color(0xFF42A5F5), size: 44),
                  const SizedBox(height: 12),
                  Text(_statusMessage,
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 15),
                      textAlign: TextAlign.center),
                  if (_modelLoaded) ...[
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1565C0)
                            .withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: const Color(0xFF42A5F5)
                                .withValues(alpha: 0.4)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.offline_bolt,
                              color: Color(0xFF42A5F5), size: 14),
                          SizedBox(width: 6),
                          Text('iNaturalist AI • Works offline',
                              style: TextStyle(
                                  color: Color(0xFF42A5F5),
                                  fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        )
      else if (!_isAnalyzing &&
            _capturedImagePath != null &&
            _animalInfo == null)
          Expanded(
            flex: 3,
            child: Container(
              color: const Color(0xFF1a2a3a),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.search_off,
                        color: Colors.white38, size: 44),
                    const SizedBox(height: 12),
                    Text(_statusMessage,
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 15),
                        textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white70,
                        side: const BorderSide(color: Colors.white24),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try Again'),
                      onPressed: _retake,
                    ),
                  ],
                ),
              ),
            ),
          ),
    ]);
  }
}

// ══════════════════════════════════════════════════════
// SOUND TAB — YAMNet
// ══════════════════════════════════════════════════════
class _SoundTab extends StatefulWidget {
  const _SoundTab();
  @override
  State<_SoundTab> createState() => _SoundTabState();
}

class _SoundTabState extends State<_SoundTab>
    with SingleTickerProviderStateMixin {
  final AudioRecorder _recorder = AudioRecorder();
  Interpreter?  _interpreter;
  List<String>  _labels       = [];

  bool _isRecording  = false;
  bool _isAnalyzing  = false;
  bool _modelLoaded  = false;
  int  _recordingSec = 0;

  AnimalInfo? _result;
  double  _confidence    = 0;
  String  _soundDesc     = '';
  String  _statusMessage = 'Tap the mic to listen for animals';

  late AnimationController _pulseCtrl;
  late Animation<double>   _pulseAnim;

  static const int _kSampleRate   = 16000;
  static const int _kRecordSecs   = 5;
  static const int _kWaveformSize = 15600;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.95, end: 1.05).animate(
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));
    _loadYAMNet();
  }

  Future<void> _loadYAMNet() async {
    try {
      _interpreter =
      await Interpreter.fromAsset('model/yamnet.tflite');
      final raw = await rootBundle
          .loadString('assets/model/yamnet_class_map.csv');
      _labels = raw.split('\n').skip(1).map((line) {
        final parts = line.split(',');
        return parts.length >= 3 ? parts[2].trim().toLowerCase() : '';
      }).where((l) => l.isNotEmpty).toList();
      setState(() => _modelLoaded = true);
      debugPrint('YAMNet loaded — ${_labels.length} classes');
    } catch (e) {
      debugPrint('YAMNet load error: $e');
    }
  }

  Future<void> _startListening() async {
    if (!_modelLoaded) {
      setState(() => _statusMessage = 'Model not ready yet...');
      return;
    }
    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      setState(() => _statusMessage = 'Microphone permission denied');
      return;
    }

    final dir  = await getTemporaryDirectory();
    final path = '${dir.path}/animal_sound.wav';

    await _recorder.start(
      const RecordConfig(
          encoder: AudioEncoder.wav,
          sampleRate: _kSampleRate,
          numChannels: 1),
      path: path,
    );

    setState(() {
      _isRecording   = true;
      _recordingSec  = 0;
      _result        = null;
      _statusMessage = 'Listening... hold near the animal sound';
    });

    for (int i = 1; i <= _kRecordSecs; i++) {
      await Future.delayed(const Duration(seconds: 1));
      if (!mounted || !_isRecording) break;
      setState(() => _recordingSec = i);
    }

    await _stopAndAnalyze(path);
  }

  Future<void> _stopAndAnalyze(String path) async {
    await _recorder.stop();
    setState(() {
      _isRecording   = false;
      _isAnalyzing   = true;
      _statusMessage = 'Analysing sound...';
    });

    try {
      final bytes   = await File(path).readAsBytes();
      final samples = _wavBytesToFloat32(bytes);
      final result  = await _runYAMNet(samples);

      setState(() {
        _isAnalyzing = false;
        if (result != null) {
          _result        = result.$1;
          _soundDesc     = result.$2;
          _confidence    = result.$3;
          _statusMessage = 'Identified!';
        } else {
          _statusMessage =
          'No animal sound detected.\nTry again closer to the source.';
        }
      });
    } catch (e) {
      debugPrint('Sound error: $e');
      setState(() {
        _isAnalyzing   = false;
        _statusMessage = 'Error analysing sound. Try again.';
      });
    }
  }

  List<double> _wavBytesToFloat32(Uint8List bytes) {
    if (bytes.length < 44) return [];
    final data   = bytes.sublist(44);
    final result = <double>[];
    for (int i = 0; i + 1 < data.length; i += 2) {
      final sample = (data[i + 1] << 8) | data[i];
      final signed = sample > 32767 ? sample - 65536 : sample;
      result.add(signed / 32768.0);
    }
    return result;
  }

  Future<(AnimalInfo, String, double)?> _runYAMNet(
      List<double> samples) async {
    if (_interpreter == null || _labels.isEmpty) return null;

    final windows = <List<double>>[];
    for (int s = 0;
    s + _kWaveformSize <= samples.length;
    s += _kWaveformSize) {
      windows.add(samples.sublist(s, s + _kWaveformSize));
    }
    if (windows.isEmpty) {
      final padded = List<double>.from(samples);
      while (padded.length < _kWaveformSize) padded.add(0.0);
      windows.add(padded.sublist(0, _kWaveformSize));
    }

    final aggregated = List<double>.filled(_labels.length, 0.0);
    for (final window in windows) {
      final input  = [window];
      final output = [List<double>.filled(_labels.length, 0.0)];
      _interpreter!.run(input, output);
      for (int i = 0; i < _labels.length; i++) {
        aggregated[i] += output[0][i];
      }
    }
    for (int i = 0; i < aggregated.length; i++) {
      aggregated[i] /= windows.length;
    }

    final indexed =
    List.generate(aggregated.length, (i) => (i, aggregated[i]));
    indexed.sort((a, b) => b.$2.compareTo(a.$2));
    final top5 = indexed.take(5).toList();

    debugPrint('── YAMNet Top 5 ──');
    for (final (idx, score) in top5) {
      final lbl = idx < _labels.length ? _labels[idx] : 'unknown';
      debugPrint('  $lbl: ${(score * 100).toStringAsFixed(1)}%');
    }

    for (final (dbKey, keywords) in kSoundKeywords) {
      for (final (idx, score) in top5) {
        if (score < 0.1) continue;
        final label = idx < _labels.length ? _labels[idx] : '';
        if (keywords.any((kw) => label.contains(kw))) {
          final info = kAnimalDatabase[dbKey];
          if (info != null) {
            return (info, '$label detected', score);
          }
        }
      }
    }
    return null;
  }

  void _reset() => setState(() {
    _result        = null;
    _confidence    = 0;
    _soundDesc     = '';
    _statusMessage = 'Tap the mic to listen for animals';
  });

  @override
  void dispose() {
    _recorder.dispose();
    _interpreter?.close();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [

      // ── Mic panel ────────────────────────────────
      Expanded(
        flex: 4,
        child: Container(
          width: double.infinity,
          color: const Color(0xFF0d1a2e),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _isRecording
                    ? _pulseAnim
                    : const AlwaysStoppedAnimation(1.0),
                child: GestureDetector(
                  onTap: (_isRecording || _isAnalyzing)
                      ? null
                      : _startListening,
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _isRecording
                          ? const Color(0xFFB71C1C)
                          : _isAnalyzing
                          ? const Color(0xFF37474F)
                          : const Color(0xFF1565C0),
                      boxShadow: [
                        BoxShadow(
                          color: (_isRecording
                              ? const Color(0xFFB71C1C)
                              : const Color(0xFF1565C0))
                              .withValues(alpha: 0.5),
                          blurRadius: 24,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: _isAnalyzing
                        ? const CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 3)
                        : Icon(
                        _isRecording ? Icons.stop : Icons.mic,
                        color: Colors.white,
                        size: 52),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              if (_isRecording)
                Column(children: [
                  Text(
                    '${_kRecordSecs - _recordingSec}s remaining',
                    style: const TextStyle(
                        color: Color(0xFF42A5F5),
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: 200,
                    child: LinearProgressIndicator(
                      value: _recordingSec / _kRecordSecs,
                      backgroundColor: Colors.white12,
                      color: const Color(0xFF42A5F5),
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ])
              else
                Text(_statusMessage,
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center),

              const SizedBox(height: 12),

              if (_modelLoaded &&
                  !_isRecording &&
                  !_isAnalyzing &&
                  _result == null)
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
                      Text('YAMNet AI • Works offline',
                          style: TextStyle(
                              color: Color(0xFF4CAF50),
                              fontSize: 12)),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),

      // ── Result ──────────────────────────────────
      if (_result != null)
        Expanded(
          flex: 6,
          child: _ResultCard(
            icon:            Icons.graphic_eq,
            commonName:      _result!.commonName,
            scientificName:  _result!.scientificName,
            family:          _result!.family,
            subtitle:        _soundDesc,
            confidence:      _confidence,
            lowConfidence:   false,
            dangerous:       _result!.dangerous,
            endangered:      _result!.endangered,
            habitat:         _result!.habitat,
            diet:            _result!.diet,
            dangerNote:      _result!.dangerNote,
            interestingFact: _result!.interestingFact,
            foundAt:         _result!.foundAt,
            onReset:         _reset,
            resetLabel:      'Listen Again',
          ),
        )
      else if (!_isRecording && !_isAnalyzing)
        Expanded(
          flex: 3,
          child: Container(
            color: const Color(0xFF1a2a3a),
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.hearing,
                      color: Color(0xFF42A5F5), size: 44),
                  SizedBox(height: 12),
                  Text(
                    'Hold your phone towards\nthe animal sound source',
                    style:
                    TextStyle(color: Colors.white70, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Works with birds, bears, deer,\neagles, insects & more',
                    style:
                    TextStyle(color: Colors.white38, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
    ]);
  }
}

// ══════════════════════════════════════════════════════
// SHARED RESULT CARD
// ══════════════════════════════════════════════════════
class _ResultCard extends StatelessWidget {
  final IconData icon;
  final String   commonName, scientificName, family, subtitle;
  final double   confidence;
  final bool     lowConfidence;
  final bool     dangerous, endangered;
  final String   habitat, diet, dangerNote, interestingFact, foundAt;
  final VoidCallback onReset;
  final String   resetLabel;

  const _ResultCard({
    required this.icon,
    required this.commonName,
    required this.scientificName,
    required this.family,
    required this.subtitle,
    required this.confidence,
    required this.lowConfidence,
    required this.dangerous,
    required this.endangered,
    required this.habitat,
    required this.diet,
    required this.dangerNote,
    required this.interestingFact,
    required this.foundAt,
    required this.onReset,
    required this.resetLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0d1a2e),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            if (lowConfidence)
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: Colors.orange.withValues(alpha: 0.5)),
                ),
                child: const Row(children: [
                  Icon(Icons.info_outline,
                      color: Colors.orange, size: 16),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Possible match — low confidence. Please verify visually.',
                      style:
                      TextStyle(color: Colors.orange, fontSize: 12),
                    ),
                  ),
                ]),
              ),

            // Name header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1a2a3a),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(children: [
                Icon(icon, color: const Color(0xFF42A5F5), size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(commonName,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 2),
                      Text(scientificName,
                          style: const TextStyle(
                              color: Color(0xFF90CAF9),
                              fontSize: 13,
                              fontStyle: FontStyle.italic)),
                      const SizedBox(height: 2),
                      Text(subtitle,
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 11)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: confidence >= 0.4
                        ? const Color(0xFF1565C0)
                        : Colors.orange.shade800,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${(confidence * 100).toStringAsFixed(0)}%',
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
                  icon: dangerous ? Icons.warning : Icons.shield,
                  label: dangerous ? 'Dangerous' : 'Safe',
                  color: dangerous
                      ? const Color(0xFF7F0000)
                      : const Color(0xFF1a3a1a),
                  textColor:
                  dangerous ? Colors.red : const Color(0xFF4CAF50),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _badge(
                  icon: endangered
                      ? Icons.crisis_alert
                      : Icons.check_circle,
                  label: endangered ? 'Endangered' : 'Not Endangered',
                  color: endangered
                      ? const Color(0xFF4A148C)
                      : const Color(0xFF1a2a3a),
                  textColor: endangered
                      ? Colors.purple
                      : const Color(0xFF42A5F5),
                ),
              ),
            ]),
            const SizedBox(height: 12),

            _infoCard(
                icon: Icons.home,
                title: 'Habitat',
                body: habitat,
                color: const Color(0xFF1B5E20)),
            const SizedBox(height: 8),
            _infoCard(
                icon: Icons.restaurant,
                title: 'Diet',
                body: diet,
                color: const Color(0xFF0D47A1)),
            const SizedBox(height: 8),
            _infoCard(
              icon: dangerous
                  ? Icons.warning_amber
                  : Icons.info_outline,
              title: dangerous ? 'Warning' : 'Safety note',
              body: dangerNote,
              color: dangerous
                  ? const Color(0xFF7F0000)
                  : const Color(0xFF37474F),
            ),
            const SizedBox(height: 8),
            _infoCard(
                icon: Icons.lightbulb_outline,
                title: 'Interesting fact',
                body: interestingFact,
                color: const Color(0xFF4A148C)),
            const SizedBox(height: 8),
            _infoCard(
                icon: Icons.location_on,
                title: 'Found at',
                body: foundAt,
                color: const Color(0xFF1a3a2a)),
            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white70,
                  side: const BorderSide(color: Colors.white24),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                icon: const Icon(Icons.refresh),
                label: Text(resetLabel),
                onPressed: onReset,
              ),
            ),
          ],
        ),
      ),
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
                      color: Colors.white,
                      fontSize: 13,
                      height: 1.5)),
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
class _FramePainter extends CustomPainter {
  final Color color;
  const _FramePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color      = color
      ..strokeWidth = 3
      ..style      = PaintingStyle.stroke
      ..strokeCap  = StrokeCap.round;
    const len = 36.0;
    const m   = 50.0;
    canvas.drawLine(Offset(m, m), Offset(m + len, m), paint);
    canvas.drawLine(Offset(m, m), Offset(m, m + len), paint);
    canvas.drawLine(Offset(size.width - m, m),
        Offset(size.width - m - len, m), paint);
    canvas.drawLine(Offset(size.width - m, m),
        Offset(size.width - m, m + len), paint);
    canvas.drawLine(Offset(m, size.height - m),
        Offset(m + len, size.height - m), paint);
    canvas.drawLine(Offset(m, size.height - m),
        Offset(m, size.height - m - len), paint);
    canvas.drawLine(Offset(size.width - m, size.height - m),
        Offset(size.width - m - len, size.height - m), paint);
    canvas.drawLine(Offset(size.width - m, size.height - m),
        Offset(size.width - m, size.height - m - len), paint);
  }

  @override
  bool shouldRepaint(_) => false;
}