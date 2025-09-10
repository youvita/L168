// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyModel _$AgencyModelFromJson(Map<String, dynamic> json) => AgencyModel(
  (json['uid'] as num?)?.toInt(),
  json['name'] as String,
  json['phone'] as String,
  json['password'] as String?,
  (json['status'] as num).toInt(),
  json['addr'] as String?,
);

Map<String, dynamic> _$AgencyModelToJson(AgencyModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'name': instance.name,
      'phone': instance.phone,
      'password': instance.password,
      'status': instance.status,
      'addr': instance.addr,
    };
