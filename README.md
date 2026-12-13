# NAT HUB

Modular Roblox Luau project with separate folders for each supported experience.

## Repository layout

```text
NAT-HUB.lua
Games/
  BloxFruits/
    Main.lua
    README.md
  BeeSwarm/
    Main.lua
    README.md
Modules/
  Config.lua
  GameDetector.lua
  UI.lua
  README.md
BloxFruitsHub.lua
```

## Current implementation status

- [x] Separate Blox Fruits and Bee Swarm module folders.
- [x] Shared UI, configuration, and PlaceId detector modules.
- [x] Main entry point that selects a configured game module.
- [ ] Add and verify the official PlaceIds in `Modules/Config.lua`.
- [ ] Test the interface in Roblox Studio.

## Roblox Studio setup

This implementation is for Roblox Studio, not an executor loader.

1. Create a folder named `NatHub` under `ReplicatedStorage`.
2. Put the `Modules` and `Games` folders inside `ReplicatedStorage/NatHub`, preserving the repository structure.
3. Put `NAT-HUB.lua` as a `LocalScript` under `StarterPlayer/StarterPlayerScripts`.
4. Configure verified experience PlaceIds in `Modules/Config.lua`.

The game modules currently display informational status only. They do not automate gameplay, exploit game mechanics, or bypass Roblox protections.

The older `BloxFruitsHub.lua` file is retained separately and has not been merged into this modular Studio implementation.
