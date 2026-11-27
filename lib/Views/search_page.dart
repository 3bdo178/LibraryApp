import 'package:flutter/material.dart';
import 'package:practice1/Providers/book_provider.dart';
import 'package:practice1/Widgets/custom_list_tile.dart';
import 'package:provider/provider.dart';

class SearchPage extends StatelessWidget {
  new({super.key});
  final search = TextEditingController();
  @override
  Widget build(BuildContext context) {
    BookProvider bookProvider = Provider.of<BookProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 78, 32, 15),
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.search,
                  color: const Color.fromARGB(255, 255, 211, 195),
                ),
                filled: true,
                fillColor: const Color.fromARGB(255, 182, 62, 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onChanged: (value) async {
                if(value.isEmpty)
                {
                 await bookProvider.searchByTitleProviderWhenLeftEmpty();
                }
                else
                {
                  await bookProvider.searchByTitleProvider(value);
                }
              },
              controller: search,
            ),
            SizedBox(height: 20),
            Expanded(
              child: Consumer<BookProvider>(
                builder: (context, value, child) {
                  if (value.searchResults == null) {
                    value.searchByTitleProviderWhenLeftEmpty();
                    return CircularProgressIndicator();
                  }
                  return ListView.builder(
                    itemBuilder: (context, index) =>
                       CustomListTile(book: value.searchResults!.books[index]),
                    itemCount: value.searchResults!.books.length,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
