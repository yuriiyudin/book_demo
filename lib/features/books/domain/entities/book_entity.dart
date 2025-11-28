// Entity have fields only that requeire our business logic
// all another field contains DTO

enum BookType { popular, discounted, noType }

class BookEntity {
  final BookType type;
  final String id;
  final String title;
  final String author;
  final String firstPublishYear;
  BookEntity({
    required this.type,
    required this.id,
    required this.title,
    required this.author,
    required this.firstPublishYear,
  });
}
