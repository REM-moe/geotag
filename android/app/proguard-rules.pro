# FFmpegKit loads libffmpegkit_abidetect.so and libffmpegkit.so in <clinit>
# and binds JNI native methods (RegisterNatives) + callbacks (log, statistics,
# safOpen, safClose) by exact class/method signature. Without keep rules, R8
# strips those methods, JNI_OnLoad returns 0, FFmpegKit throws java.lang.Error
# inside GeneratedPluginRegistrant.registerWith(), aborting registration of all
# subsequent Flutter plugins and leaving the app stuck on a black screen.
-keep class com.antonkarpenko.ffmpegkit.** { *; }
-keep class com.arthenica.** { *; }
-dontwarn com.antonkarpenko.ffmpegkit.**
-dontwarn com.arthenica.**

# Google Play Core (in_app_update + in_app_review)
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**
