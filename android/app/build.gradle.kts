import java.util.Base64
import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val signingPropertiesFile = rootProject.file("key.properties")
val signingProperties = Properties().apply {
    if (signingPropertiesFile.exists()) {
        signingPropertiesFile.inputStream().use { load(it) }
    }
}

val dartDefines = providers.gradleProperty("dart-defines").orNull.orEmpty()
    .split(',')
    .filter { it.isNotBlank() }
    .map { String(Base64.getDecoder().decode(it), Charsets.UTF_8).split('=', limit = 2) }
    .filter { it.size == 2 }
    .associate { it[0] to it[1] }
val adMobAppId = dartDefines["ADMOB_ANDROID_APP_ID"].orEmpty()
val adMobBannerUnit = dartDefines["ADMOB_ANDROID_BANNER_UNIT"].orEmpty()
if (adMobAppId.isNotEmpty() || adMobBannerUnit.isNotEmpty()) {
    require(dartDefines["ADMOB_DEVICE_QA"] != "true") {
        "Production Android ad IDs cannot be set in a device-test build."
    }
    require(Regex("""ca-app-pub-\d{16}~\d{10}""").matches(adMobAppId) &&
        Regex("""ca-app-pub-\d{16}/\d{10}""").matches(adMobBannerUnit) &&
        adMobAppId.substringBefore('~') == adMobBannerUnit.substringBefore('/') &&
        !adMobAppId.startsWith("ca-app-pub-3940256099942544")) {
        "Provide matching production Android AdMob app and banner IDs."
    }
}

android {
    namespace = "dev.rsy.wodlog"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "dev.rsy.wodlog"
        manifestPlaceholders["adMobAppId"] =
            adMobAppId.ifEmpty { "ca-app-pub-3940256099942544~3347511713" }
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        create("release") {
            keyAlias = signingProperties.getProperty("keyAlias")
            keyPassword = signingProperties.getProperty("keyPassword")
            storeFile = signingProperties.getProperty("storeFile")?.let(::file)
            storePassword = signingProperties.getProperty("storePassword")
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
            proguardFiles("proguard-rules.pro")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
