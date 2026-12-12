import 'package:json_annotation/json_annotation.dart';

import '../../domain/article_model.dart';

part 'stored_article_dto.g.dart';

@JsonSerializable(checked: true)
class StoredArticleDto {
  final String doi;
  final String title;
  final List<String> authors;
  final int year;
  final String journal;
  final String type;
  final String abstractText;

  const StoredArticleDto({
    required this.doi,
    required this.title,
    required this.authors,
    required this.year,
    required this.journal,
    required this.type,
    required this.abstractText,
  });

  factory StoredArticleDto.fromJson(Map<String, dynamic> json) =>
      _$StoredArticleDtoFromJson(json);
  Map<String, dynamic> toJson() => _$StoredArticleDtoToJson(this);
  factory StoredArticleDto.fromModel(ArticleModel a) => StoredArticleDto(
    doi: a.doi,
    title: a.title,
    authors: a.authors,
    year: a.year,
    journal: a.journal,
    type: a.type,
    abstractText: a.abstractText,
  );
  ArticleModel toModel() => ArticleModel(
    doi: doi,
    title: title,
    authors: authors,
    year: year,
    journal: journal,
    type: type,
    abstractText: abstractText,
  );
}
