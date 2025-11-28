// DTO
import 'package:books_app_yudin/features/books/data/models/popular_books_dto.dart';
import 'package:books_app_yudin/features/books/domain/entities/book_entity.dart';

class PopularBooksResponseModel {
  final String? key;
  final String? name;
  final String? subjectType;
  final String? solrQuery;
  final int? workCount;
  final List<WorkDto>? works;

  PopularBooksResponseModel({
    this.key,
    this.name,
    this.subjectType,
    this.solrQuery,
    this.workCount,
    this.works,
  });

  factory PopularBooksResponseModel.fromJson(Map<String, dynamic> json) {
    return PopularBooksResponseModel(
      key: json["key"],
      name: json["name"],
      subjectType: json["subject_type"],
      solrQuery: json["solr_query"],
      workCount: json["work_count"],
      works: (json["works"] as List?)?.map((e) => WorkDto.fromJson(e)).toList(),
    );
  }

  // Mapper DTO  to Entity

  List<BookEntity> toEntity() {
    if (works == null || works!.isEmpty) {
      return [];
    } else {
      return works!
          .map(
            (e) => BookEntity(
              type: BookType.popular,
              id: e.key == null ? 'N/A' : (e.key as String).split('/').last,
              title: e.title ?? 'N/A',
              author: e.authors == null || e.authors!.isEmpty
                  ? 'N/A'
                  : e.authors?.first.name ?? 'N/A',
              firstPublishYear: e.firstPublishYear == null
                  ? 'N/A'
                  : e.firstPublishYear.toString(),
            ),
          )
          .toList();
    }
  }
}
