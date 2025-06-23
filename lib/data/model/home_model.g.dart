// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeModel _$HomeModelFromJson(Map<String, dynamic> json) => HomeModel(
  lnm: json['lnm'] as String,
  total: (json['total'] as num).toDouble(),
  pid: (json['pid'] as num).toInt(),
  created: DateTime.parse(json['created'] as String),
  repay: json['repay'] as bool,
  data: (json['data'] as List<dynamic>)
      .map((e) => PlayModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$HomeModelToJson(HomeModel instance) => <String, dynamic>{
  'lnm': instance.lnm,
  'total': instance.total,
  'pid': instance.pid,
  'created': instance.created.toIso8601String(),
  'repay': instance.repay,
  'data': instance.data,
};
