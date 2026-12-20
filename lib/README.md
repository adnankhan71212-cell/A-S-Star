# A.S Star — Flutter Android starter

This is a Flutter **UI prototype**, not a finished social network and not an APK.

## Build an Android APK

You need a computer with Flutter SDK and Android Studio installed. In a terminal:

```bash
flutter create --platforms=android as_star
```

Replace `as_star/pubspec.yaml` and `as_star/lib/main.dart` with the files in this folder, then run:

```bash
cd as_star
flutter pub get
flutter build apk --release
```

The APK will be at `build/app/outputs/flutter-apk/app-release.apk`.

## Current limitations

Login is a local demo only. Google sign-in, phone OTP, user accounts, cloud profiles, media upload, synced likes/comments/follows, private messaging, stories, live streaming, and push notifications require backend services and secure configuration. Do not enter a real password in this prototype.
