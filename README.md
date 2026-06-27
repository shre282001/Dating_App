# Dating App — Flutter

A dating app built in Flutter with Clean Architecture + MVVM + BLoC.

## Screens

| Screen | Description |
|--------|-------------|
| **Home** | Tinder-style swipeable profile cards with real API data |
| **Profile Detail** | Scrollable profile with basics, dating goal, compliment sheet |
| **Compliment Ideas** | Category-filtered compliment suggestions |
| **Admirers** | Tabbed grid of likes/matches |
| **Chat** | Match circles + conversation list with progress bars |
| **Notifications** | Rich notification feed |
| **Date Now** | Date plan cards with venue/time/type |

## Tech Stack

- **State Management:** flutter_bloc ^8.x
- **Architecture:** Clean Architecture (data / domain / presentation layers)
- **DI:** get_it
- **Networking:** http
- **Images:** cached_network_image
- **Loading states:** shimmer

## API

The Home screen fetches from:
```
https://randomuser.me/api/?results=20
```

Mapped fields: name, age, city, profile photo, gender. Synthetic fields (match %, occupation, height, relationship goal, distance) are generated locally for a realistic feel.

## Folder Structure

```
lib/
├── core/
│   └── theme/          # AppColors, AppTextStyles, AppTheme
├── data/
│   ├── datasources/    # UserRemoteDatasource (HTTP)
│   ├── models/         # UserModel (fromJson)
│   └── repositories/   # UserRepositoryImpl
├── domain/
│   ├── entities/       # UserEntity
│   └── usecases/       # GetUsersUseCase
├── presentation/
│   ├── blocs/          # HomeBloc (events / states)
│   ├── screens/        # One folder per screen
│   └── widgets/        # Reusable widgets
├── injection_container.dart
└── main.dart
```

## Running

```bash
flutter pub get
flutter run
```

## Building APK

```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

## Features

- ✅ Pull-to-refresh on Home
- ✅ Loading state (Shimmer)
- ✅ Error state with retry
- ✅ Swipe gesture on cards
- ✅ Bottom sheet for compliment
- ✅ Modal navigation to compliment ideas
- ✅ All 5 tabs navigate correctly
- ✅ API data drives all dynamic content on Home
