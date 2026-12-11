// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'works_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WorksResponseDto _$WorksResponseDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('WorksResponseDto', json, ($checkedConvert) {
      final val = WorksResponseDto(
        status: $checkedConvert('status', (v) => v as String),
        message: $checkedConvert(
          'message',
          (v) => WorksMessageDto.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$WorksResponseDtoToJson(WorksResponseDto instance) =>
    <String, dynamic>{'status': instance.status, 'message': instance.message};
