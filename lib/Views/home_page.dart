import 'package:flutter/material.dart';
import 'package:practice1/Providers/book_provider.dart';
import 'package:practice1/Views/search_page.dart';
import 'package:practice1/Widgets/custom_list_tile.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Library",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 78, 32, 15),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchPage()),
              );
            },
            icon: Icon(
              Icons.search,
              color: const Color.fromARGB(255, 78, 32, 15),
            ),
          ),
        ],
        centerTitle: true,
      ),
      body: Consumer<BookProvider>(
        builder: (context, value, child) {
          if (value.books == null) {
            value.getBooksProvider();
            return CircularProgressIndicator();
          }
          return ListView.builder(
            itemBuilder: (context, index) =>
                CustomListTile(book: value.books!.books[index]),
            itemCount: value.books!.books.length,
          );
        },
      ),
    );
  }
}
