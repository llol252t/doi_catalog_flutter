// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'author_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthorDto _$AuthorDtoFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AuthorDto', json, ($checkedConvert) {
      final val = AuthorDto(
        given: $checkedConvert('given', (v) => v as String?),
        family: $checkedConvert('family', (v) => v as String?),
      );
      return val;
    });

Map<String, dynamic> _$AuthorDtoToJson(AuthorDto instance) => <String, dynamic>{
  'given': instance.given,
  'family': instance.family,
};
