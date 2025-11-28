class AuthorRoleDto {
  final AuthorDto? author;
  final TypeDto? type;

  AuthorRoleDto({this.author, this.type});

  factory AuthorRoleDto.fromJson(Map<String, dynamic> json) {
    return AuthorRoleDto(
      author: json['author'] != null
          ? AuthorDto.fromJson(json['author'])
          : null,
      type: json['type'] != null ? TypeDto.fromJson(json['type']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "author": author?.toJson(),
    "type": type?.toJson(),
  };
}

class AuthorDto {
  final String? key;

  AuthorDto({this.key});

  factory AuthorDto.fromJson(Map<String, dynamic> json) {
    return AuthorDto(key: json['key']);
  }

  Map<String, dynamic> toJson() => {"key": key};
}

class TypeDto {
  final String? key;

  TypeDto({this.key});

  factory TypeDto.fromJson(Map<String, dynamic> json) {
    return TypeDto(key: json['key']);
  }

  Map<String, dynamic> toJson() => {"key": key};
}

class LinkDto {
  final String? url;
  final String? title;
  final TypeDto? type;

  LinkDto({this.url, this.title, this.type});

  factory LinkDto.fromJson(Map<String, dynamic> json) {
    return LinkDto(
      url: json['url'],
      title: json['title'],
      type: json['type'] != null ? TypeDto.fromJson(json['type']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    "url": url,
    "title": title,
    "type": type?.toJson(),
  };
}

class DatetimeDto {
  final String? type;
  final String? value;

  DatetimeDto({this.type, this.value});

  factory DatetimeDto.fromJson(Map<String, dynamic> json) {
    return DatetimeDto(type: json['type'], value: json['value']);
  }

  Map<String, dynamic> toJson() => {"type": type, "value": value};
}
