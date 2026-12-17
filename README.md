# Weather App (CSC452)

A Flutter weather app with a Node.js backend. Pick a city from the side drawer to see the current weather, today's high and low, a 3-day forecast (7 days with "Show more"), RealFeel, UV index, air quality, humidity, sunrise and sunset.

Course project for CSC452 · Team project · My role: API, frontend, UI/UX design

## Screenshots

| Home | Current weather card |
|---|---|
| ![Home screen](weather_app/screenshots/homescreen.png) | ![Current weather card](weather_app/screenshots/homescreenmaincard.png) |

| My cities | Settings |
|---|---|
| ![Saved cities](weather_app/screenshots/savecities.png) | ![Settings](weather_app/screenshots/settings.png) |
## Features

- Current weather, today's high and low, and a 3-day forecast with a "Show more" button for 7 days
- RealFeel, UV index, air quality, humidity, sunrise and sunset
- City search and a "My cities" list saved to a database
- Settings for °C / °F and extreme weather alerts on or off
- Extreme weather warnings worked out from the forecast
- About page with terms, privacy and a feedback form

## Tech stack

- **App (`weather_app`):** Flutter, Dart, `http`, `shared_preferences`
- **Backend (`weather_backend`):** Node.js, deployed on Vercel
- **Database:** TiDB (saved cities and feedback)
- **Weather data:** [Open-Meteo](https://open-meteo.com/) (no API key needed)

## Project structure

| Folder | What it does |
|---|---|
| `weather_app/` | The Flutter mobile app |
| `weather_backend/` | The backend that stores saved cities and feedback in TiDB (see its own README for setup) |

### Inside the app (`weather_app/lib`)

| File | What it does |
|---|---|
| `main.dart` | Starts the app and picks the weather provider |
| `services/weather_provider.dart` | The interface every weather source implements |
| `services/open_meteo_provider.dart` | Open-Meteo: `http.get` + `json.decode` |
| `services/settings_store.dart` | Saves settings with `shared_preferences` and makes the device id |
| `services/backend_service.dart` | Calls our backend: cities and feedback (`http.get/post/delete`) |
| `services/city_search.dart` | Finds cities by name (Open-Meteo geocoding) |
| `config.dart` | Backend URL |
| `models/` | Location, CurrentWeather, DailyForecast, AirQuality, WeatherReport |
| `data/locations.dart` | Cities in the drawer dropdown |
| `screens/` | Home, Add city, Settings, About, Feedback |
| `widgets/` | Drawer, current weather card, forecast row, detail tile, alert banner |
| `utils/alerts.dart` | Extreme weather warnings worked out from the forecast |
| `utils/weather_codes.dart` | Weather code to label, icon and colour |

## How to run

1. Set up the backend first (see `weather_backend/README`), then put its Vercel URL in `weather_app/lib/config.dart`. Without the backend, the weather and the preset cities still work.
2. Open the `weather_app` folder in Android Studio (or VS Code).
3. Run `flutter pub get`.
4. Start an emulator and press **Run**, or run `flutter run`.

### Testing with the backend on your computer

1. Run `node index.js` inside `weather_backend`.
2. Set `backendUrl` to `http://10.0.2.2:3000` (your computer, as seen from the Android emulator).
3. Android blocks plain http by default, so for this local test add `android:usesCleartextTraffic="true"` to the `<application>` tag in `android/app/src/main/AndroidManifest.xml`. The Vercel URL uses https, so it doesn't need this.

## Adding another weather source

Write a class that implements `WeatherProvider` (for example `WeatherApiProvider` for WeatherAPI.com) and change the one line in `lib/main.dart`. The screens don't change.

## Tests

Run `flutter test`. It checks the Open-Meteo parsing, the alerts, the Home screen, adding and deleting cities, and the feedback form, using sample data.

## Troubleshooting

| Problem | Fix |
|---|---|
| "My cities" or the feedback form doesn't work, but the weather does | The app can't reach the backend. Check that `backendUrl` in `lib/config.dart` is your deployed Vercel URL and that the backend is running. |
| The app can't reach the backend running on your computer | In the Android emulator, `localhost` is the emulator itself, so use `http://10.0.2.2:3000`. Make sure `node index.js` is still running in `weather_backend`. |
| Testing the local backend on a real phone | `10.0.2.2` only works in the emulator. Put the phone on the same Wi-Fi as your computer and use your computer's local IP address (for example `http://192.168.1.20:3000`). |
| "Cleartext HTTP traffic not permitted" error | Android blocks plain `http`. For local tests only, add `android:usesCleartextTraffic="true"` (see [Testing with the backend on your computer](#testing-with-the-backend-on-your-computer)). Remove it again before building a release, because the Vercel URL uses `https`. |
| Missing package errors after cloning or pulling | Run `flutter pub get` inside `weather_app`. |
| `flutter run` says no device was found | Start an emulator in Android Studio first, or plug in a phone with USB debugging turned on. Check with `flutter devices`. |
| City search or the weather shows nothing | Open-Meteo needs an internet connection. Check that the emulator or phone is online. |
| Temperatures show in the wrong unit, or no extreme weather warnings appear | Both are controlled on the **Settings** screen (°C / °F and extreme weather alerts on or off). |


## Credits

Weather data by [Open-Meteo.com](https://open-meteo.com/).
