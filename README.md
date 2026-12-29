# X-Cam 2026 (Arma 3 2.22 Overhaul)

A standalone, zero-dependency 2026 modernization of Silola's classic **X-Cam v1.05** 3D object placement and terrain building tool, fully restored and upgraded for **Arma 3 2.22 (64-bit)**.

Original X-Cam created by **Silola**.

## What Was Broken in Legacy X-Cam (v1.05) and Fixed Here

1. **Dead 32-bit `@inidbi` (`iniDB.dll`) Replaced with Native Arma 3 2.22 Storage**
   - Legacy X-Cam depended on `@inidbi` (32-bit DLL, dead since Arma 3 moved to 64-bit in 1.68).
   - Replaced with `data\xCam_Storage.sqf`: a drop-in `HashMap` + `profileNamespace` (`XCAM_2026_DB`) storage engine implementing `iniDB_exists`, `iniDB_read`, `iniDB_write`, `iniDB_deletesection`, `iniDB_delete`, and `inidb_errno` with debounced persistence and automatic first-run database initialization.
2. **Dead 32-bit `make_file.dll` / `debug_console.dll` Replaced with Zero-DLL Smart Exporter**
   - Rewrote `data\KK_fnc_makeFile.sqf` and `data\Scripts\xCam_Scene_Save.sqf` to use array-buffered output, automatically copying exports to the Windows clipboard (`Ctrl+V`) and archiving the last 8 exports in `profileNamespace` (`XCAM_2026_EXPORTS`), while still supporting an optional 64-bit `make_file_x64.dll` if present.
   - Eliminates the infinite `"Output Error"` popup loop.
3. **Singleplayer and Eden Preview Startup Crash Fixed**
   - Fixed `xCam_Init_Process.sqf` failing when `getPlayerUID player` returned `""` or `"_SP_PLAYER_"` in Singleplayer / Eden preview by sanitizing UIDs and using `missionNamespace setVariable` instead of `call compile format`.
   - Fixed `xCam_Start_UI.sqf` `BIS_DeathBlur` undefined-variable error and modernized UI control scanning and brush arrow spawning.
   - Added `CfgFunctions` `postInit` auto-initialization so X-Cam is automatically available via `"Start X-Cam 2026"` scroll action in any mission without manually placing the legacy `xCam_Init` logic unit (classic `xCam_Source_Intern` logic placement remains supported; set `xCam_DisableAutoInit = true;` in a mission to opt out).
4. **Modernized Object Library Scanner (`xCam_Save_Library.sqf`)**
   - Rewritten with local `HashMap` indexing (no global `call compile format` namespace leaks).
   - Reads modern Eden `CfgEditorSubcategories` and `CfgEditorCategories` with fallback to legacy `CfgVehicleClasses` so Apex, DLC, Creator DLC, and modern mod props appear properly.
   - Case-insensitive `simulation` matching (`house`, `thingx`, `carx`, `helicopterx`, `airplanex`, `shipx`, etc.) and bounds-checked icon extension resolution.
5. **Live 3D Object Scaling, Pitch/Bank, Exact Placement, and Tight Bounding Boxes**
   - `xCam_Set_Scaling.sqf` and `xCam_Load_Project.sqf` now apply Arma 3's native `setObjectScale` live in 3D.
   - `xCam_Set_PitchBank.sqf` and `xCam_Load_Project.sqf` now apply `BIS_fnc_setPitchBank` live in 3D.
   - Project loading now uses `"CAN_COLLIDE"` so objects keep exact elevations on roofs, piers, and interiors.
   - Upgraded 34 wireframe/selection/scatter scripts (537 calls) from `boundingBox` to `boundingBoxReal`.
6. **Modernized Exporters (Eden 3DEN v54 and Arma 3 2.22 SQF)**
   - `xCam_Create_Mission.sqf` exports native Eden 3DEN `version=54` `mission.sqm` with `Entities`, `PositionInfo` (`position[]` + radian `angles[]`), `Attributes` (`disableSimulation`, `setObjectScale`, `BIS_fnc_setPitchBank`, custom init), and auto-detected `addons[]` via `configSourceAddonList`.
   - `xCam_Create_Script.sqf` exports clean Arma 3 2.22 SQF with literal coordinate arrays, zero per-object `call compile`, `enableSimulationGlobal false`, `setObjectScale`, and `BIS_fnc_setPitchBank`.
7. **Config and Typography Cleanup**
   - Updated `config.cpp` (`requiredVersion = 2.22`, string `author`, valid `soundPush[] = {"", 0.2, 1}`, and `CfgFunctions` `postInit`).
   - Replaced thin `PuristaLight` UI fonts with crisp `RobotoCondensed` across `config.cpp`, `xcam_defines.hpp`, `xcam_dialog.hpp`, and `xCam_Get_Fonts.sqf`, with bounds-checked font lookup in `xCam_Load_Color.sqf`.

## Quick Start

1. Load `@XCam_2026` in Arma 3 Launcher (no `@inidbi` or external DLLs required).
2. Open any terrain in Eden 3DEN Editor, place a player unit, and click **Play Scenario**.
3. Use the scroll-wheel action **Start X-Cam 2026**.
4. Export projects to **Eden v54 (`mission.sqm`)**, **Arma 3 2.22 SQF**, or **Terrain Builder (`.txt`)** - exports copy straight to your clipboard ready to paste (`Ctrl+V`).
