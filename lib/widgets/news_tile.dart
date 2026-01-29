import 'package:flutter/material.dart';
import 'package:news_app_2/models/news_class.dart';

class NewsTile extends StatelessWidget {
  const NewsTile({super.key, required this.news});
  final News news;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(6),
            child: news.image != null
                ? Image.network(
                    news.image!,
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.fill,
                  )
                : Image.network(
                    "https://media.istockphoto.com/id/1222357475/vector/image-preview-icon-picture-placeholder-for-website-or-ui-ux-design-vector-illustration.jpg?s=612x612&w=0&k=20&c=KuCo-dRBYV7nz2gbk4J9w1WtTAgpTdznHu55W9FjimE=",
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.fill,
                  ),
          ),
        ),
        Padding(padding: const EdgeInsets.only(top: 8)),
        Text(
          news.text,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 3, right: 40),
          child: Text(
            news.description ?? "",
            style: TextStyle(color: Colors.grey, fontSize: 15),
          ),
        ),
      ],
    );
  }
}
