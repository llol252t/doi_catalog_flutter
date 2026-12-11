// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issued_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IssuedDto _$IssuedDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('IssuedDto', json, ($checkedConvert) {
      final val = IssuedDto(
        dateParts: $checkedConvert(
          'date-parts',
          (v) => IssuedDto._parseDateParts(v),
        ),
        dateTime: $checkedConvert('date-time', (v) => v as String?),
      );
      return val;
    }, fieldKeyMap: const {'dateParts': 'date-parts', 'dateTime': 'date-time'});

Map<String, dynamic> _$IssuedDtoToJson(IssuedDto instance) => <String, dynamic>{
  'date-parts': instance.dateParts,
  'date-time': instance.dateTime,
};
