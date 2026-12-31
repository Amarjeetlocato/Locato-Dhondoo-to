# Flutter ProGuard / R8 Rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.embedding.** { *; }
-dontwarn io.flutter.embedding.**

# Google ML Kit Text Recognition Optional Dependencies (-dontwarn)
-dontwarn com.google.mlkit.vision.text.chinese.**
-dontwarn com.google.mlkit.vision.text.japanese.**
-dontwarn com.google.mlkit.vision.text.korean.**
-dontwarn com.google.mlkit.vision.text.devanagari.**
-dontwarn com.google.mlkit.vision.text.**
-dontwarn com.google_mlkit_text_recognition.**

-keep class com.google.mlkit.vision.text.** { *; }
-keep class com.google_mlkit_text_recognition.** { *; }

# Google ML Kit Barcode Scanning
-dontwarn com.google.mlkit.vision.barcode.**
-dontwarn com.google_mlkit_barcode_scanning.**

-keep class com.google.mlkit.vision.barcode.** { *; }
-keep class com.google_mlkit_barcode_scanning.** { *; }

# Google Play Services & Firebase R8 Keep Rules
-dontwarn com.google.android.gms.**
-dontwarn com.google.firebase.**

# Razorpay SDK ProGuard / R8 Keep Rules
-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}
-keepattributes JavascriptInterface
-keepattributes *Annotation*
-dontwarn com.razorpay.**
-keep class com.razorpay.** { *; }
-optimizations !method/inlining/
-keepclasseswithmembers class * {
    public void onPayment*(...);
}

# Android OEM / Ultra Framework Keep Rules & Suppressions
-dontwarn android.os.ufw.**
-keep class androidx.core.app.CoreComponentFactory { *; }
-keep class android.os.ufw.** { *; }

