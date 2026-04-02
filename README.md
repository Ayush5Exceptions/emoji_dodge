# Emoji Dodge

Emoji Dodge is a quick mobile arcade game built with Flutter.

You control a player at the bottom of the screen and dodge random falling emojis for as long as possible.  
You earn **1 point every 2 seconds**.  
If any falling emoji collides with the player, the run ends with **Game Over**.

## Features

- Home screen with title, game summary, and start button
- Gameplay screen with drag controls
- Continuous falling emoji hazard generation
- Real-time score tracking (`+1 every 2 seconds`)
- Persistent high score with local storage (`GetStorage`)
- Progressive difficulty increase every 30 seconds
- Game-over overlay with restart and back-to-home actions
- Modern animated UI with reusable widgets

## Tech Stack

- Flutter
- Dart
- GetX (state management + navigation)

## Project Structure

```text
lib/
  app/theme/
  core/widgets/
  features/
    home/
      controllers/
      views/
    game/
      controllers/
      models/
      views/
      widgets/
```

## Run the Project

1. Install dependencies:

```bash
flutter pub get
```

2. Run on a connected device or emulator:

```bash
flutter run
```
