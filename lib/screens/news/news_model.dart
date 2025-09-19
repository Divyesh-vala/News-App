class NewsModel {
  Information? information;
  int? totalArticles;
  List<Article>? articles;

  NewsModel({this.information, this.totalArticles, this.articles});

  factory NewsModel.fromJson(Map<String, dynamic> json) => NewsModel(
    information:
        json["information"] == null
            ? null
            : Information.fromJson(json["information"]),
    totalArticles: json["totalArticles"],
    articles:
        json["articles"] == null
            ? []
            : List<Article>.from(
              json["articles"]!.map((x) => Article.fromJson(x)),
            ),
  );

  Map<String, dynamic> toJson() => {
    "information": information?.toJson(),
    "totalArticles": totalArticles,
    "articles":
        articles == null
            ? []
            : List<dynamic>.from(articles!.map((x) => x.toJson())),
  };
}

class Article {
  String? id, title, description, content, url, image;
  DateTime? publishedAt;
  String? lang;
  Source? source;

  Article({
    this.id,
    this.title,
    this.description,
    this.content,
    this.url,
    this.image,
    this.publishedAt,
    this.lang,
    this.source,
  });

  factory Article.fromJson(Map<String, dynamic> json) => Article(
    id: json["id"],
    title: json["title"],
    description: json["description"],
    content: json["content"],
    url: json["url"],
    image: json["image"],
    publishedAt:
        json["publishedAt"] == null
            ? null
            : DateTime.parse(json["publishedAt"]),
    lang: json["lang"],
    source: json["source"] == null ? null : Source.fromJson(json["source"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "description": description,
    "content": content,
    "url": url,
    "image": image,
    "publishedAt": publishedAt?.toIso8601String(),
    "lang": lang,
    "source": source?.toJson(),
  };
}

class Source {
  String? id, name, url, country;

  Source({this.id, this.name, this.url, this.country});

  factory Source.fromJson(Map<String, dynamic> json) => Source(
    id: json["id"],
    name: json["name"],
    url: json["url"],
    country: json["country"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "url": url,
    "country": country,
  };
}

class Information {
  RealTimeArticles? realTimeArticles;

  Information({this.realTimeArticles});

  factory Information.fromJson(Map<String, dynamic> json) => Information(
    realTimeArticles:
        json["realTimeArticles"] == null
            ? null
            : RealTimeArticles.fromJson(json["realTimeArticles"]),
  );

  Map<String, dynamic> toJson() => {
    "realTimeArticles": realTimeArticles?.toJson(),
  };
}

class RealTimeArticles {
  String? message;

  RealTimeArticles({this.message});

  factory RealTimeArticles.fromJson(Map<String, dynamic> json) =>
      RealTimeArticles(message: json["message"]);

  Map<String, dynamic> toJson() => {"message": message};
}
