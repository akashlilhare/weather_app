# Submission

## Completed

- Current weather
- City search
- 5-day forecast
- Offline cache
- Loading & error states
- Provider state management
- Repository pattern

## Architecture

Provider → Repository → Services → OpenWeather API

## Offline Handling

Last successful weather data is cached using SharedPreferences and shown when offline.

## Checks

- ✅ flutter pub get
- ✅ flutter analyze
- ✅ flutter test

## Future Improvements

- Search suggestions
- Dark mode
- Unit conversion
- Widget tests