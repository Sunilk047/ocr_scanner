# OCR Scanner — Flutter Assignment

A Flutter application that scans credit/debit cards and bank passbooks using ML Kit OCR and custom-built parsing algorithms.

---

## Features

### Card Scanner
- Open camera or pick from gallery
- Extracts **card number**, **expiry date**, **cardholder name**
- Masks card number in UI (e.g. `XXXX XXXX XXXX 1234`)
- Validates card number with the **Luhn algorithm**
- Displays a visual card mockup with extracted data

### Passbook / Bank Document Scanner
- Camera or gallery input
- Extracts **account holder name**, **account number**, **IFSC code**
- Prioritises keyword-adjacent numbers for accuracy
- Displays a green bank-card style result widget

---

## How to Run

### Prerequisites
- Flutter SDK `>=3.4.0`
- Android SDK with a physical or emulated device (API 21+)
- Java 17+

### Steps

```bash
# 1. Clone the repo
git clone <repo-url>
cd ocr_reader

# 2. Install dependencies
flutter pub get

# 3. Run on Android
flutter run

# 4. Run tests
flutter test
```

> **Note:** The generated Freezed files (`.freezed.dart`, `.g.dart`) are already committed.  
> To regenerate them after model changes: `flutter pub run build_runner build --delete-conflicting-outputs`

---

## Libraries Used

| Library | Version | Purpose |
|---|---------|---|
| `flutter_bloc` | ^9.1.1  | State management |
| `bloc` | ^9.2.1  | Core BLoC |
| `freezed_annotation` | ^2.4.4  | Immutable models & union types |
| `json_annotation` | ^4.9.0  | JSON serialisation |
| `google_mlkit_text_recognition` | ^0.15.1 | On-device OCR |
| `image_picker` | ^1.2.2  | Camera & gallery access |
| `freezed` *(dev)* | ^2.5.2  | Code generation |
| `build_runner` *(dev)* | ^2.4.13 | Code generation runner |
| `json_serializable` *(dev)* | ^6.8.0  | JSON code generation |

[//]: # (| `bloc_test` *&#40;dev&#41;* | ^9.1.7  | BLoC unit testing |)

[//]: # (| `mocktail` *&#40;dev&#41;* | ^1.0.4  | Mocking in tests |)

---

## Architecture

```
lib/
├── core/
│   ├── constants/         # App-wide string constants
│   ├── models/            # Generic result wrapper (ScanResult<T>)
│   ├── repositories/      # OcrRepository, ScanRepository
│   ├── services/          # ML Kit wrapper, ImagePicker wrapper
│   ├── theme/             # AppTheme (Material 3)
│   └── utils/
│       ├── luhn.dart          # Luhn algorithm (manually implemented)
│       ├── date_parser.dart   # Expiry date extraction
│       ├── masked_card.dart   # Card number masking
│       ├── name_utils.dart    # Name heuristics + blacklist
│       ├── ocr_normalizer.dart# Smart context-aware OCR fix
│       └── text_sanitizer.dart
├── features/
│   ├── home/
│   ├── card_scanner/
│   │   ├── bloc/          # CardScannerBloc (event/state/freezed)
│   │   ├── models/        # CardDetails (freezed + json)
│   │   ├── parsers/       # parseCard() — manual, no libraries
│   │   ├── screens/
│   │   └── widgets/       # Reusable UI components
│   └── passbook_scanner/
│       ├── bloc/          # PassbookScannerBloc
│       ├── models/        # BankDetails
│       ├── parsers/       # parsePassbook() — manual
│       └── screens/
└── main.dart
```

---

## Core Algorithms (All Manual — No Libraries)

### 1. Luhn Algorithm (`core/utils/luhn.dart`)
Standard implementation:
- Traverse digits right-to-left
- Double every second digit; subtract 9 if result > 9
- Valid if `sum % 10 == 0`

### 2. Card Parser (`features/card_scanner/parsers/card_parser.dart`)
- Regex for grouped (4×4) and continuous 13-19 digit strings
- Validates each candidate with Luhn before returning
- Expiry parsed from 5 formats: `MM/YY`, `MM-YY`, `MM/YYYY`, `MM-YYYY`, `MMYY`
- Name extracted from ALL-CAPS multi-word lines; blacklist filters card labels

### 3. Passbook Parser (`features/passbook_scanner/parsers/passbook_parser.dart`)
- IFSC: strict regex `[A-Z]{4}0[A-Z0-9]{6}`
- Account number: keyword-first, then longest 9-18 digit sequence
- Name: labeled line first (`Name:`, `A/C Name:`), then heuristic

### 4. OCR Normalizer (`core/utils/ocr_normalizer.dart`)
**Context-aware** replacement: only substitutes O→0, I→1 etc. in tokens where ≥50% of characters are already digits. This prevents destroying name strings like `JOHN` while fixing `4III 1I11 1I11 1I11`.

---

## Assumptions Made

1. Cards use Latin script (no Devanagari/Arabic cards — ML Kit Latin recogniser used).
2. IFSC codes follow RBI standard: 4 letters + `0` + 6 alphanumeric.
3. Account numbers are 9–18 digits (covers all Indian bank formats).
4. Cardholder names appear as uppercase multi-word strings.
5. Expiry year is 2-digit or 4-digit; month is always 2-digit with leading zero.
6. The app does not need to persist scan history (all in-memory via BLoC).

---

## What Was Skipped and Why

| Item | Reason |
|---|---|
| iOS support | Assignment says "Android mandatory, iOS optional"; no Mac available |
| Backend integration | Explicitly forbidden by assignment |
| Scan history / persistence | Not required; would add `shared_preferences` or `Hive` |
| Camera viewfinder overlay | `image_picker` provides OS-native camera UI; a custom overlay would need `camera` package |
| CI/CD | Out of scope for a 3–4 hour assignment |

---

## Tests

Run with:
```bash
flutter test
```

| Test file | What it covers |
|---|---|
| `test/luhn_test.dart` | Valid/invalid cards, edge cases (spaces, dashes, too short/long) |
| `test/card_parser_test.dart` | Card number extraction (grouped, continuous, dashed), expiry formats, name extraction, edge cases |
| `test/passbook_parser_test.dart` | IFSC extraction, account number (keyword + fallback), name (labeled + heuristic), full parse |
| `test/masked_card_test.dart` | Masking 16-digit, 15-digit, stripped spaces |
| `test/date_parser_test.dart` | All 5 expiry formats, invalid month, multi-line search |

---

## Interview Discussion Notes

**Handling noisy OCR data:**  
The `ocr_normalizer.dart` applies substitutions only to digit-heavy tokens. Blind global replacement (like the original code had) corrupts names like `SURESH` into `5URE5H`.

**Parser design decisions:**  
Luhn is used as the primary filter for card numbers. Multiple regex patterns are tried in order of specificity (grouped → continuous → flex). For account numbers, keyword proximity is a stronger signal than digit length alone.

**Improving accuracy in production:**  
Add image pre-processing (contrast boost, perspective correction) before OCR. Use ML Kit's `TextBlock` bounding-box data to infer spatial layout (card number is usually the largest block, name is below chip, etc.).

**Handling low-quality images:**  
Expose a confidence score from the OCR result. If confidence is below a threshold, prompt the user to rescan with a tip (better lighting, steadier hand, etc.).

**Scaling for real-world usage:**  
Move OCR to a background isolate to avoid jank. Add caching so the same image isn't processed twice. For passbooks, consider a templated approach per-bank if the layout is known.