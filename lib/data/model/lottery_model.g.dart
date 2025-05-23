// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lottery_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LotteryModel _$LotteryModelFromJson(Map<String, dynamic> json) => LotteryModel(
  (json['lid'] as num).toInt(),
  json['lnm'] as String,
  (json['closedH'] as num).toInt(),
  (json['closedM'] as num).toInt(),
  (json['status'] as num).toInt(),
  (json['ord'] as num).toInt(),
);

Map<String, dynamic> _$LotteryModelToJson(LotteryModel instance) =>
    <String, dynamic>{
      'lid': instance.lid,
      'lnm': instance.lnm,
      'closedH': instance.closedH,
      'closedM': instance.closedM,
      'status': instance.status,
      'ord': instance.ord,
    };
