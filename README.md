# Really Visuals Ultimate — starter project

Cross-platform Flutter launcher shell targeting **Android** and **Windows**.

## Current milestone (0.1.0)
- Shared dark-green launcher UI.
- Minecraft Java version selector placeholder (currently 1.21.4).
- Memory and render-distance controls.
- Performance / Balanced / Ultra profiles.
- Shader, shadow and water preference toggles.

**Important:** this is a UI/source starter, not a working Minecraft launcher yet. The Install and Play buttons intentionally explain that the runtime is not connected. No Minecraft game files, Microsoft credentials, proprietary Really Visuals code, shader binaries or copyrighted assets are included.

## Build prerequisites
- Flutter stable SDK with Android and Windows desktop targets enabled.
- Android: Android Studio / Android SDK and a suitable JDK.
- Windows: Windows 10/11, Visual Studio with Desktop development with C++ workload.

## Run
```bash
flutter pub get
flutter run -d windows
# or connect an Android device with USB debugging enabled:
flutter run -d <device-id>
```

## Build
```bash
flutter build apk --release
flutter build windows --release
```

## Next engineering milestones
1. Define a launcher backend interface and platform capability detection.
2. Android integration: evaluate a legally distributable Java runtime and compatible launcher backend; verify device ABI, graphics driver, storage permissions and Minecraft version support.
3. Windows integration: Java runtime management, official game asset/version metadata, Microsoft account sign-in using supported OAuth flow, and game process lifecycle.
4. Fabric/mod installation and shader-pack management with per-pack compatibility checks and user-provided/licensed files.
5. Persist settings, add logs/diagnostics, crash recovery and secure credential storage.

Minecraft and Microsoft are trademarks of their respective owners. This project is independent and is not affiliated with Mojang or Microsoft.
