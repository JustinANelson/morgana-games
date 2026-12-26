# Morgana Games

Public showcase demo games for **[Morgana Engine](https://github.com/JustinANelson/morgana-engine)** — demonstrating how plain JSON data (`game.json` + `data/`), game-owned art/audio (`assets/`), and sandboxed Lua scripts (`scripts/`) build completely different genres on one deterministic engine.

## Live Demo Servers (Railway)

**Play directly in your browser:** **[https://justinanelson.github.io/morgana-engine/play/](https://justinanelson.github.io/morgana-engine/play/)** (select any of the three games below from the server dropdown).

All three games are hosted on Railway with persistent storage, automatic TLS (`wss://` on port `443`), and live auto-generated game wikis. Servers sleep when idle and wake automatically when you connect.

| Game | Connect Command (`morgana_client`) | Live Game Wiki |
| :--- | :--- | :--- |
| **Morgana Farms** | `morgana_client.exe --connect morgana-farms-production.up.railway.app:443 --tls` | [Wiki](https://morgana-farms-production.up.railway.app/wiki/) |
| **Morgana Scrimmage** | `morgana_client.exe --connect morgana-scrimmage-production.up.railway.app:443 --tls` | [Wiki](https://morgana-scrimmage-production.up.railway.app/wiki/) |
| **Project Fragment** | `morgana_client.exe --connect project-fragment-production.up.railway.app:443 --tls` | [Wiki](https://project-fragment-production.up.railway.app/wiki/) |

## Included Games

| Folder | Title | Genre | Key Engine Features Exercised |
| :--- | :--- | :--- | :--- |
| [`morgana-farms/`](./morgana-farms) | **Morgana Farms** | Cozy multiplayer farming & life-sim | Seasonal world clock, tilling/watering/crops, homesteads, villagers, 22 Lua scripts, 20 tilesets, paperdolls, 120 icons, ambient audio |
| [`morgana-scrimmage/`](./morgana-scrimmage) | **Morgana Scrimmage** | Neon sci-fi twin-stick shooter & roguelike | 30 TPS simulation (`simulation.tickRateHz: 30`), `ui.twinStickAim`, action combat weapon sets, procedural sectors, bullet-hell bosses, PvP arena, 47 sounds & 8 music tracks |
| [`project-fragment/`](./project-fragment) | **Project Fragment** | Co-op action-RPG roguelike | Action combat, keyword-gated generated dungeon floors, `server.json` module flags, boons, skill trees, companions, boss encounters, 10 Lua scripts, 109 tilesets, 85 sprites |

## Running Locally

### With a Morgana Engine source checkout
Clone this repo alongside `morgana-engine` and start the server (`--ws-port 7002` enables WebSocket connections for the native C++20 + SDL3 client):

```powershell
# From the morgana-engine directory:
.\gradlew.bat :server-app:run --args="--game ../morgana-games/morgana-farms --ws-port 7002"
.\gradlew.bat :server-app:run --args="--game ../morgana-games/morgana-scrimmage --ws-port 7002"
.\gradlew.bat :server-app:run --args="--game ../morgana-games/project-fragment --ws-port 7002"
```

Connect with the [Morgana Engine C++ client](https://github.com/JustinANelson/morgana-engine/releases):

```powershell
morgana_client.exe --connect 127.0.0.1:7002
```

### With the standalone SDK (`morgana-sdk-*.zip`)
```powershell
bin\morgana-server.bat --game C:\path\to\morgana-games\morgana-scrimmage --ws-port 7002
```

### With Docker
```sh
docker build -t morgana-game .
docker run -p 7002:7002 -e GAME=morgana-farms -v morgana-farms-data:/data morgana-game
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
