plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

// Domínio dos links partilhados. Tem de ser o mesmo de BASE_LINKS (ver README).
// Muda-se em gradle.properties: wavespot.dominioDosLinks=exemplo.pt
val dominioDosLinks = (findProperty("wavespot.dominioDosLinks") as String?)
    ?: "personal-z0a10byc.outsystemscloud.com"

android {
    namespace = "com.example.wavespot"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // Provisório: escolher o definitivo antes de publicar. Depois já não muda.
        applicationId = "com.example.wavespot"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["dominioDosLinks"] = dominioDosLinks
    }

    buildTypes {
        release {
            // Assinado com a chave de desenvolvimento, para instalar e testar. Para
            // a loja é preciso uma chave própria.
            signingConfig = signingConfigs.getByName("debug")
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
