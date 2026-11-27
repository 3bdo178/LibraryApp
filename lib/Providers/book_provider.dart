import 'package:flutter/material.dart';
import 'package:practice1/Models/book_model.dart';
import 'package:practice1/Services/book_service.dart';

class BookProvider extends ChangeNotifier {
  BookModel? books;
  BookModel? searchResults;
  Future<void> getBooksProvider() async {
    books = await BookService.getBooks();
    notifyListeners();
  }

  Future<void> searchByTitleProvider(String title) async {
    searchResults = await BookService.searchBooksByTitle(title: title);
    notifyListeners();
  }

  Future<void> searchByTitleProviderWhenLeftEmpty() async {
    searchResults = await BookService.getBooks();
    notifyListeners();
  }
}
