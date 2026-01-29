import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:news_app_2/services/news_services.dart';
import 'package:news_app_2/views/home_page.dart';

void main() {
  SystemChrome.setApplicationSwitcherDescription(
    const ApplicationSwitcherDescription(label: 'News App'),
  );
  NewsServices(Dio()).getNews();
  runApp(const NewsApp());
}

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'News App',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
