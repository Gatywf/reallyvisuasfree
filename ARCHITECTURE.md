# Architecture plan

- `lib/`: shared Flutter UI and platform-neutral preferences.
- Android adapter (planned): runtime + game launch integration, storage access, graphics capability detection.
- Windows adapter (planned): runtime manager, process launcher, filesystem and graphics capability detection.
- Game content: downloaded from authorized sources at runtime; never bundle Minecraft binaries or credentials.
- Visual packs: user-selected files with compatibility metadata and license checks.

The shared UI must not claim that a setting is active in-game until the platform adapter confirms that it has been applied.
