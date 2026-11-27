import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  const CustomListTile({super.key, required this.book});
  final dynamic book;
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: ListTile(
        leading: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
          child: Image.network(book["imageUrl"]),
        ),
        title: Text(book["title"]),
        subtitle: Text(book["author"]),
        trailing: Text(book["rate"].toString()),
      ),
    );
  }
}
