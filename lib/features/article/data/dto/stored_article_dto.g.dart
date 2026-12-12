// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stored_article_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StoredArticleDto _$StoredArticleDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('StoredArticleDto', json, ($checkedConvert) {
      final val = StoredArticleDto(
        doi: $checkedConvert('doi', (v) => v as String),
        title: $checkedConvert('title', (v) => v as String),
        authors: $checkedConvert(
          'authors',
          (v) => (v as List<dynamic>).map((e) => e as String).toList(),
        ),
        year: $checkedConvert('year', (v) => (v as num).toInt()),
        journal: $checkedConvert('journal', (v) => v as String),
        type: $checkedConvert('type', (v) => v as String),
        abstractText: $checkedConvert('abstractText', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$StoredArticleDtoToJson(StoredArticleDto instance) =>
    <String, dynamic>{
      'doi': instance.doi,
      'title': instance.title,
      'authors': instance.authors,
      'year': instance.year,
      'journal': instance.journal,
      'type': instance.type,
      'abstractText': instance.abstractText,
    };
