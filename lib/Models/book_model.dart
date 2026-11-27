class BookModel 
{
  const BookModel({required this.books});
  final List<dynamic> books;
  factory BookModel.fromJson(List<dynamic> json)
  {
    return BookModel(books: json);
  }
}