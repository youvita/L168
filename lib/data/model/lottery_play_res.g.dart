// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lottery_play_res.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LotteryPlayRes _$LotteryPlayResFromJson(Map<String, dynamic> json) =>
    LotteryPlayRes(
      pid: (json['pid'] as num).toInt(),
      date: DateTime.parse(json['date'] as String),
    );

Map<String, dynamic> _$LotteryPlayResToJson(LotteryPlayRes instance) =>
    <String, dynamic>{
      'pid': instance.pid,
      'date': instance.date.toIso8601String(),
    };
