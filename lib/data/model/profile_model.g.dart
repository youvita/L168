// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) => ProfileModel(
  (json['uid'] as num).toInt(),
  json['name'] as String,
  json['phone'] as String,
  (json['status'] as num).toInt(),
  (json['role'] as num).toInt(),
  json['temp'] as bool,
);

Map<String, dynamic> _$ProfileModelToJson(ProfileModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'name': instance.name,
      'phone': instance.phone,
      'status': instance.status,
      'role': instance.role,
      'temp': instance.temp,
    };
