import org.apache.commons.codec.binary.Base64
import java.io.FileInputStream
import java.util.Properties
import java.nio.charset.Charset

plugins {
    id("com.android.application")
    id("dev.flutter.flutter-gradle-plugin")
}

val localProperties = Properties()
val localPropertiesFile = rootProject.file("local.properties")
if (localPropertiesFile.exists()) {
    localPropertiesFile.reader(Charsets.UTF_8).use {
        localProperties.load(it)
    }
}

var flutterVersionCode = localProperties.getProperty("flutter.versionCode")
if (flutterVersionCode == null) {
    flutterVersionCode = "1"
}

var flutterVersionName = localProperties.getProperty("flutter.versionName")
if (flutterVersionName == null) {
    flutterVersionName = "1.0"
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
  keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

var dartEnvVars = mapOf<String,String>();
if (project.hasProperty("dart-defines")) {
    val dartDefines = project.property("dart-defines") as String
    dartEnvVars = dartEnvVars + dartDefines
        .split(",")
        .associate { entry ->
            val entry_bytes = Base64().decode(entry)
            val entry_string = String(entry_bytes, Charsets.UTF_8)
            val (left, right) = entry_string.split("=")
            left to right 
        }
}

android {
    compileSdkVersion(36)

    buildFeatures {
        resValues = true
        buildConfig = true
    }

    sourceSets {
      getByName("main") {
          // TODO(SF)
          // java.srcDir("src/main/java")
          java.srcDir("src/main/kotlin")
      }
    }

    lint {
        disable += "InvalidPackage"
    }

    defaultConfig {
        applicationId = "de.lilaherzprojekt.lilafestivalapp"
        namespace = "de.lilaherzprojekt.lilafestivalapp"
        applicationIdSuffix = dartEnvVars["APP_ID_SUFFIX"]
        versionNameSuffix = dartEnvVars["VERSION_NAME_SUFFIX"]
        minSdk = flutter.minSdkVersion
        targetSdk = 36
        versionCode = flutterVersionCode.toInt()
        versionName = flutterVersionName
    }

    compileOptions {
        isCoreLibraryDesugaringEnabled = true
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    flavorDimensions("festival")
    productFlavors {
        create("party_san") {
            dimension = "festival"
            applicationId = "de.lilaherzprojekt.party_san"
            resValue("string", "app_name", dartEnvVars["APP_NAME_PREFIX"] + "Party.San")
        }

        create("spirit") {
            dimension = "festival"
            applicationId = "de.lilaherzprojekt.spirit"
            resValue("string", "app_name", dartEnvVars["APP_NAME_PREFIX"] + "Spirit")
        }
    }

    signingConfigs {
       register("release") {
          keyAlias = keystoreProperties["keyAlias"] as String
          keyPassword = keystoreProperties["keyPassword"] as String
          storeFile = keystoreProperties["storeFile"]?.let { file(it) }
          storePassword = keystoreProperties["storePassword"] as String
       }
    }

    buildTypes {
        named("release") {
            signingConfig = signingConfigs.getByName("release")

            isShrinkResources = true
            isMinifyEnabled = true

            setProguardFiles(listOf(getDefaultProguardFile("proguard-android-optimize.txt"), "proguard-rules.pro"))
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

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
