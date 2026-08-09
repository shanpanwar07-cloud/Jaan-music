# Jaan Music 🎵

A starter cross-platform music streaming app for Android and iPhone.

## What is included
- Dark/pink Jaan Music UI
- Home screen
- Search screen
- Library and Profile placeholders
- Working audio player using `just_audio`
- Demo audio URLs
- Android/iOS-ready Flutter structure

## Important
The demo audio URLs are for testing the player. Before publishing, replace them with
audio that you have permission to stream (your own or properly licensed royalty-free music).

## Build on a computer
Install Flutter, then run:

```bash
flutter pub get
flutter run
```

Android release:
```bash
flutter build appbundle
```

iOS release:
```bash
flutter build ipa
```

## Mobile-only note
This source can be edited from a phone, but generating signed Android/iOS store builds
usually requires a proper build environment (for iOS, Apple's signing/build system is required).
