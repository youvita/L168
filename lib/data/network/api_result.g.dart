// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiResult _$ApiResultFromJson(Map<String, dynamic> json) =>
    ApiResult(json['data'], json['message'] as String, json['succeed'] as bool);

Map<String, dynamic> _$ApiResultToJson(ApiResult instance) => <String, dynamic>{
  'data': instance.data,
  'message': instance.message,
  'succeed': instance.succeed,
};
