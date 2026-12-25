# Hyderabad News 24 (Android & iOS)

**Tagline:** Seedhi baat, no bakwas  
**Schedule:** Roz subah 7 baje khabrein • Telugu + Hyderabadi andaaz  
**Categories:** Top Stories, Traffic, Sheher, Taleem, Khel

## Features
- **Home Feed:** Category filter chips, Morning Brief banner, Breaking News hero card, and Latest News list.
- **Article Reader:** Full reading view with `Aa` font size toggle, Bookmark toggle, Share action, and floating **Listen** (Audio News) button.
- **Discover:** Live search across headlines and categories.
- **Saved:** Bookmarked articles for offline-style quick access.
- **Profile:** Creator stats (`51 Posts`, `119 Followers`, `17.9K Views`), WhatsApp Channel link, Dark/Light Mode toggle, Language (`Telugu + Hyderabadi`), and Morning Digest (`7:00 AM Daily`).

## Run the App

### Prerequisites
- Flutter SDK installed (`flutter doctor`)
- Android Studio / emulator (for Android) or Xcode / simulator (for iOS on macOS)

### Commands
```bash
cd hyderabad_news_24
flutter pub get
flutter run
```

### Build Release
- **Android APK:** `flutter build apk --release`
- **Android App Bundle (Play Store):** `flutter build appbundle --release`
- **iOS (macOS + Xcode):** `flutter build ios --release`

### Run Tests
```bash
flutter test
```

## Recommended Next Steps
1. **Live News Feed:** Connect an RSS feed or REST API / Firestore collection to replace sample `kArticles` in `lib/main.dart`.
2. **WhatsApp Channel Link:** Add `url_launcher` to open your actual WhatsApp channel URL (`whatsapp.com/channel/...`).
3. **Daily 7 AM Notifications:** Add Firebase Cloud Messaging (`firebase_messaging`) for morning digest push alerts.
4. **App Icon & Splash Screen:** Add your Charminar **24 News** logo with `flutter_launcher_icons`.
