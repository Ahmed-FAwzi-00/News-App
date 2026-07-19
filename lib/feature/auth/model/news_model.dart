// weather

class WeatherResponse {
  Coord? coord;
  Main? main;
  Wind? wind;
  Clouds? clouds;
  Sys? sys;
  List<WeatherMap>? weather;
  String? base;
  String? name;
  int? visibility;
  int? timezone;
  int? id;
  int? cod;
  int? dt;

  WeatherResponse();
  WeatherResponse.fromJson(Map<String, dynamic> json) {
    coord = json["coord"] != null ? Coord.fromJson(json["coord"]) : null;

    main = json["main"] != null ? Main.fromJson(json["main"]) : null;

    wind = json["wind"] != null ? Wind.fromJson(json["wind"]) : null;

    clouds = json["clouds"] != null ? Clouds.fromJson(json["clouds"]) : null;

    sys = json["sys"] != null ? Sys.fromJson(json["sys"]) : null;
    id = json["id"];
    timezone = json["timezone"];
    cod = json["cod"];
    dt = json["dt"];
    visibility = json["visibility"];

    // ignore: unnecessary_null_comparison
    if (json["weather"] != null) {
      weather = [];
      json['weather'].forEach((e) {
        weather!.add(WeatherMap.fromJson(e));
      });
    }
  }
}

class Coord {
  double? lon;
  double? lat;
  Coord(this.lon, this.lat);
  Coord.fromJson(Map<String, dynamic> json) {
    lon = json["lon"];
    lon = json["lat"];
  }
}

class WeatherMap {
  int? id;
  String? main;
  String? description;
  String? icon;
  WeatherMap(this.description, this.icon, this.id, this.main);
  WeatherMap.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    main = json["main"];
    description = json["description"];
    icon = json["icon"];
  }
}

class Main {
  double? temp;
  double? feelsLike;
  double? tempMin;
  double? tempMax;
  int? pressure;
  int? humidity;
  int? seaLevel;
  int? grndLevel;
  Main(
    this.feelsLike,
    this.grndLevel,
    this.humidity,
    this.pressure,
    this.seaLevel,
    this.temp,
    this.tempMax,
    this.tempMin,
  );
  Main.fromJson(Map<String, dynamic> json) {
    feelsLike = json["feels_like"];
    temp = json["temp"];
    tempMin = json["temp_min"];
    tempMax = json["temp_max"];
    pressure = json["pressure"];
    humidity = json["humidity"];
    seaLevel = json["sea_level"];
    grndLevel = json["grnd_level"];
  }
}

class Wind {
  double? speed;
  int? deg;
  double? gust;

  Wind(this.deg, this.gust, this.speed);
  Wind.fromJson(Map<String, dynamic> json) {
    speed = json["speed"];
    deg = json["deg"];
    gust = json["gust"];
  }
}

class Sys {
  String? country;
  int? sunrise;
  int? sunset;

  Sys(this.sunrise, this.sunset, this.country);
  Sys.fromJson(Map<String, dynamic> json) {
    country = json["country"];
    sunrise = json["sunrise"];
    sunset = json["sunset"];
  }
}

class Clouds {
  int? all;
  Clouds(this.all);
  Clouds.fromJson(Map<String, dynamic> json) {
    all = json["all"];
  }
}

//everyThing - topHeader

class NewsModel {
  String? status;
  int? totalResults;
  List<ArticlesModel>? articles;
  NewsModel({this.status, this.articles, this.totalResults});
  NewsModel.formjson(Map<String, dynamic> json) {
    status = json['status'];
    totalResults = json['totalResults'];
    articles = (json['articles'] as List?)
        ?.map((e) => ArticlesModel.fromjson(e as Map<String, dynamic>))
        .toList();
  }
}

class SourceModel {
  String? id;
  String? name;
  SourceModel({this.id, this.name});
  SourceModel.fromjson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }
}

class ArticlesModel {
  SourceModel? source;
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? publishedAt;
  String? content;
  ArticlesModel({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });
  ArticlesModel.fromjson(Map<String, dynamic> json) {
    if (json['source'] != null) {
      source = SourceModel.fromjson(json['source']);
    }
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'];
    content = json['content'];
  }
}

class BasedModel {
  String? message;
  String? code;
  bool? status;

  BasedModel({this.message, this.status});
  BasedModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    code = json['code'];
    status = json["status"];
  }
}
