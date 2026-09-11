# Weather Cycle

Weather Cycle is a cross-platform Flutter weather application that turns location-based forecast data into a clear, calm and useful daily experience. It combines current conditions, a 24-hour forecast, a daily forecast, weather context, maps and offline fallback in one focused interface.

<p align="center">
  <img src="https://github.com/Muhammadjj/Sky_track/blob/master/images/iPhone%2015%20Mockup%2C%20Perspective.png" alt="Weather Cycle current weather screen" width="300" height="400"/>
  <img src="https://github.com/Muhammadjj/Sky_track/blob/master/images/iPhone%2015%20Pro%20Max%2C%20Hourly%20Weather.png" alt="Weather Cycle hourly weather screen" width="250" height="400"/>
  <img src="https://github.com/Muhammadjj/Sky_track/blob/master/images/weather_multiple.png" alt="Weather Cycle weather overview screens" width="250" height="400"/>
</p>

## Table of Contents

- [Product Requirement](#product-requirement)
- [Project Goals](#project-goals)
- [Feature Scope](#feature-scope)
- [Technical Architecture](#technical-architecture)
- [Data and API Flow](#data-and-api-flow)
- [Frontend Specification](#frontend-specification)
- [Security and Access](#security-and-access)
- [Getting Started](#getting-started)
- [Configuration](#configuration)
- [Quality and Testing](#quality-and-testing)
- [Project Structure](#project-structure)
- [Roadmap](#roadmap)

## Product Requirement

### Product vision

Provide reliable, location-aware weather information with enough detail to plan the next hour, today and the next several days, without making the user interpret a complicated dashboard.

### Target users

- People who need a fast local weather check before leaving home.
- Travelers who need weather information while connectivity is unstable.
- Users who prefer a visual, low-friction forecast rather than dense weather tables.

### Core user journeys

1. A first-time user opens the app, understands the product through onboarding and continues to the weather experience.
2. A returning user opens the app and goes directly to the location-based forecast.
3. A user grants location access and sees current conditions for the detected place.
4. A user reviews hourly conditions, daily forecast details and weather-related news.
5. A user loses connectivity and can still view the most recently cached weather response.
6. A user can understand why location access cannot be completed and open the relevant device settings.

### Functional requirements

- Show the current temperature, weather condition, location and relevant weather details.
- Fetch hourly forecast information for the current location.
- Fetch daily forecast information and show upcoming weather trends.
- Request location permission and handle denied, permanently denied and disabled-service states.
- Display a Google Map view associated with the weather location.
- Cache current, hourly and daily forecast responses locally.
- Show cached data when a network request fails and cached data is available.
- Show loading, empty, error, permission and offline states clearly.
- Present weather-related headlines using NewsAPI when a valid key is configured.
- Remember onboarding completion so returning users do not repeat the introduction.

### Non-functional requirements

- Support Android, iOS and other Flutter targets where platform configuration is available.
- Keep the primary weather experience readable at different screen sizes.
- Avoid exposing credentials in source control or user-facing logs.
- Keep network failures recoverable and communicate them in a user-friendly way.
- Record fatal framework and asynchronous errors through Firebase Crashlytics.

## Project Goals

- Make weather information understandable within a few seconds.
- Prioritize location-aware, real-time data while preserving the last successful result offline.
- Create a maintainable feature-based Flutter codebase.
- Keep onboarding, navigation, animation and error states consistent across the app.
- Give users practical context, including sunrise, sunset, humidity, wind, UV and precipitation information where available.

## Feature Scope

### Implemented

- First-launch weather onboarding with persistent completion state.
- Current weather screen.
- Hourly forecast screen with temperature, humidity, weather code and day/night context.
- Daily forecast screen with high/low temperatures and extended weather details.
- Location detection using device latitude and longitude.
- Permission and location-service recovery states.
- Google Maps Flutter integration and custom map styling asset.
- Open-Meteo forecast integration.
- NewsAPI top-headlines integration filtered around weather.
- Hive persistence for current, hourly and daily weather responses.
- Connectivity-aware fallback handling.
- Lottie loading, location and weather state animations.
- Responsive layout support with `flutter_screenutil` and adaptable text.
- Firebase initialization, Analytics dependency and Crashlytics error reporting setup.
- Screen wake lock while using the application.

### Planned or platform-dependent

- Push notification and local notification delivery are scaffolded but currently disabled in the source configuration.
- Firebase Cloud Messaging background handling is prepared but not enabled.
- User accounts, saved cities and weather alerts are outside the current product scope.

## Technical Architecture

The project follows a feature-first MVVM-inspired architecture. Flutter BLoC/Cubit handles presentation state, repositories coordinate data access, and shared core services provide networking, dependency injection, navigation, location, caching and error handling.

```text
Flutter UI
  |
  +-- Screens and reusable widgets
  |
  +-- Bloc / Cubit presentation state
  |
  +-- Repository contracts
       |
       +-- Remote data: Dio -> Open-Meteo / NewsAPI
       +-- Local data: Hive -> cached weather responses
       +-- Device services: Geolocator / Google Maps
```

### Main architectural responsibilities

- **Presentation:** screens, widgets, BLoCs and Cubits render state and user actions.
- **Domain boundary:** repository interfaces keep feature code independent from concrete data sources.
- **Data:** models translate API payloads; repository implementations fetch and cache data.
- **Core:** networking, endpoint definitions, dependency injection, navigation, permissions, connectivity and shared UI utilities.
- **Initialization:** Hive adapters/boxes, Firebase, Crashlytics, dotenv, wake lock and service registration are initialized before `runApp`.

### State management

- `WeatherBloc` controls onboarding weather state.
- `NavigationBloc` controls landing navigation state.
- `LocationBloc` handles permission, service and location events.
- `HomeCubit` manages current weather.
- `HourlyForecastCubit` manages hourly forecast and weather news.
- `DailyForCastCubit` manages daily forecast.

## Data and API Flow

### Open-Meteo

- Base URL: `https://api.open-meteo.com/v1`
- Endpoint: `/forecast`
- Inputs: latitude, longitude and automatically detected timezone.
- Hourly data: temperature, relative humidity, weather code and day/night flag.
- Daily data: maximum/minimum temperature, apparent temperature, sunrise, sunset, daylight, sunshine, UV index, rain and maximum wind speed.

```bash
dart run build_runner build --delete-conflicting-outputs
```

Run static analysis and tests:

```bash
flutter analyze
flutter test
```

## Configuration

1. Create `assets/dotenv/.env` and add `NEWS_API_KEY`.
2. Add the Google Maps key using the platform-specific setup required by `google_maps_flutter`.
3. Keep all local configuration and signing files out of Git.
4. Confirm the Firebase project configuration matches the target application identifiers.
5. Run the app on a device or emulator with location services available.

## Quality and Testing

The project includes Flutter test tooling and uses `flutter_lints` and `very_good_analysis` for static quality checks. Before a release, verify:

- First launch and returning-user onboarding behavior.
- Location permission granted, denied and permanently denied states.
- Location services disabled and re-enabled states.
- Successful current, hourly and daily API responses.
- API failure with cached Hive data available.
- API failure with no cached data available.
- Offline/online connectivity transitions.
- NewsAPI missing-key and error behavior.
- Google Maps key and platform configuration.
- Android and iOS responsive layouts.
- Crashlytics reporting without sensitive values.

## Project Structure

```text
lib/
  app/                         App shell, providers and permission widgets
  core/                        Networking, DI, navigation, helpers and shared UI
  feature/
    Home/                      Current weather feature
    Hourly_forecast/           Hourly forecast and news feature
    daily_forCast/             Daily forecast feature
    Landing/                   Navigation and bottom-level screen composition
    On_Boarding_Weather/       First-launch onboarding feature
  firebase_options.dart        Firebase platform configuration
  main.dart                    Application entry point
assets/
  dotenv/                      Local environment file location
  images/                      Weather and onboarding assets
  lottie/                      Loading and state animations
  map/                         Google Map styling
android/ ios/ web/ linux/ macos/ Platform projects and configuration
test/                          Flutter tests
```

## Roadmap

- Add automated unit, repository and widget coverage for the core weather journeys.
- Add saved locations and city search.
- Enable opt-in weather alerts through a secure backend or Firebase Cloud Messaging.
- Add accessibility review, localization and user-facing privacy controls.
- Add CI checks for formatting, analysis, tests and secret scanning.

## Credits and References

- [Flutter](https://flutter.dev/)
- [Open-Meteo](https://open-meteo.com/)
- [Open-Meteo API documentation](https://open-meteo.com/en/docs)
- [NewsAPI](https://newsapi.org/)
- [Google Cloud Console](https://console.cloud.google.com/)
- [Google Maps Flutter](https://pub.dev/packages/google_maps_flutter)

## License

No license has been declared for this repository yet. Add a license file before publishing or accepting reuse terms. Until then, all rights are reserved by the repository owner.

