// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'article_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ArticleDto _$ArticleDtoFromJson(Map<String, dynamic> json) => $checkedCreate(
  'ArticleDto',
  json,
  ($checkedConvert) {
    final val = ArticleDto(
      doi: $checkedConvert('DOI', (v) => v as String?),
      title: $checkedConvert(
        'title',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      author: $checkedConvert(
        'author',
        (v) => (v as List<dynamic>?)
            ?.map((e) => AuthorDto.fromJson(e as Map<String, dynamic>))
            .toList(),
      ),
      issued: $checkedConvert(
        'issued',
        (v) => v == null ? null : IssuedDto.fromJson(v as Map<String, dynamic>),
      ),
      containerTitle: $checkedConvert(
        'container-title',
        (v) => (v as List<dynamic>?)?.map((e) => e as String).toList(),
      ),
      type: $checkedConvert('type', (v) => v as String?),
      abstractText: $checkedConvert('abstract', (v) => v as String?),
    );
    return val;
  },
  fieldKeyMap: const {
    'doi': 'DOI',
    'containerTitle': 'container-title',
    'abstractText': 'abstract',
  },
);

Map<String, dynamic> _$ArticleDtoToJson(ArticleDto instance) =>
    <String, dynamic>{
      'DOI': instance.doi,
      'title': instance.title,
      'author': instance.author,
      'issued': instance.issued,
      'container-title': instance.containerTitle,
      'type': instance.type,
      'abstract': instance.abstractText,
    };
