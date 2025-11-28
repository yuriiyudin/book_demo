import 'package:books_app_yudin/features/search/domain/entities/book_search_result.dart';

class SearchResponseModel {
  final int? numFound;
  final int? start;
  final bool? numFoundExact;
  final List<SearchDocModel>? docs;

  SearchResponseModel({
    this.numFound,
    this.start,
    this.numFoundExact,
    this.docs,
  });

  factory SearchResponseModel.fromJson(Map<String, dynamic> json) {
    return SearchResponseModel(
      numFound: json['numFound'] ?? json['num_found'],
      start: json['start'],
      numFoundExact: json['numFoundExact'],
      docs: (json['docs'] as List?)
          ?.map((e) => SearchDocModel.fromJson(e))
          .toList(),
    );
  }

  List<SearchResultEntity> toSearchResultEntityList() {
    return docs
            ?.map(
              (doc) => SearchResultEntity(
                title: doc.title ?? '',
                key: doc.key ?? '',
              ),
            )
            .toList() ??
        [];
  }
}

class SearchDocModel {
  final int? coverI;
  final bool? hasFulltext;
  final int? editionCount;
  final String? title;
  final List<String>? authorName;
  final int? firstPublishYear;
  final String? key;
  final List<String>? ia;
  final List<String>? authorKey;
  final bool? publicScanB;

  SearchDocModel({
    this.coverI,
    this.hasFulltext,
    this.editionCount,
    this.title,
    this.authorName,
    this.firstPublishYear,
    this.key,
    this.ia,
    this.authorKey,
    this.publicScanB,
  });

  factory SearchDocModel.fromJson(Map<String, dynamic> json) {
    return SearchDocModel(
      coverI: json['cover_i'],
      hasFulltext: json['has_fulltext'],
      editionCount: json['edition_count'],
      title: json['title'],
      authorName: (json['author_name'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      firstPublishYear: json['first_publish_year'],
      key: json['key'],
      ia: (json['ia'] as List?)?.map((e) => e.toString()).toList(),
      authorKey: (json['author_key'] as List?)
          ?.map((e) => e.toString())
          .toList(),
      publicScanB: json['public_scan_b'],
    );
  }
}
