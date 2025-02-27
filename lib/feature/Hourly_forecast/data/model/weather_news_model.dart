class WeatherNewsModel {
  WeatherNewsModel({this.title, this.url});

  factory WeatherNewsModel.fromJson(Map<String, dynamic> json) {
    //! Safely access nested JSON properties
    final articles = json['articles'] as List<dynamic>?;
    if (articles == null || articles.isEmpty) {
      return WeatherNewsModel(title: null, url: null);
    }

    final firstArticle = articles[0] as Map<String, dynamic>?;

    final title = firstArticle?['title'] as String?;
    final url = firstArticle?['url'] as String?;

    return WeatherNewsModel(title: title, url: url);
  }

  String? title;
  String? url;
}
