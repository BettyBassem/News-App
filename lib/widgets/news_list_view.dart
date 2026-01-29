import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app_2/models/news_class.dart';
import 'package:news_app_2/services/news_services.dart';
import 'package:news_app_2/widgets/news_tile.dart';

class NewsListView extends StatefulWidget {
  const NewsListView({super.key});

  @override
  State<NewsListView> createState() => _NewsListViewState();
}

class _NewsListViewState extends State<NewsListView> {
  List<News> articles = [];
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    getGeneralNews();
  }

  Future<void> getGeneralNews() async {
    articles = await NewsServices(Dio()).getNews();
    isLoading = false;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return isLoading
        ? SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 200),
              child: Center(child: CircularProgressIndicator()),
            ),
          )
        : SliverList(
            delegate: SliverChildBuilderDelegate(childCount: articles.length, (
              context,
              index,
            ) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: NewsTile(news: articles[index]),
              );
            }),
          );
  }
}
