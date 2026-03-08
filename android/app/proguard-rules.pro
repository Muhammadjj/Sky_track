# Firebase Crashlytics Rules
-keep class com.google.firebase.crashlytics.** { *; }
-keepattributes SourceFile,LineNumberTable

# Firebase Analytics Rules
-keep class com.google.firebase.analytics.** { *; }

# Google Play Services
-keep class com.google.android.gms.** { *; }

# Logging aur Debugging ke liye
-keep class android.util.Log { *; }
-dontwarn android.util.Log

# Gson serialization agar use kar rahe ho
-keep class com.google.gson.** { *; }
-keep class * extends com.google.gson.TypeAdapter
