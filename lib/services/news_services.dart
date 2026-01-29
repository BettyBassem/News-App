import 'package:dio/dio.dart';
import 'package:news_app_2/models/news_class.dart';

class NewsServices {
  final Dio dio;
  NewsServices(this.dio);
  Future<List<News>> getNews() async {
    var response = await dio.get(
      'https://newsapi.org/v2/top-headlines?country=us&apiKey=292593a679dc488dafb027327105b90c&category=general',
    );
    Map<String, dynamic> jsonData = response.data;
    List<dynamic> articles = jsonData['articles'];
    List<News> articleslist = [];
    for (var article in articles) {
      News articleModel = News(
        image: article['urlToImage'],
        text: article['title'],
        description: article['description'],
      );
      articleslist.add(articleModel);
    }
    return articleslist;
  }
}
