import 'package:books_app_yudin/features/books_details/data/models/book_details_dto_model.dart';
import 'package:books_app_yudin/features/books_details/domain/entities/book_details_entity.dart';

class WorkResponseModel {
  final String? description;
  final String? title;
  final List<int>? covers;
  final List<String>? subjectPlaces;
  final List<String>? subjects;
  final List<String>? subjectPeople;
  final String? key;
  final List<AuthorRoleDto>? authors;
  final TypeDto? type;
  final List<String>? subjectTimes;
  final List<LinkDto>? links;
  final int? latestRevision;
  final int? revision;
  final DatetimeDto? created;
  final DatetimeDto? lastModified;

  WorkResponseModel({
    this.description,
    this.title,
    this.covers,
    this.subjectPlaces,
    this.subjects,
    this.subjectPeople,
    this.key,
    this.authors,
    this.type,
    this.subjectTimes,
    this.links,
    this.latestRevision,
    this.revision,
    this.created,
    this.lastModified,
  });

  factory WorkResponseModel.fromJson(Map<String, dynamic> json) {
    return WorkResponseModel(
      description: json['description'] is String
          ? json['description']
          : json['description']?['value'],
      title: json['title'],
      covers: (json['covers'] as List?)?.map((e) => e as int).toList(),
      subjectPlaces: (json['subject_places'] as List?)
          ?.map((e) => e as String)
          .toList(),
      subjects: (json['subjects'] as List?)?.map((e) => e as String).toList(),
      subjectPeople: (json['subject_people'] as List?)
          ?.map((e) => e as String)
          .toList(),
      key: json['key'],
      authors: (json['authors'] as List?)
          ?.map((e) => AuthorRoleDto.fromJson(e))
          .toList(),
      type: json['type'] != null ? TypeDto.fromJson(json['type']) : null,
      subjectTimes: (json['subject_times'] as List?)
          ?.map((e) => e as String)
          .toList(),
      links: (json['links'] as List?)?.map((e) => LinkDto.fromJson(e)).toList(),
      latestRevision: json['latest_revision'],
      revision: json['revision'],
      created: json['created'] != null
          ? DatetimeDto.fromJson(json['created'])
          : null,
      lastModified: json['last_modified'] != null
          ? DatetimeDto.fromJson(json['last_modified'])
          : null,
    );
  }

  BookDetailsEntity toEntity() {
    return BookDetailsEntity(
      title: title ?? 'N/A',
      description: description ?? 'N/A',
    );
  }
}
