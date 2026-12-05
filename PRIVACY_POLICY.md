# Privacy Policy — Hilo (`nuviapps.co.hilo`)

**Last updated:** December 5, 2026

**Hilo** is a 100% offline-first, local-only habit tracker built with privacy by design.

## 1. Data Collection & Sharing
- **Zero data collection:** Hilo does **not** collect, transmit, sell, or share any personal data, analytics, telemetry, crash logs, or advertising identifiers.
- **No Internet permission:** The Android application does **not** request the `android.permission.INTERNET` permission and cannot connect to external servers.
- **No accounts:** No sign-up, email, or cloud sync is required.

## 2. Local Storage & Encryption
- All habits, logs, streaks, and private daily notes are stored exclusively on your device inside an encrypted **SQLCipher (AES-256)** database.
- The database encryption key is generated locally and protected by **Android Keystore** (`flutter_secure_storage`).
- Optional biometric lock uses Android's native `BiometricPrompt`; Hilo never receives or stores biometric data.
- Optional `.hilo` backups are encrypted locally using **AES-256-GCM** with **PBKDF2-HMAC-SHA256** using a passphrase you choose.

## 3. Android Home Screen Widgets
- Home screen widgets only read a minimal local summary (habit titles or masked labels if *Private mode* is enabled, streak counts, and heatmap intensity levels). Private notes are never exposed to widgets.

## 4. Data Deletion
- Because all data resides strictly on your device, you can delete any habit at any time inside the app, or erase all data completely by clearing app storage or uninstalling Hilo.

## 5. Contact
For privacy questions, open an issue at: https://github.com/AlexDotel/Hilo/issues
