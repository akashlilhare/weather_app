# Weather App

A Flutter weather application that displays the current weather and a 5-day forecast using the OpenWeather API.

## Features

- Current weather
- City search
- 5-day forecast
- Offline cache
- Loading & error handling
- Responsive UI
- Provider state management

## API

- OpenWeather Current Weather API
- OpenWeather 5-Day Forecast API

## Tech Stack

- Flutter
- Provider
- Dio
- SharedPreferences
- flutter_dotenv
- cached_network_image

## Setup

```bash
flutter pub get
```

Create a `.env` file:

```env
WEATHER_API_KEY=YOUR_API_KEY
```

Run:

```bash
flutter run
```

## Assumptions

- Forecast is summarized into daily forecasts.
- Only the last successful weather data is cached.



## Screenshots

| Home                               | Search                                |
|------------------------------------|---------------------------------------|
| ![Home](assets/screenshots/ss1.png) | ![Search](assets/screenshots/ss2.png) |


## Limitations

- 5-day forecast only (OpenWeather free API)
- Single cached city