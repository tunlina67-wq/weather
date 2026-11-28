import '../models/location.dart';
import '../models/weather.dart';

/// One weather data source.
///
/// The app only talks to this interface, so a second source
/// (for example WeatherAPI.com) can be added by writing another class
/// that implements it, without touching the screens.
abstract class WeatherProvider {
  /// Shown in the footer: "Weather data by" plus this name.
  String get name;

  /// Website the footer links to.
  String get websiteUrl;

  /// Web page with this source's forecast for [location].
  /// The detail tiles open it when tapped.
  String forecastPageUrl(Location location);

  /// Web page with this source's air quality for [location].
  String airQualityPageUrl(Location location);

  /// Downloads current weather, a 7-day forecast and air quality.
  Future<WeatherReport> fetchReport(Location location);
}
