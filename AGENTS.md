# World Clock Mini

Smart wearable (HarmonyOS watch) world clock. The main page shows the local time (updated every second) in an `ArcList` header and the saved cities below it, each with its current time and a day/hour offset label such as "Today +6HRS"; swipe a city to reveal a delete button. An `ArcButton` opens the add page: an `ArcList` of 43 built-in cities with an `ArcAlphabetIndexer` for jumping by first letter. Saved cities live in a relational store; times come from `Intl.DateTimeFormat` with the city's IANA time zone. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, `Navigation` with a `navDestination` builder; custom `AbilityStage` (`MyAbilityStage`) |
| SDK | HarmonyOS 5.1.0(18), target and compatible (`build-profile.json5`) |
| Kits | ArkData (`relationalStore`), ArkUI (`ArcList`, `ArcButton`, `ArcAlphabetIndexer`), Ability Kit, Basic Services Kit |
| Permissions | None |
| Tested on | Huawei Watch 5 (README) |
| Bundle | `com.hmosdemos.wearable.world_clock_mini` |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/myabilitystage/MyAbilityStage.ets` | Builds `MainRegistry` with the application context on create, destroys it on destroy |
| `entry/src/main/ets/di/MainRegistry.ets` | Registers `AppDatabase` -> `AppDatabaseImpl` with `@Register` |
| `entry/src/main/ets/registry/ServiceRegistry.ts` | Small DI container: `@Register`, `@Resolve` decorators, lazy singletons |
| `entry/src/main/ets/database/RDBBuilder.ets` | Opens the RDB store (`SecurityLevel.S1`), runs the create query when `version === 0` |
| `entry/src/main/ets/database/tables/ClocksTable.ets` | `Clocks` table: `id`, `name`, `country`, `timezone` |
| `entry/src/main/ets/database/AppDatabaseImpl.ets` | `my_world_clocks.db`: insert, list, delete, query by time zone |
| `entry/src/main/ets/pages/Index.ets` | `@Entry`: `Navigation` host, pushes `MyWorldClocksPage` |
| `entry/src/main/ets/pages/MyWorldClocksPage.ets` | Saved cities, 1 s clock timer, swipe-to-delete |
| `entry/src/main/ets/pages/AddClockPage.ets` | City picker with alphabet indexer; pops with `{ result: true }` after insert |
| `entry/src/main/ets/model/CityClocksData.ets` | Static city lists per region, `ALL_CITIES`, `CITY_ALPHABETS` |
| `entry/src/main/ets/utils/Utils.ets` | `getCityTime`, `getTimeDifferenceLabel` on top of `Intl` |
| `entry/src/main/ets/viewmodel/` | `MyClocksViewModel`, `AddCityViewModel` (resolve `AppDatabase`), `ClocksDataSource` for `LazyForEach` |

## Data model

- `insertClock` skips a city whose time zone is already saved, so two cities in the same zone cannot both be added.
- Schema changes need a migration in `RDBBuilder.build`: the create query only runs on a fresh store (`version === 0`).
- `getCityTime` normalizes an hour of `24` to `00`; keep that when changing the formatter.
- `MyWorldClocksPage` clears its `setInterval` in `aboutToDisappear`; keep timers paired.

## Build and run

1. Open the repository root in DevEco Studio 5.1 or later and let it sync.
2. Signing: `signingConfigs` in `build-profile.json5` is empty. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default` with the DevEco command line tools.
4. Run on a watch or the wearable emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Get services through `@Resolve(...)` from the registry; register new ones in `MainRegistry`.
- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
