plugins {
    id("com.android.application")
}

android {
    namespace = "com.wherefather.app"
    compileSdk = 36

    defaultConfig {
        applicationId = "com.wherefather.app"
        minSdk = 29
        targetSdk = 36
        versionCode = 2
        versionName = "1.1"
    }
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}

dependencies {
    implementation("androidx.core:core-ktx:1.16.0") // FileProvider
    testImplementation("junit:junit:4.13.2")
}
