/// Weather models shared by every provider.
///
/// Temperatures are always stored in Celsius. The UI converts to
/// Fahrenheit when the user picks it in Settings.
class CurrentWeather {
  final double temperature;
  final double feelsLike; // "RealFeel"
  final int humidity; // %
  final int weatherCode; // WMO code, see utils/weather_codes.dart
  final bool isDay;
  final double uvIndex;

  const CurrentWeather({
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.weatherCode,
    required this.isDay,
    required this.uvIndex,
  });
}

class DailyForecast {
  final DateTime date;
  final int weatherCode;
  final double maxTemp;
  final double minTemp;
  final int rainChance; // %
  final double rainAmount; // mm
  final double uvIndexMax;
  final double windGustMax; // km/h
  final DateTime sunrise;
  final DateTime sunset;

  const DailyForecast({
    required this.date,
    required this.weatherCode,
    required this.maxTemp,
    required this.minTemp,
    required this.rainChance,
    required this.rainAmount,
    required this.uvIndexMax,
    required this.windGustMax,
    required this.sunrise,
    required this.sunset,
  });
}

class AirQuality {
  final int usAqi;
  final double pm25;

  const AirQuality({required this.usAqi, required this.pm25});

  /// US EPA category name for the AQI value.
  String get category {
    if (usAqi <= 50) return 'Good';
    if (usAqi <= 100) return 'Moderate';
    if (usAqi <= 150) return 'Unhealthy for sensitive groups';
    if (usAqi <= 200) return 'Unhealthy';
    if (usAqi <= 300) return 'Very unhealthy';
    return 'Hazardous';
  }
}

/// Everything the Home screen needs for one location.
class WeatherReport {
  final CurrentWeather current;
  final List<DailyForecast> daily; // index 0 is today
  final AirQuality? airQuality; // null if the air-quality call failed
  final List<String> officialAlerts; // empty for providers without alerts

  const WeatherReport({
    required this.current,
    required this.daily,
    this.airQuality,
    this.officialAlerts = const [],
  });

  DailyForecast get today => daily.first;
}
