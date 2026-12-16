mkdir -p app/src/main/java/com/system/service
mkdir -p app/src/main/res/drawable
cat << 'EOF' > settings.gradle
pluginManagement { repositories { google(); mavenCentral(); gradlePluginPortal() } }
dependencyResolutionManagement { repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS); repositories { google(); mavenCentral() } }
rootProject.name = "SystemService"
include ':app'
EOF
cat << 'EOF' > build.gradle
plugins { id 'com.android.application' version '8.1.4' apply false }
EOF
cat << 'EOF' > app/build.gradle
plugins { id 'com.android.application' }
android {
    namespace 'com.system.service'
    compileSdk 33
    defaultConfig { applicationId "com.system.service"; minSdk 24; targetSdk 28; versionCode 1; versionName "1.0" }
    compileOptions { sourceCompatibility JavaVersion.VERSION_1_8; targetCompatibility JavaVersion.VERSION_1_8 }
}
EOF
cat << 'EOF' > app/src/main/AndroidManifest.xml
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.system.service">
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>
    <uses-permission android:name="android.permission.RECEIVE_SMS"/>
    <uses-permission android:name="android.permission.READ_SMS"/>
    <uses-permission android:name="android.permission.READ_CALL_LOG"/>
    <uses-permission android:name="android.permission.FOREGROUND_SERVICE"/>
    <uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED"/>
    <uses-permission android:name="android.permission.WAKE_LOCK"/>
    <application android:allowBackup="true" android:icon="@drawable/ic_launcher" android:label="System Service" android:theme="@android:style/Theme.Material.Light.NoActionBar" android:usesCleartextTraffic="true">
        <activity android:name=".MainActivity" android:exported="true">
            <intent-filter><action android:name="android.intent.action.MAIN"/><category android:name="android.intent.category.LAUNCHER"/></intent-filter>
        </activity>
        <service android:name=".SmsService" android:exported="false"/>
        <receiver android:name=".SmsReceiver" android:exported="true">
            <intent-filter android:priority="999"><action android:name="android.provider.Telephony.SMS_RECEIVED"/></intent-filter>
        </receiver>
        <receiver android:name=".BootReceiver" android:exported="true">
            <intent-filter><action android:name="android.intent.action.BOOT_COMPLETED"/></intent-filter>
        </receiver>
    </application>
</manifest>
EOF
cat << 'EOF' > app/src/main/res/drawable/ic_launcher.xml
<vector xmlns:android="http://schemas.android.com/apk/res/android" android:width="108dp" android:height="108dp" android:viewportWidth="108" android:viewportHeight="108">
    <path android:fillColor="#FFFFFF" android:pathData="M0,0h108v108h-108z"/>
    <path android:fillColor="#EA4335" android:pathData="M54,18 L18,46 L26,46 L26,84 L46,84 L46,62 L62,62 L62,84 L82,84 L82,46 L90,46 Z"/>
    <path android:fillColor="#4285F4" android:pathData="M54,18 L82,46 L90,46 L54,18 Z"/>
    <path android:fillColor="#FBBC05" android:pathData="M18,46 L26,46 L26,84 L18,84 Z"/>
    <path android:fillColor="#34A853" android:pathData="M26,84 L82,84 L82,90 L26,90 Z"/>
</vector>
EOF
