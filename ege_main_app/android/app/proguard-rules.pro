# ---------------------------------------
# Flutter & Dart related Proguard rules
# ---------------------------------------
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-dontwarn io.flutter.embedding.**
-keep class io.flutter.embedding.engine.FlutterEngine { *; }

# ---------------------------------------
# Your app's classes (customized)
# ---------------------------------------
-keep class com.example.ege_main_app.** { *; }

# ---------------------------------------
# Optional: JSON serialization support
# (if using json_serializable, Gson, etc.)
# ---------------------------------------
-keepclassmembers class * {
  @com.google.gson.annotations.SerializedName <fields>;
}
-keepattributes Signature
-keepattributes *Annotation*
