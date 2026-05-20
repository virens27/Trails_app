# 🏔️ Five Elements — Offline Intelligent Trekking App

<p align="center">
  <img src="assets/logo.png" width="120"/>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android-green?style=for-the-badge&logo=android"/>
  <img src="https://img.shields.io/badge/Framework-Flutter-blue?style=for-the-badge&logo=flutter"/>
  <img src="https://img.shields.io/badge/AI-TFLite%20On--Device-orange?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Network-100%25%20Offline-red?style=for-the-badge"/>
</p>

<p align="center">
  <b>India's first fully offline intelligent trekking companion — GPS navigation,
  AI plant & animal identification, AR peak finder and star walking,
  all without internet, built for where India's nature actually lives.</b>
</p>

---

## 📖 About

India has 50 million trekkers but zero reliable offline navigation apps
built for Indian trails. Five Elements changes that.

It is a fully offline trekking companion that navigates you through real
Indian Himalayan trails, identifies plants and animals around you, tells
you the cultural and ecological story of every landmark you pass, shows
you the name of every peak on the horizon through your camera, and maps
the stars above your campsite — all without a single byte of internet.

> *Built for where India's nature actually lives — beyond the last cell tower.*

---

## 🗺️ Live Treks

| Trek | Location | Max Altitude | Distance | Waypoints |
|---|---|---|---|---|
| Ranthan Kharak | Bageshwar, Kumaon, Uttarakhand | 3,928m | ~35 km | 5 |
| Ali Bedni Bugyal | Chamoli, Uttarakhand | 3,800m | ~31 km | 8 |

---

## ✨ Features

### 📍 Offline GPS Navigation
- Offline OSM map tiles — works at zero network signal
- Real-time GPS blue dot with live altitude display
- Breadcrumb trail showing path walked
- Distance to next waypoint updated in real-time
- Progress bar across all waypoints
- Auto-follow GPS with manual map pan support

### 🗣️ Waypoint Storytelling
- Tap any waypoint → detailed panel slides up
- Each stop contains:
  - Cultural and ecological story
  - Plant to look for at that altitude
  - Wildlife and birds alert
  - Altitude / AMS warning
  - Group activity suggestion
- Auto-triggers group notification on reaching proximity (150m)

### 🌿 Plant Identification — AI Offline
- Point camera at any plant → tap identify
- On-device iNaturalist INatVision TFLite model
- No internet, no cloud, runs entirely on phone
- Shows: common name, scientific name, edible/dangerous badges
- Medicinal use, safety notes, where found
- 20+ plants including Himalayan species:
  - Buransh (Rhododendron), Brahmakamal, Himalayan Birch
  - Monkshood, Banj Oak, Cinquefoil, Himalayan Juniper

### 🐾 Animal Identification — AI Offline
**Camera:** Visual animal identification  
**Sound:** Record 5 seconds → AI classifies animal sound

- On-device Google YAMNet TFLite model for sound
- Shows: dangerous/endangered badges, habitat, diet, interesting fact
- 26 animals including Himalayan species:
  - Himalayan Monal, Snow Leopard, Blue Sheep (Bharal)
  - Himalayan Black Bear, Musk Deer, Lammergeier
  - Golden Eagle, Barking Deer, Himalayan Pika

### 🏔️ PeakFinder — AR Peak Identification
- Point camera toward mountains → peak names appear on screen
- Uses compass + accelerometer + GPS
- 80+ peaks database covering all of India:
  - Garhwal: Nanda Devi (7,816m), Trishul, Chaukhamba, Kamet
  - Kumaon: Nanda Kot, Panchachuli range
  - Kashmir / Ladakh: K2, Nun-Kun, Stok Kangri
  - Sikkim: Kangchenjunga
  - Nepal border: Everest, Makalu, Dhaulagiri
- Color coded by altitude:
  - 🔴 8000m+ | 🟠 7000m+ | 🟡 6000m+ | 🟢 5000m+ | 🔵 Below

### ⭐ SkyWalk — AR Star Identification
- Point phone at night sky → star names appear on camera
- Real astronomical calculations using Julian date + GPS
- Completely offline using bundled star catalog
- Shows star name, constellation, updates in real-time

---

## 🏗️ Project Architecture

```
five_elements/
├── lib/
│   ├── main.dart                  # App entry + Trek Selection Screen
│   ├── splash_screen.dart         # Launch screen
│   ├── ranthan_map_screen.dart    # Ranthan Kharak (5 waypoints)
│   ├── ali_bedni_map_screen.dart  # Ali Bedni Bugyal (8 waypoints)
│   ├── plant_screen.dart          # Plant AI identification
│   ├── animal_screen.dart         # Animal camera + sound AI
│   ├── peak_finder_screen.dart    # AR peak finder
│   └── skywalk_screen.dart        # AR star identification
│
├── assets/
│   ├── logo.png
│   ├── tiles/OSMPublicTransport/  # Offline map tiles (~4000+)
│   │   └── 12/ 13/ 14/ 15/ 16/
│   ├── model/
│   │   ├── INatVision_Small_2_fact256_8bit.tflite
│   │   ├── taxonomy.csv
│   │   ├── yamnet.tflite
│   │   └── yamnet_class_map.csv
│   └── data/
│       └── stars.json
│
├── android/
├── pubspec.yaml
└── download_tiles.py              # Python OSM tile downloader
```

---

## 🧠 AI Models

| Model | Purpose | Runs On |
|---|---|---|
| iNaturalist INatVision Small (8-bit) | Plant + Animal visual ID | On-device |
| Google YAMNet | Animal sound classification | On-device |

Both models use TensorFlow Lite and run with **zero internet** required.

---

## 💻 Tech Stack

| | Technology |
|---|---|
| Framework | Flutter + Dart |
| Maps | flutter_map + OSM Offline Tiles |
| AI Inference | TensorFlow Lite (tflite_flutter) |
| GPS | geolocator |
| AR Sensors | flutter_compass + sensors_plus |
| Audio | record package |
| Camera | camera package |
| Tile Download | Python + requests |

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK
- Android Studio or VS Code
- Android device with USB debugging ON
- Python 3 (for tile download only)

### Run the App
```bash
git clone https://github.com/virens27/Trails_app.git
cd Trails_app
flutter clean
flutter pub get
flutter run
```

### Download Offline Map Tiles
```bash
# Edit download_tiles.py with your trek bounding box
cd D:\
python download_tiles.py
```

---

## 🗺️ Waypoints — Ranthan Kharak

| # | Stop | Altitude | Highlight |
|---|---|---|---|
| 1 | Namik Village (Start) | 2,253m | Last network point |
| 2 | Bajmani Kharak | 3,230m | Rhododendron forest |
| 3 | Thal Thok | 3,383m | 360° ridge panorama |
| 4 | Ranthan Top (Summit) | 3,928m | 10-15 peaks visible |
| 5 | Namik Village (Return) | 2,253m | Circuit complete |

## 🗺️ Waypoints — Ali Bedni Bugyal

| # | Stop | Altitude | Highlight |
|---|---|---|---|
| 1 | Lohajung | 2,270m | Trek base camp |
| 2 | Neel Ganga | 1,950m | Glacial river crossing |
| 3 | Didna Village | 2,650m | Remote Kumaoni village |
| 4 | Tolapani | 3,050m | Last water source |
| 5 | Ali Bugyal | 3,350m | Asia's largest alpine meadow |
| 6 | Bedni Bugyal + Kund | 3,540m | Sacred glacial lake |
| 7 | Bedni Top (Summit) | 3,800m | Trishul face view |
| 8 | Gairoli Patal | 3,200m | Descent camp |

---

## 📋 Roadmap

| Phase | Feature | Status |
|---|---|---|
| Phase 1 | Offline maps, GPS, AI, PeakFinder, SkyWalk | ✅ Complete |
| Phase 2 | Firebase phone OTP auth + Firestore | 🔄 Pending |
| Phase 3 | User health profile + emergency contacts | 🔄 Pending |
| Phase 4 | In-app map tile download | 🔄 Pending |
| Phase 5 | SOS emergency SMS with GPS coordinates | 🔄 Pending |
| Phase 6 | Walkie Talkie via Bluetooth mesh | 🔄 Pending |

---

## 📸 Screenshots

> Add your screenshots here  
> Suggested: Home screen, Map with waypoints, Waypoint panel,
> Plant ID result, Animal sound result, PeakFinder AR, SkyWalk AR

---

## 👨‍💻 Developer

Built with ❤️ for India's trekking community.

---

## 📄 License
This project is built for client demonstration and
competition presentation purposes.
