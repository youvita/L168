// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lottery_play_req.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LotteryPlayReq _$LotteryPlayReqFromJson(Map<String, dynamic> json) =>
    LotteryPlayReq(
      lid: (json['lid'] as num).toInt(),
      total: (json['total'] as num).toDouble(),
      data:
          (json['data'] as List<dynamic>)
              .map((e) => PlayModel.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$LotteryPlayReqToJson(LotteryPlayReq instance) =>
    <String, dynamic>{
      'lid': instance.lid,
      'total': instance.total,
      'data': instance.data,
    };
