# Fix Build Failure (AGP and Gradle Upgrade)

The project is failing to build due to an outdated Android Gradle Plugin (AGP) version and a Gradle version mismatch required by the current Flutter SDK (3.44.0). Additionally, there is a conflict in environment variables.

## User Review Required

> [!IMPORTANT]
> **Manual Action Required:** You must remove the `ANDROID_PREFS_ROOT` environment variable from your system.
> Having both `ANDROID_PREFS_ROOT` and `ANDROID_USER_HOME` set to the same path causes a conflict in the Android Gradle Plugin. It is recommended to keep only `ANDROID_USER_HOME`.

## Proposed Changes

### Android Configuration

#### [MODIFY] [settings.gradle.kts](file:///C:/Users/furla/OneDrive/Documentos/Projetos Flutter/bloc_example/android/settings.gradle.kts)
- Upgrade `com.android.application` plugin version from `8.3.0` to `8.6.0`.

#### [MODIFY] [gradle-wrapper.properties](file:///C:/Users/furla/OneDrive/Documentos/Projetos Flutter/bloc_example/android/gradle/wrapper/gradle-wrapper.properties)
- Upgrade `distributionUrl` to use Gradle `8.14.0`.

## Verification Plan

### Manual Verification
- Run `flutter run` again to verify the build completes.
- Note: The environment variable fix must be applied by the user before running the build.
