# SPACE SURVIVOR — Proyek Android Studio (Offline APK)

Proyek ini membungkus file game mandiri **`app/src/main/assets/index.html`** (identik 100% dengan `SPACE_SURVIVOR_OPTIMIZED.html`) ke dalam aplikasi Android WebView native modern.

## Spesifikasi
- **Nama Aplikasi**: `SPACE SURVIVOR`
- **Package ID**: `com.spacesurvivor.game`
- **Orientasi**: `sensorLandscape` (Fullscreen imersif + dukungan notch/cutout)
- **Target SDK**: Android 15 (API 35)
- **Minimum SDK**: Android 8.0 (API 26)
- **Izin**: **Tidak ada** (100% offline — HTML, CSS, JS, font base64, SVG, dan Web Audio API berjalan lokal)
- **Hardware Acceleration**: Aktif eksplisit (`LAYER_TYPE_HARDWARE`)
- **Lifecycle**: Auto-backup sesi & pause/resume timer saat diminimalkan, tombol Back Android memicu Pause menu (`Escape`)

---

## Cara 1: Build APK lewat Android Studio (Direkomendasikan)
1. Ekstrak `SPACE_SURVIVOR_ANDROID_PROJECT.zip`.
2. Buka **Android Studio** (versi Koala / Ladybug atau lebih baru).
3. Pilih **Open** dan arahkan ke folder `android-project`.
4. Tunggu proses **Gradle Sync** selesai (membutuhkan koneksi internet hanya saat pertama kali mengunduh dependency AndroidX).
5. Buka menu **Build → Build Bundle(s) / APK(s) → Build APK(s)**.
6. Setelah selesai, klik **locate** atau ambil file APK di:
   `app/build/outputs/apk/debug/app-debug.apk`
7. Salin file `.apk` tersebut ke HP Android lalu instal.

---

## Cara 2: Build APK lewat Terminal (CLI)
Pastikan JDK 17 dan Android SDK sudah terpasang (`ANDROID_HOME` aktif):
```bash
cd android-project
gradle assembleDebug
```
File APK akan tersedia di `app/build/outputs/apk/debug/app-debug.apk`.

---

## Cara 3: Build APK Otomatis tanpa Android Studio (GitHub Actions)
1. Buat repository baru di GitHub.
2. Unggah seluruh isi folder `android-project/` ke repository tersebut.
3. Buka tab **Actions** → pilih workflow **Build SPACE SURVIVOR APK** → klik **Run workflow**.
4. Setelah selesai, unduh artifact **`SPACE-SURVIVOR-debug-apk`** yang berisi file `app-debug.apk` siap instal.
