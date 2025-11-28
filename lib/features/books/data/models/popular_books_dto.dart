class WorkDto {
  final String? key;
  final String? title;
  final int? editionCount;
  final int? coverId;
  final String? coverEditionKey;
  final List<String>? subject;
  final List<String>? iaCollection;
  final bool? printDisabled;
  final String? lendingEdition;
  final String? lendingIdentifier;
  final List<AuthorDto>? authors;
  final int? firstPublishYear;
  final String? ia;
  final bool? publicScan;
  final bool? hasFulltext;
  final AvailabilityDto? availability;

  WorkDto({
    this.key,
    this.title,
    this.editionCount,
    this.coverId,
    this.coverEditionKey,
    this.subject,
    this.iaCollection,
    this.printDisabled,
    this.lendingEdition,
    this.lendingIdentifier,
    this.authors,
    this.firstPublishYear,
    this.ia,
    this.publicScan,
    this.hasFulltext,
    this.availability,
  });

  factory WorkDto.fromJson(Map<String, dynamic> json) {
    return WorkDto(
      key: json["key"],
      title: json["title"],
      editionCount: json["edition_count"],
      coverId: json["cover_id"],
      coverEditionKey: json["cover_edition_key"],
      subject: (json["subject"] as List?)?.map((e) => e.toString()).toList(),
      iaCollection: (json["ia_collection"] as List?)
          ?.map((e) => e.toString())
          .toList(),
      printDisabled: json["printdisabled"],
      lendingEdition: json["lending_edition"],
      lendingIdentifier: json["lending_identifier"],
      authors: (json["authors"] as List?)
          ?.map((e) => AuthorDto.fromJson(e))
          .toList(),
      firstPublishYear: json["first_publish_year"],
      ia: json["ia"],
      publicScan: json["public_scan"],
      hasFulltext: json["has_fulltext"],
      availability: json["availability"] != null
          ? AvailabilityDto.fromJson(json["availability"])
          : null,
    );
  }
}

class AuthorDto {
  final String? key;
  final String? name;

  AuthorDto({this.key, this.name});

  factory AuthorDto.fromJson(Map<String, dynamic> json) {
    return AuthorDto(key: json["key"], name: json["name"]);
  }
}

class AvailabilityDto {
  final String? status;
  final bool? availableToBrowse;
  final bool? availableToBorrow;
  final bool? availableToWaitlist;
  final bool? isPrintDisabled;
  final bool? isReadable;
  final bool? isLendable;
  final bool? isPreviewable;
  final String? identifier;
  final String? isbn;
  final String? oclc;
  final String? openLibraryWork;
  final String? openLibraryEdition;
  final String? lastLoanDate;
  final int? numWaitlist;
  final String? lastWaitlistDate;
  final bool? isRestricted;
  final bool? isBrowseable;
  final String? src;

  AvailabilityDto({
    this.status,
    this.availableToBrowse,
    this.availableToBorrow,
    this.availableToWaitlist,
    this.isPrintDisabled,
    this.isReadable,
    this.isLendable,
    this.isPreviewable,
    this.identifier,
    this.isbn,
    this.oclc,
    this.openLibraryWork,
    this.openLibraryEdition,
    this.lastLoanDate,
    this.numWaitlist,
    this.lastWaitlistDate,
    this.isRestricted,
    this.isBrowseable,
    this.src,
  });

  factory AvailabilityDto.fromJson(Map<String, dynamic> json) {
    return AvailabilityDto(
      status: json["status"],
      availableToBrowse: json["available_to_browse"],
      availableToBorrow: json["available_to_borrow"],
      availableToWaitlist: json["available_to_waitlist"],
      isPrintDisabled: json["is_printdisabled"],
      isReadable: json["is_readable"],
      isLendable: json["is_lendable"],
      isPreviewable: json["is_previewable"],
      identifier: json["identifier"],
      isbn: json["isbn"],
      oclc: json["oclc"],
      openLibraryWork: json["openlibrary_work"],
      openLibraryEdition: json["openlibrary_edition"],
      lastLoanDate: json["last_loan_date"],
      numWaitlist: json["num_waitlist"],
      lastWaitlistDate: json["last_waitlist_date"],
      isRestricted: json["is_restricted"],
      isBrowseable: json["is_browseable"],
      src: json["__src__"],
    );
  }
}
