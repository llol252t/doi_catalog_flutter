// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorkResponseDto _$WorkResponseDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WorkResponseDto', json, ($checkedConvert) {
      final val = WorkResponseDto(
        status: $checkedConvert('status', (v) => v as String),
        message: $checkedConvert(
          'message',
          (v) => ArticleDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$WorkResponseDtoToJson(WorkResponseDto instance) =>
    <String, dynamic>{'status': instance.status, 'message': instance.message};
