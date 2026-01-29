import 'package:flutter/material.dart';
import 'package:news_app_2/models/cards_class.dart';
import 'package:news_app_2/widgets/category_card.dart';

class CategoryListView extends StatelessWidget {
  CategoryListView({super.key});
  final List<Cards> categories = [
    Cards(word: 'Business', image: 'assets/Business.jpg'),
    Cards(word: 'Entertainment', image: 'assets/entertaiment.avif'),
    Cards(word: 'General', image: 'assets/general.jpg'),
    Cards(word: 'Health', image: 'assets/health.avif'),
    Cards(word: 'Science', image: 'assets/science.avif'),
    Cards(word: 'Sports', image: 'assets/sports.jpg'),
    Cards(word: 'Technology', image: 'assets/technology.jpeg'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return CategoryCard(category: categories[index]);
        },
      ),
    );
  }
}
