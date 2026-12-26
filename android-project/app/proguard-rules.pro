# Pertahankan WebKit & WebViewAssetLoader agar loading aset lokal offline tetap aman pada rilis
-keep class androidx.webkit.** { *; }
-keep class com.spacesurvivor.game.MainActivity { *; }
-keepattributes *Annotation*
-keepattributes JavascriptInterface
