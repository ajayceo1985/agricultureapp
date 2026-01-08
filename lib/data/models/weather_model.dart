class WeatherForecast {
  List<ForecastDay> forecastDays;
  TimeZone timeZone;
  String nextPageToken;

  WeatherForecast({
    required this.forecastDays,
    required this.timeZone,
    required this.nextPageToken,
  });

  factory WeatherForecast.fromJson(Map<String, dynamic> json) =>
      WeatherForecast(
        forecastDays: List<ForecastDay>.from(
          json["forecastDays"].map((x) => ForecastDay.fromJson(x)),
        ),
        timeZone: TimeZone.fromJson(json["timeZone"]),
        nextPageToken: json["nextPageToken"],
      );

  Map<String, dynamic> toJson() => {
    "forecastDays": List<dynamic>.from(forecastDays.map((x) => x.toJson())),
    "timeZone": timeZone.toJson(),
    "nextPageToken": nextPageToken,
  };
}

class ForecastDay {
  Interval interval;
  DisplayDate displayDate;
  DayNightForecast daytimeForecast;
  DayNightForecast nighttimeForecast;
  Temperature maxTemperature;
  Temperature minTemperature;
  Temperature feelsLikeMaxTemperature;
  Temperature feelsLikeMinTemperature;
  SunEvents sunEvents;
  MoonEvents moonEvents;
  Temperature maxHeatIndex;

  ForecastDay({
    required this.interval,
    required this.displayDate,
    required this.daytimeForecast,
    required this.nighttimeForecast,
    required this.maxTemperature,
    required this.minTemperature,
    required this.feelsLikeMaxTemperature,
    required this.feelsLikeMinTemperature,
    required this.sunEvents,
    required this.moonEvents,
    required this.maxHeatIndex,
  });

  factory ForecastDay.fromJson(Map<String, dynamic> json) => ForecastDay(
    interval: Interval.fromJson(json["interval"]),
    displayDate: DisplayDate.fromJson(json["displayDate"]),
    daytimeForecast: DayNightForecast.fromJson(json["daytimeForecast"]),
    nighttimeForecast: DayNightForecast.fromJson(json["nighttimeForecast"]),
    maxTemperature: Temperature.fromJson(json["maxTemperature"]),
    minTemperature: Temperature.fromJson(json["minTemperature"]),
    feelsLikeMaxTemperature: Temperature.fromJson(
      json["feelsLikeMaxTemperature"],
    ),
    feelsLikeMinTemperature: Temperature.fromJson(
      json["feelsLikeMinTemperature"],
    ),
    sunEvents: SunEvents.fromJson(json["sunEvents"]),
    moonEvents: MoonEvents.fromJson(json["moonEvents"]),
    maxHeatIndex: Temperature.fromJson(json["maxHeatIndex"]),
  );

  Map<String, dynamic> toJson() => {
    "interval": interval.toJson(),
    "displayDate": displayDate.toJson(),
    "daytimeForecast": daytimeForecast.toJson(),
    "nighttimeForecast": nighttimeForecast.toJson(),
    "maxTemperature": maxTemperature.toJson(),
    "minTemperature": minTemperature.toJson(),
    "feelsLikeMaxTemperature": feelsLikeMaxTemperature.toJson(),
    "feelsLikeMinTemperature": feelsLikeMinTemperature.toJson(),
    "sunEvents": sunEvents.toJson(),
    "moonEvents": moonEvents.toJson(),
    "maxHeatIndex": maxHeatIndex.toJson(),
  };
}

class Interval {
  String startTime;
  String endTime;

  Interval({required this.startTime, required this.endTime});

  factory Interval.fromJson(Map<String, dynamic> json) =>
      Interval(startTime: json["startTime"], endTime: json["endTime"]);

  Map<String, dynamic> toJson() => {"startTime": startTime, "endTime": endTime};
}

class DisplayDate {
  int year;
  int month;
  int day;

  DisplayDate({required this.year, required this.month, required this.day});

  factory DisplayDate.fromJson(Map<String, dynamic> json) =>
      DisplayDate(year: json["year"], month: json["month"], day: json["day"]);

  Map<String, dynamic> toJson() => {"year": year, "month": month, "day": day};
}

class DayNightForecast {
  Interval interval;
  WeatherCondition weatherCondition;
  int relativeHumidity;
  int uvIndex;
  Precipitation precipitation;
  int thunderstormProbability;
  Wind wind;
  int cloudCover;
  IceThickness iceThickness;

  DayNightForecast({
    required this.interval,
    required this.weatherCondition,
    required this.relativeHumidity,
    required this.uvIndex,
    required this.precipitation,
    required this.thunderstormProbability,
    required this.wind,
    required this.cloudCover,
    required this.iceThickness,
  });

  factory DayNightForecast.fromJson(Map<String, dynamic> json) =>
      DayNightForecast(
        interval: Interval.fromJson(json["interval"]),
        weatherCondition: WeatherCondition.fromJson(json["weatherCondition"]),
        relativeHumidity: json["relativeHumidity"],
        uvIndex: json["uvIndex"],
        precipitation: Precipitation.fromJson(json["precipitation"]),
        thunderstormProbability: json["thunderstormProbability"],
        wind: Wind.fromJson(json["wind"]),
        cloudCover: json["cloudCover"],
        iceThickness: IceThickness.fromJson(json["iceThickness"]),
      );

  Map<String, dynamic> toJson() => {
    "interval": interval.toJson(),
    "weatherCondition": weatherCondition.toJson(),
    "relativeHumidity": relativeHumidity,
    "uvIndex": uvIndex,
    "precipitation": precipitation.toJson(),
    "thunderstormProbability": thunderstormProbability,
    "wind": wind.toJson(),
    "cloudCover": cloudCover,
    "iceThickness": iceThickness.toJson(),
  };
}

class WeatherCondition {
  String iconBaseUri;
  Description description;
  String type;

  WeatherCondition({
    required this.iconBaseUri,
    required this.description,
    required this.type,
  });

  factory WeatherCondition.fromJson(Map<String, dynamic> json) =>
      WeatherCondition(
        iconBaseUri: json["iconBaseUri"],
        description: Description.fromJson(json["description"]),
        type: json["type"],
      );

  Map<String, dynamic> toJson() => {
    "iconBaseUri": iconBaseUri,
    "description": description.toJson(),
    "type": type,
  };
}

class Description {
  String text;
  String languageCode;

  Description({required this.text, required this.languageCode});

  factory Description.fromJson(Map<String, dynamic> json) =>
      Description(text: json["text"], languageCode: json["languageCode"]);

  Map<String, dynamic> toJson() => {"text": text, "languageCode": languageCode};
}

class Precipitation {
  Probability probability;
  Qpf snowQpf;
  Qpf qpf;

  Precipitation({
    required this.probability,
    required this.snowQpf,
    required this.qpf,
  });

  factory Precipitation.fromJson(Map<String, dynamic> json) => Precipitation(
    probability: Probability.fromJson(json["probability"]),
    snowQpf: Qpf.fromJson(json["snowQpf"]),
    qpf: Qpf.fromJson(json["qpf"]),
  );

  Map<String, dynamic> toJson() => {
    "probability": probability.toJson(),
    "snowQpf": snowQpf.toJson(),
    "qpf": qpf.toJson(),
  };
}

class Probability {
  int percent;
  String type;

  Probability({required this.percent, required this.type});

  factory Probability.fromJson(Map<String, dynamic> json) =>
      Probability(percent: json["percent"], type: json["type"]);

  Map<String, dynamic> toJson() => {"percent": percent, "type": type};
}

class Qpf {
  double quantity;
  String unit;

  Qpf({required this.quantity, required this.unit});

  factory Qpf.fromJson(Map<String, dynamic> json) =>
      Qpf(quantity: (json["quantity"] as num).toDouble(), unit: json["unit"]);

  Map<String, dynamic> toJson() => {"quantity": quantity, "unit": unit};
}

class Wind {
  Direction direction;
  Speed speed;
  Speed gust;

  Wind({required this.direction, required this.speed, required this.gust});

  factory Wind.fromJson(Map<String, dynamic> json) => Wind(
    direction: Direction.fromJson(json["direction"]),
    speed: Speed.fromJson(json["speed"]),
    gust: Speed.fromJson(json["gust"]),
  );

  Map<String, dynamic> toJson() => {
    "direction": direction.toJson(),
    "speed": speed.toJson(),
    "gust": gust.toJson(),
  };
}

class Direction {
  int degrees;
  String cardinal;

  Direction({required this.degrees, required this.cardinal});

  factory Direction.fromJson(Map<String, dynamic> json) =>
      Direction(degrees: json["degrees"], cardinal: json["cardinal"]);

  Map<String, dynamic> toJson() => {"degrees": degrees, "cardinal": cardinal};
}

class Speed {
  double value;
  String unit;

  Speed({required this.value, required this.unit});

  factory Speed.fromJson(Map<String, dynamic> json) =>
      Speed(value: (json["value"] as num).toDouble(), unit: json["unit"]);

  Map<String, dynamic> toJson() => {"value": value, "unit": unit};
}

class IceThickness {
  double thickness;
  String unit;

  IceThickness({required this.thickness, required this.unit});

  factory IceThickness.fromJson(Map<String, dynamic> json) => IceThickness(
    thickness: (json["thickness"] as num).toDouble(),
    unit: json["unit"],
  );

  Map<String, dynamic> toJson() => {"thickness": thickness, "unit": unit};
}

class Temperature {
  double degrees;
  String unit;

  Temperature({required this.degrees, required this.unit});

  factory Temperature.fromJson(Map<String, dynamic> json) => Temperature(
    degrees: (json["degrees"] as num).toDouble(),
    unit: json["unit"],
  );

  Map<String, dynamic> toJson() => {"degrees": degrees, "unit": unit};
}

class SunEvents {
  String sunriseTime;
  String sunsetTime;

  SunEvents({required this.sunriseTime, required this.sunsetTime});

  factory SunEvents.fromJson(Map<String, dynamic> json) => SunEvents(
    sunriseTime: json["sunriseTime"],
    sunsetTime: json["sunsetTime"],
  );

  Map<String, dynamic> toJson() => {
    "sunriseTime": sunriseTime,
    "sunsetTime": sunsetTime,
  };
}

class MoonEvents {
  String moonPhase;
  List<String>? moonriseTimes;
  List<String>? moonsetTimes;

  MoonEvents({required this.moonPhase, this.moonriseTimes, this.moonsetTimes});

  factory MoonEvents.fromJson(Map<String, dynamic> json) => MoonEvents(
    moonPhase: json["moonPhase"],
    moonriseTimes:
        json["moonriseTimes"] != null
            ? List<String>.from(json["moonriseTimes"])
            : null,
    moonsetTimes:
        json["moonsetTimes"] != null
            ? List<String>.from(json["moonsetTimes"])
            : null,
  );

  Map<String, dynamic> toJson() => {
    "moonPhase": moonPhase,
    "moonriseTimes":
        moonriseTimes != null ? List<dynamic>.from(moonriseTimes!) : null,
    "moonsetTimes":
        moonsetTimes != null ? List<dynamic>.from(moonsetTimes!) : null,
  };
}

class TimeZone {
  String id;

  TimeZone({required this.id});

  factory TimeZone.fromJson(Map<String, dynamic> json) =>
      TimeZone(id: json["id"]);

  Map<String, dynamic> toJson() => {"id": id};
}
