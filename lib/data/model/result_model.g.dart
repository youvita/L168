// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResultModel _$ResultModelFromJson(Map<String, dynamic> json) => ResultModel(
  (json['crid'] as num?)?.toInt(),
  (json['lid'] as num).toInt(),
  (json['cid'] as num).toInt(),
  json['date'] as String,
  json['digit2'] as String?,
  json['digit3'] as String?,
  json['cnm'] as String,
  json['multi'] as bool,
);

Map<String, dynamic> _$ResultModelToJson(ResultModel instance) =>
    <String, dynamic>{
      'crid': instance.crid,
      'lid': instance.lid,
      'cid': instance.cid,
      'date': instance.date,
      'digit2': instance.digit2,
      'digit3': instance.digit3,
      'cnm': instance.cnm,
      'multi': instance.multi,
    };
