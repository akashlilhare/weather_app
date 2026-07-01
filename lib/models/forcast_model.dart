
class ForecastModel {
  final DateTime dateTime;
  final double temperature;
  final String condition;
  final String icon;

  const ForecastModel({
    required this.dateTime,
    required this.temperature,
    required this.condition,
    required this.icon,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    return ForecastModel(
      dateTime: DateTime.parse(json['dt_txt']),
      temperature: (json['main']['temp']).toDouble(),
      condition: json['weather'][0]['main'],
      icon: json['weather'][0]['icon'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'dateTime': dateTime.toIso8601String(),
      'temperature': temperature,
      'condition': condition,
      'icon': icon,
    };
  }

  factory ForecastModel.fromCache(Map<String, dynamic> json) {
    return ForecastModel(
      dateTime: DateTime.parse(json['dateTime']),
      temperature: (json['temperature']).toDouble(),
      condition: json['condition'],
      icon: json['icon'],
    );
  }

  String get iconUrl =>
      'https://openweathermap.org/img/wn/$icon@2x.png';
}