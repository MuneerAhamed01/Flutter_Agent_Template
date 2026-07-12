# echo_app

Flutter and Flame application shell for ECHO.

## Rules

- No domain/business rules in widgets or Flame components
- Import core via `package:echo_core/echo_core.dart`
- Game loop code lives under `lib/game/`
- Flutter shell and future overlays live under `lib/app/`

## Structure

```
lib/
├── main.dart              # ProviderScope entry
├── app/                   # Flutter shell (MaterialApp, GameWidget)
└── game/                  # Flame game (EchoGame, bootstrap, assets, camera, world, entities, input)
    ├── echo_game.dart
    ├── game_providers.dart
    ├── bootstrap/         # Startup task pipeline
    ├── assets/            # Asset loading infrastructure
    ├── camera/            # Camera factory, follow config, dead-zone behavior
    ├── viewport/          # Virtual resolution constants
    ├── world/             # EchoWorld, layers, initializer
    ├── entities/          # EchoEntity base, visuals, hitbox, player
    ├── input/             # InputRouter, InputIntent
    ├── level/             # Level loader, builder, session, lifecycle
    ├── player/            # Player controller, collision, animation
    └── puzzle/            # Puzzle builder, interaction, debug, components

assets/
├── images/
│   └── player/placeholder.png
├── audio/
└── levels/
```

## Key Files

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/app/echo_application.dart` | Hosts `GameWidget` |
| `lib/game/echo_game.dart` | Root `FlameGame<EchoWorld>` with bootstrap + collision detection |
| `lib/game/input/input_router.dart` | Keyboard/drag → normalized `InputIntent` |
| `lib/game/entities/components/player_movement_component.dart` | Applies input to entity position |
| `lib/game/entities/components/entity_hitbox.dart` | Passive hitbox for future collision |
| `lib/game/camera/echo_camera_controller.dart` | Dead-zone camera follow |
| `lib/game/world/echo_world.dart` | Layered runtime world container |
| `lib/game/entities/player/placeholder_player.dart` | Composed player entity |

## Commands

```bash
melos run test:app
cd packages/echo_app && fvm flutter run
```
