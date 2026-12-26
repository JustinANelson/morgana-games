# Morgana Games

Public showcase demo games for **[Morgana Engine](https://github.com/JustinANelson/morgana-engine)** — demonstrating how plain JSON data (`game.json` + `data/`), game-owned art/audio (`assets/`), and sandboxed Lua scripts (`scripts/`) build completely different genres on one deterministic engine.

## Included Games

| Folder | Title | Genre | Key Engine Features Exercised |
| :--- | :--- | :--- | :--- |
| [`morgana-farms/`](./morgana-farms) | **Morgana Farms** | Cozy multiplayer farming & life-sim | Seasonal world clock, tilling/watering/crops, homesteads, villagers, 22 Lua scripts, 20 tilesets, paperdolls, 120 icons, ambient audio |
| [`morgana-scrimmage/`](./morgana-scrimmage) | **Morgana Scrimmage** | Neon sci-fi twin-stick shooter & roguelike | 30 TPS simulation (`simulation.tickRateHz: 30`), `ui.twinStickAim`, action combat weapon sets, procedural sectors, bullet-hell bosses, PvP arena, 47 sounds & 8 music tracks |
| [`project-fragment/`](./project-fragment) | **Project Fragment** | Co-op action-RPG roguelike | Action combat, keyword-gated generated dungeon floors, `server.json` module flags, boons, skill trees, companions, boss encounters, 10 Lua scripts, 109 tilesets, 85 sprites |

## Running a Game

### With a Morgana Engine source checkout
Clone this repo alongside `morgana-engine` and start the server (`--web` enables WebSocket port `7002` for the native C++20 + SDL3 client):

```powershell
# From the morgana-engine directory:
.\gradlew.bat :server-app:run --args="--game ../morgana-games/morgana-farms --web"
.\gradlew.bat :server-app:run --args="--game ../morgana-games/morgana-scrimmage --web"
.\gradlew.bat :server-app:run --args="--game ../morgana-games/project-fragment --web"
```

Connect with the [Morgana Engine C++ client](https://github.com/JustinANelson/morgana-engine/releases):

```powershell
morgana_client.exe --connect 127.0.0.1:7002
```

### With the standalone SDK (`morgana-sdk-*.zip`)
```powershell
bin\morgana-server.bat --game C:\path\to\morgana-games\morgana-scrimmage --web
```

## Validating Games

From your `morgana-engine` directory:

```powershell
.\gradlew.bat :server-app:validateContent "-PcontentArgs=--game ../morgana-games/morgana-farms"
.\gradlew.bat :server-app:validateArt "-PcontentArgs=--game ../morgana-games/morgana-farms"
.\gradlew.bat :server-app:playabilityLint "-PcontentArgs=--game ../morgana-games/morgana-farms"
.\gradlew.bat :server-app:validateScripts "-PcontentArgs=--dir ../morgana-games/morgana-farms/scripts"
```

## License

MIT License — see [LICENSE](./LICENSE).
