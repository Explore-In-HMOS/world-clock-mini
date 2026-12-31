> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/world-clock-mini/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# World Clock Mini

**World Clock Mini** is a lightweight HarmonyOS watch application that helps users track time across multiple cities
worldwide.
It displays the current local time and timezone difference ***(e.g., Today +6HRS, Yesterday -13HRS)*** for each saved
city using real-time data from the system’s `Intl` API.
Users can easily view their relative time differences at a glance, and stay aware of what
time it is anywhere in the world — all through a minimal, fast, and intuitive interface designed for wearables.

# Preview

<div>
  <img src="./screenshots/preview_1.png" width="24%">
  <img src="./screenshots/preview_2.png" width="24%">
  <img src="./screenshots/preview_3.png" width="24%">
</div>

# Use Cases

- Quickly check the time in multiple cities at a glance.
- Plan calls or meetings across different timezones.
- Track family, friends, or teams located abroad.
- Prepare for travel by seeing time differences instantly.
- Monitor whether a city is in Yesterday, Today, or Tomorrow relative to your location.

# Technology

## Stack

- **Languages**: ArkTS, Typescript
- **Frameworks**: HarmonyOS SDK 5.1.0(18)
- **Tools**: DevEco Studio Version 5.1.0.828
- **Libraries**:
    - `@kit.ArkUI`
    - `@kit.AbilityKit`
    - `@kit.ArkData`
    - `@kit.BasicServicesKit`
    - `@kit.PerformanceAnalysisKit`

## Persisting RDB Store Data (ArkData)

This project uses **relational database (RDB) store** (@kit.ArkData) with CRUD, and predicates for managing cities.

- **Inserting** – Adds city's clock to `Clocks` table as favorite clock.
- **Deleting** – Deletes (removing a city clock from `Clocks` table).
- **Predicates** – RdbPredicates and query used for filters.

Example files:

- `src/main/ets/database/RDBBuilder.ets` – RDB builder, builds the database + initial RDB creation
- `src/main/ets/database/AppDatabase.ets` – CRUD, managing city clocks functions
- `src/main/ets/database/tables/` – RDB Tables, creation queries + table columns

## Dependency Injection (Registry-Based)

This project includes a lightweight, custom **Dependency Injection (DI)** system, implemented with decorators and a
central service registry.

- Services are registered in `MainRegistry.ets` using `@Register()` decorators
- Classes can `@Resolve()` dependencies without manually wiring them
- Lazy and singleton services are supported via internal `ServiceRegistry.ts`

Example files:

- `src/main/ets/di/MainRegistry.ets` – Application-level service registration uses `@Register` to register a service.
- `src/main/ets/registry/Injectable.ts` – `Injectable` Interface, used to mark any class that will be injected later.
- `src/main/ets/registry/ServiceRegistry.ts` – Core service container, also has `@Register`, `@Resolve` decorators.

This allows separation of concerns and improved testability for components like:

- `AppDatabase` with it's implementation class `AppDatabaseImpl`
- ViewModels and utilities

# Directory Structure

```
├── entry/src/main/ets/
│   ├──components/                      // Reusable UI components
│   ├──constants/                       // Constants like sizes
│   ├──database/
│   │  ├──tables/                        
│   │  │  ├──ClocksTable.ets            // World Clocks  table schema, indexes and columns
│   │  │  └──RDBTable.ets               // Common table interface for create + indexes + columns
│   │  ├──AppDatabase.ets               // Database abstraction (methods for CRUD + queries)
│   │  ├──AppDatabaseImpl.ets           // Implementation of AppDatabase using RDB APIs
│   │  └──RDBBuilder.ets                // Builder utility to open DB, build tables
│   ├──di/                              // DI container and main registry
│   ├──entryability/
│   │  └──EntryAbility.ets              // Main entry point ability
│   ├──entrybackupability/
│   │  └──EntryBackupAbility.ets        // Backup entry ability
│   ├──model/                           // Data models (CityClocksData, SavedClock, StaticCityClock)
│   ├──myabilitystage/
│   │  └──MyAbilityStage.ets            // Custom AbilityStage for config setup
│   ├──pages/
│   │  ├──AddClockPage.ets              // UI for adding new City's clock
│   │  ├──Index.ets                     // App start page / navigation root
│   │  └──MyWorldClocksPage.ets         // UI listing all added/saved Cities
│   ├──registry/                        // Decorators and DI service registry
│   ├──utils/
│   │  ├──Logger.ets                    // Logging utility
│   │  └──Utils.ets                     // City & time helper functions based on `Intl` date. 
│   └──viewmodel/
│      ├──AddCityViewModel.ets          // Handles state & logic for adding new City's clock
│      ├──ClocksDataSource.ets          // Data source feeding ViewModel with prepared arrays (refresh, delete, add) data
│      └──MyClocksViewModel.ets         // Handles Cities list
```

# Constraints and Restrictions

## Supported Devices

- Huawei Watch 5

# License

**World Clock Mini** is distributed under the terms of the MIT License.
See the [license](/LICENSE) for more information.