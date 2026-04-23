# Prank Yaar 📞😈

Shararti calls with your friends — Punjabi & Urdu prank call app.

Mobile app (Flutter) che simula chiamate in arrivo con scherzi audio pre-registrati in punjabi e urdu. Ispirato a JuasApp / SonoScherzi ma focalizzato sul mercato sud-asiatico.

## Struttura

```
PrankYaar/
├── app/                    # Progetto Flutter
│   ├── lib/
│   │   ├── main.dart       # Entry point + router
│   │   ├── theme/          # Colori e tipografia
│   │   ├── models/         # Data model scherzi
│   │   └── screens/        # 6 schermate
│   │       ├── welcome_screen.dart       # Scelta lingua
│   │       ├── home_screen.dart          # Libreria scherzi
│   │       ├── detail_screen.dart        # Dettaglio scherzo
│   │       ├── setup_screen.dart         # Setup chiamata
│   │       ├── incoming_call_screen.dart # Chiamata in arrivo
│   │       └── active_call_screen.dart   # Chiamata attiva
│   ├── assets/audio/       # File MP3 degli scherzi (da aggiungere)
│   └── pubspec.yaml        # Dipendenze Flutter
└── mockups/
    └── index.html          # 5 mockup HTML per preview design
```

## Scherzi inclusi (data model)

| ID | Titolo | Lingua | Categoria |
|---|---|---|---|
| `gussa_abbu` | Gussa Wala Abbu | Punjabi | Papa |
| `rishta_aunty` | Rishta Aunty | Urdu | Rishta |
| `police_wala` | Police Wala | Urdu | Police |
| `lottery_scam` | Lottery Winner | Urdu | Lottery |
| `bank_block` | Bank Manager | Urdu | Bank |
| `pizza_order` | Wrong Pizza | Punjabi | Food |

## Stack

- **Flutter 3.38.9** (Dart 3.10.8)
- **go_router** — navigation
- **google_fonts** — Poppins, Inter, Noto Sans Gurmukhi, Noto Nastaliq Urdu
- **audioplayers** — riproduzione MP3 scherzi
- **shared_preferences** — persistenza lingua scelta
- **vibration** — vibrazione durante chiamata finta

## Run

```bash
cd app
flutter pub get
flutter run                     # device connected
flutter run -d chrome           # web preview
```

## Design

Vedi `mockups/index.html` per i 5 mockup HTML del design (palette dark + arancio/rosso, stile "chiamata in arrivo").

## Audio

I file MP3 degli scherzi **non sono inclusi** nel repo. Vanno aggiunti in `app/assets/audio/` con i nomi specificati in `app/assets/audio/README.txt`.

## Status

🚧 Work in progress — UI completa, audio da produrre.
