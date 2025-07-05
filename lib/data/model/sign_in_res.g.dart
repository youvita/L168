// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sign_in_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignInRes _$SignInResFromJson(Map<String, dynamic> json) => SignInRes(
  json['accessToken'] as String,
  json['refreshToken'] as String,
  (json['expire'] as num?)?.toInt(),
  (json['refreshExpire'] as num?)?.toInt(),
  json['profile'] == null
      ? null
      : ProfileModel.fromJson(json['profile'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SignInResToJson(SignInRes instance) => <String, dynamic>{
  'accessToken': instance.accessToken,
  'refreshToken': instance.refreshToken,
  'expire': instance.expire,
  'refreshExpire': instance.refreshExpire,
  'profile': instance.profile?.toJson(),
};
