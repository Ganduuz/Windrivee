plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    // Définir le namespace de l'application
    namespace = "com.example.windrivee_app"

    // Spécifie la version SDK de compilation Flutter
    compileSdk = flutter.compileSdkVersion

    // Mise à jour de la version NDK à celle recommandée pour la compatibilité avec les plugins Firebase
    ndkVersion = "27.0.12077973"  // Mise à jour de la version NDK

    // Configurations de compatibilité Java
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11  // Assurez-vous que la version source est définie sur Java 11
        targetCompatibility = JavaVersion.VERSION_11  // Assurez-vous que la version cible est définie sur Java 11
    }
    kotlinOptions {
        jvmTarget = "11"  // Kotlin devrait aussi cibler Java 11
    }

    // Configuration Kotlin
    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // Application ID unique pour l'application
        applicationId = "com.example.windrivee_app"

        // Mise à jour de minSdkVersion à 23 pour être compatible avec firebase_auth et autres plugins
        minSdk = 23  // Modification à 23 pour correspondre à la version requise par firebase_auth et autres plugins

        // Version cible du SDK (généralement, vous utilisez la version de Flutter pour cette valeur)
        targetSdk = flutter.targetSdkVersion

        // Code de version de l'application, utilisé pour identifier les versions sur le Google Play Store
        versionCode = flutter.versionCode

        // Nom de la version, qui sera affiché aux utilisateurs
        versionName = flutter.versionName
    }

    // Définition des types de builds pour la production (release) et le développement (debug)
    buildTypes {
        release {
            // TODO: Ajouter votre propre configuration de signature pour le build de release
            // Utilisation des clés de débogage pour l'instant afin que `flutter run --release` fonctionne
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    // Répertoire de la source Flutter pour ce projet
    source = "../.."
}
