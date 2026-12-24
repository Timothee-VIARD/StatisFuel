import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // Le plugin Flutter doit être appliqué après Android et Kotlin.
    id("dev.flutter.flutter-gradle-plugin")
}

// Clé de signature, créée par scripts/create_signing_key.ps1 (hors de git).
val keyProperties = Properties().apply {
    val file = rootProject.file("key.properties")
    if (file.exists()) file.reader(Charsets.UTF_8).use { load(it) }
}
val hasSigningKey = keyProperties.isNotEmpty()

android {
    // 1. Ton namespace (utilisé en interne par Android Studio)
    namespace = "com.statisfuel.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // 2. Ton identifiant unique d'application (à renseigner dans la console Firebase)
        applicationId = "com.statisfuel.app"
        
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    signingConfigs {
        if (hasSigningKey) {
            create("release") {
                storeFile = file(keyProperties.getProperty("storeFile"))
                storePassword = keyProperties.getProperty("password")
                keyAlias = keyProperties.getProperty("keyAlias")
                keyPassword = keyProperties.getProperty("password")
            }
        }
    }

    buildTypes {
        release {
            // Sans la clé, un APK reste possible pour des essais, signé avec
            // la clé debug de ce PC.
            signingConfig = signingConfigs.getByName(if (hasSigningKey) "release" else "debug")
        }
    }
}

// Le Play Store refuse la clé debug : autant le savoir avant le build.
gradle.taskGraph.whenReady {
    if (!hasSigningKey && allTasks.any { it.name == "bundleRelease" }) {
        throw GradleException("Clé de signature absente : lance scripts/create_signing_key.ps1")
    }
}

flutter {
    source = "../.."
}