// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_res_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResultResModel _$ResultResModelFromJson(Map<String, dynamic> json) =>
    ResultResModel(
      (json['lid'] as num).toInt(),
      json['lnm'] as String,
      (json['result'] as List<dynamic>)
          .map((e) => ResultModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ResultResModelToJson(ResultResModel instance) =>
    <String, dynamic>{
      'lid': instance.lid,
      'lnm': instance.lnm,
      'result': instance.result,
    };
