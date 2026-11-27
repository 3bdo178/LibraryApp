import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:practice1/Models/book_model.dart';

class BookService {
  static Dio dio = Dio();
  static Future<BookModel> getBooks() async {
    try {
      Response response = await dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks",
      );
      return BookModel.fromJson(response.data);
    } on DioException catch (exception) {
      throw Exception(exception);
    } catch (exception) {
      throw Exception(exception);
    }
  }
  static Future<BookModel> searchBooksByTitle({required String title})
  async {
    try
    {
      Response response = await dio.get("https://librarysystemflutterteam.runasp.net/api/Book/GetBookByName?Bookname=$title");
    return BookModel.fromJson(response.data);
    } on DioException catch(exception)
    {
      throw Exception(exception);
    } catch(exception)
    {
      throw Exception(exception);
    }
  }
}
