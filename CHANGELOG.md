# Changelog

## [Unreleased]

## [1.27.1] - 2026-12-30

- Hide Switch Character button when coop is not installed.
- Fix skins that use both GrannyModel and GrannyTexture.
- Custom presets are colored Violet to better differentiate them from regular skins.

## [1.27.0] - 2026-12-27

- Saved presets can now show up in the in-game menu.
- Add pagination for the in-game menu.
- Remove skins no longer present from the favorites list.
- Equip default skin when an equipped skin is uninstalled.
- Fix model skins not applying correctly from ImGui.
- Fix custom characters potentially interacting badly with custom model skins.

## [1.26.1] - 2026-12-25

- Fix crash when a mod that registers skins is removed/disabled while one of its skins are equipped.

## [1.26.0] - 2026-12-24

### Dev

- Add support for Model swap skins.
- Add support for custom Dark Side skins.

## [1.25.0] - 2026-12-20

- Cinders from Melinoe's laurel crown should now match their Custom hue (if any).
- Improved crown hue color preview.

## [1.24.0] - 2026-12-17

- Add laurel crown and feet hue customization for `Custom` skin builder.
- Fix presets saving/loading being broken.

### Dev

- Add minimal custom portrait support for external skins.

## [1.23.0] - 2026-12-02

- Add low res (720p) texture packages.

## [1.22.1] - 2026-12-01

- Fix crash when starting a new game if custom character skin data has been registered.

## [1.22.0] - 2026-11-22

- Minor update for MultiDressHelper support.
- Fix crash in custom character favorite logic.
- Fix Mel's ArmGlow being active for custom characters.
- Add a status animation for the dress obstacles in the Crossroads, shows up if there are dresses that haven't been viewed/worn before.
- Each dress now has an indicator if the dress has never been worn before (the tracking starts with this update so every dress will show up as new).

### Dev

- Add support for only showing skins when its requirements(if any) are met.

## [1.21.1] - 2026-10-16

### Dev

- Make GetCurrentDress public
- Add support for custom portrait swaps for dresses

## [1.19.1] - 2026-09-24

- Fix ImGui menu

## [1.19.0] - 2026-09-24

- Add support for custom playable characters
- Stretch background for non 16:9 aspect ratio displays
- Fix rare crash

## [1.18.4] - 2026-08-13

## [1.18.3] - 2026-08-13

- Performance improvements for custom dress menu
- Add soft dependency for PonyMenu

## [1.18.2] - 2026-07-09

- Fix ghost Melinoe in ZJ portraits not fading away properly

## [1.18.1] - 2026-06-07

- Adjust Visage boon portrait
- Fix Custom skins not working after 1.18.0

## [1.18.0] - 2026-05-30

- Add Visage skin
- Add outline to Dark Side

## [1.17.0] - 2026-05-23

- Add Co-op mod support

## [1.16.2] - 2026-05-03

- Provoking the Fates compat, the provocation screen will now show custom portrait if available

## [1.16.1] - 2026-05-02

- Re-enabled Custom skins(recolors).

## [1.16.0] - 2026-04-25

- Using the Dark Side spell now switches to the correct laurel cinders and arm glow animations.
- Temporariliy disables Custom skins(recolors) due to incompatibility.

## [1.15.2] - 2026-04-18

- Update Chaos portraits

## [1.15.1] - 2026-04-18

- Update readme preview for Chaos

## [1.15.0] - 2026-04-17

- Add custom Chaos skin and portraits by @jarlulsfark on Discord
- Add support for portrait overlay modifications
- Add LaurelCinderSpawner hue shift support for unique custom skins
- Add custom arm glow color support for unique custom skins
- Custom boon select screen portraits now have fade in/out animations

## [1.14.0] - 2026-04-13

- Adds interactable objects in the Crossroads for a more immersive dress changing UX
- KB/M users can now exit the ingame menu using the Esc key
- PonyMenu is now optional for ingame menu
- Dress selection menu now has Melinoe slowly rotate in place

## [1.13.0] - 2026-04-08

- Ghost Melinoe in Zagreus' Journey now uses custom portraits if available

## [1.12.0] - 2026-04-05

- Fix shimmering for custom skin by using CG3H instead of deppth2 for texture packing

## [1.11.0] - 2026-03-15

- Dualshock 4 and Dualsense controllers will now show the dress color in their light bars

## [1.10.1] - 2026-02-11

- Fix imgui random dress button
- Fix for random dress mode breaking if no presets and only custom is favorited.

## [1.10.0] - 2026-01-13

- Add option to save color presets
- Add support for loading lower resolution player textures
- Add initial random dress support for color presets

## [1.9.0] - 2026-01-11

- Add ghost arm slider
- Disable arm glow for Alternate Time
- Zoom during imgui menu
- Dev: move exe to helper mod

## [1.8.0] - 2026-01-07

- Add color slider for dress and hair

## [1.7.1] - 2025-12-19

- Remove excessive logging during sjson hook

## [1.7.0] - 2025-12-15

- Add Alternate Time(replaced with ending young Mel) and DarkSide costume for Rivals Typhon.
- Replace young Mel portrait with the ending one for Alternate Time

## [1.6.1] - 2025-12-15

- Update Dress menu background

## [1.6.0] - 2025-12-06

- Updates to Alternate Time by @Aunuch
- Basic support for adding dresses through other mods

## [1.5.0] - 2025-12-04

- Add option to favorite dress for randomization.
- Add a preview window for Mel.

## [1.4.0] - 2025-12-01

- Add upgrade menu portrait
- Update dialogue portraits for Lavender, Moonlight and Fuchsia

## [1.3.0] - 2025-11-29

- Add option to randomize dress at run start

## [1.2.1] - 2025-11-27

- Add Murderrrrr skin by burn

## [1.2.0] - 2025-11-27

- Add portraits based on Arachne dresses by punishedmat

## [1.1.2] - 2025-11-25

- bugfix

## [1.1.1] - 2025-11-24

- bugfix

## [1.1.0] - 2025-11-24

- Add Alternate Time skin by burn

## [1.0.2] - 2025-11-24

- Readme changes

## [1.0.1] - 2025-11-24

## [1.0.0] - 2025-11-24

- PonyMenu integration
- minor bug fixes

## [0.0.2] - 2025-11-22

### Added

- Nightmare form now available.

### Fixed

- Skin now instantly changes on menu selection.
- Handle Hecate/Chronos transform curse.

## [0.0.1] - 2025-11-22

### Added

- First version of the mod!

[unreleased]: https://github.com/adi1998/MelSkin/compare/1.27.1...HEAD
[1.27.1]: https://github.com/adi1998/MelSkin/compare/1.27.0...1.27.1
[1.27.0]: https://github.com/adi1998/MelSkin/compare/1.26.1...1.27.0
[1.26.1]: https://github.com/adi1998/MelSkin/compare/1.26.0...1.26.1
[1.26.0]: https://github.com/adi1998/MelSkin/compare/1.25.0...1.26.0
[1.25.0]: https://github.com/adi1998/MelSkin/compare/1.24.0...1.25.0
[1.24.0]: https://github.com/adi1998/MelSkin/compare/1.23.0...1.24.0
[1.23.0]: https://github.com/adi1998/MelSkin/compare/1.22.1...1.23.0
[1.22.1]: https://github.com/adi1998/MelSkin/compare/1.22.0...1.22.1
[1.22.0]: https://github.com/adi1998/MelSkin/compare/1.21.1...1.22.0
[1.21.1]: https://github.com/adi1998/MelSkin/compare/1.19.1...1.21.1
[1.19.1]: https://github.com/adi1998/MelSkin/compare/1.19.0...1.19.1
[1.19.0]: https://github.com/adi1998/MelSkin/compare/1.18.4...1.19.0
[1.18.4]: https://github.com/adi1998/MelSkin/compare/1.18.3...1.18.4
[1.18.3]: https://github.com/adi1998/MelSkin/compare/1.18.2...1.18.3
[1.18.2]: https://github.com/adi1998/MelSkin/compare/1.18.1...1.18.2
[1.18.1]: https://github.com/adi1998/MelSkin/compare/1.18.0...1.18.1
[1.18.0]: https://github.com/adi1998/MelSkin/compare/1.17.0...1.18.0
[1.17.0]: https://github.com/adi1998/MelSkin/compare/1.16.2...1.17.0
[1.16.2]: https://github.com/adi1998/MelSkin/compare/1.16.1...1.16.2
[1.16.1]: https://github.com/adi1998/MelSkin/compare/1.16.0...1.16.1
[1.16.0]: https://github.com/adi1998/MelSkin/compare/1.15.2...1.16.0
[1.15.2]: https://github.com/adi1998/MelSkin/compare/1.15.1...1.15.2
[1.15.1]: https://github.com/adi1998/MelSkin/compare/1.15.0...1.15.1
[1.15.0]: https://github.com/adi1998/MelSkin/compare/1.14.0...1.15.0
[1.14.0]: https://github.com/adi1998/MelSkin/compare/1.13.0...1.14.0
[1.13.0]: https://github.com/adi1998/MelSkin/compare/1.12.0...1.13.0
[1.12.0]: https://github.com/adi1998/MelSkin/compare/1.11.0...1.12.0
[1.11.0]: https://github.com/adi1998/MelSkin/compare/1.10.1...1.11.0
[1.10.1]: https://github.com/adi1998/MelSkin/compare/1.10.0...1.10.1
[1.10.0]: https://github.com/adi1998/MelSkin/compare/1.9.0...1.10.0
[1.9.0]: https://github.com/adi1998/MelSkin/compare/1.8.0...1.9.0
[1.8.0]: https://github.com/adi1998/MelSkin/compare/1.7.1...1.8.0
[1.7.1]: https://github.com/adi1998/MelSkin/compare/1.7.0...1.7.1
[1.7.0]: https://github.com/adi1998/MelSkin/compare/1.6.1...1.7.0
[1.6.1]: https://github.com/adi1998/MelSkin/compare/1.6.0...1.6.1
[1.6.0]: https://github.com/adi1998/MelSkin/compare/1.5.0...1.6.0
[1.5.0]: https://github.com/adi1998/MelSkin/compare/1.4.0...1.5.0
[1.4.0]: https://github.com/adi1998/MelSkin/compare/1.3.0...1.4.0
[1.3.0]: https://github.com/adi1998/MelSkin/compare/1.2.1...1.3.0
[1.2.1]: https://github.com/adi1998/MelSkin/compare/1.2.0...1.2.1
[1.2.0]: https://github.com/adi1998/MelSkin/compare/1.1.2...1.2.0
[1.1.2]: https://github.com/adi1998/MelSkin/compare/1.1.1...1.1.2
[1.1.1]: https://github.com/adi1998/MelSkin/compare/1.1.0...1.1.1
[1.1.0]: https://github.com/adi1998/MelSkin/compare/1.0.2...1.1.0
[1.0.2]: https://github.com/adi1998/MelSkin/compare/1.0.1...1.0.2
[1.0.1]: https://github.com/adi1998/MelSkin/compare/1.0.0...1.0.1
[1.0.0]: https://github.com/adi1998/MelSkin/compare/0.0.2...1.0.0
[0.0.2]: https://github.com/adi1998/MelSkin/compare/0.0.1...0.0.2
[0.0.1]: https://github.com/adi1998/MelSkin/compare/40deceeada54388fcc88293dc03050e2886d5ad9...0.0.1
