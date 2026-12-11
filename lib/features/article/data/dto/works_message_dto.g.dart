// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'works_message_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorksMessageDto _$WorksMessageDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      'WorksMessageDto',
      json,
      ($checkedConvert) {
        final val = WorksMessageDto(
          totalResults: $checkedConvert(
            'total-results',
            (v) => (v as num).toInt(),
          ),
          items: $checkedConvert(
            'items',
            (v) => (v as List<dynamic>)
                .map((e) => ArticleDto.fromJson(e as Map<String, dynamic>))
                .toList(),
          ),
          nextCursor: $checkedConvert('next-cursor', (v) => v as String?),
        );
        return val;
      },
      fieldKeyMap: const {
        'totalResults': 'total-results',
        'nextCursor': 'next-cursor',
      },
    );

Map<String, dynamic> _$WorksMessageDtoToJson(WorksMessageDto instance) =>
    <String, dynamic>{
      'total-results': instance.totalResults,
      'items': instance.items,
      'next-cursor': instance.nextCursor,
    };
