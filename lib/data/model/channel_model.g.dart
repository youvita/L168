// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChannelModel _$ChannelModelFromJson(Map<String, dynamic> json) => ChannelModel(
  id: (json['id'] as num).toInt(),
  cpid: (json['cpid'] as num).toInt(),
  cnm: json['cnm'] as String,
  org: json['org'] as String,
  digit2: (json['digit2'] as num).toInt(),
  digit3: (json['digit3'] as num).toInt(),
  digit4: (json['digit4'] as num).toInt(),
  display: json['display'] as bool,
);

Map<String, dynamic> _$ChannelModelToJson(ChannelModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'cpid': instance.cpid,
      'cnm': instance.cnm,
      'org': instance.org,
      'digit2': instance.digit2,
      'digit3': instance.digit3,
      'digit4': instance.digit4,
      'display': instance.display,
    };
