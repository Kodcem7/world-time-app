# World Time App

A Flutter app that shows the current time in cities around the world. I built it while learning Flutter.

## Features
- Loading screen while the time is fetched
- Gets the current local time for a city from [WorldTimeAPI](https://worldtimeapi.org/), with [TimeAPI.io](https://timeapi.io/) as a backup
- Home screen shows the city, its flag and the local time, with a day or night background depending on the hour there
- "Choose a Location" screen to switch between cities: London, Berlin, Athens, Istanbul, Cairo, Nairobi, Chicago, New York, Seoul, Jakarta

## Tech
- Flutter / Dart
- `http` for API requests, `intl` for time formatting
- Named routes for navigation (`/`, `/home`, `/location`), passing data back with `Navigator.pop`
- Flag images loaded from [flagcdn.com](https://flagcdn.com)

## Project structure
```
lib/
├── main.dart                  # App entry point and routes
├── Pages/
│   ├── loading.dart           # Fetches the starting city's time, then opens Home
│   ├── home.dart              # Shows city, flag and time
│   └── choose_location.dart   # City list; picking one fetches its time
└── services/
    └── world_time.dart        # WorldTime class, calls the time APIs
```

## Run
```bash
flutter pub get
flutter run
```
Needs an internet connection.
