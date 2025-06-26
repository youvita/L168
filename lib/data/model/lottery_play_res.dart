
import 'package:json_annotation/json_annotation.dart';
import 'package:l168/data/model/play_model.dart';

part 'lottery_play_res.g.dart';

@JsonSerializable()
class LotteryPlayRes {

  final int pid;
  final DateTime date;

  const LotteryPlayRes({
    required this.pid, required this.date,
  });

  Map<String, dynamic> toJson() => _$LotteryPlayResToJson(this);

  factory LotteryPlayRes.fromJson(Map<String, dynamic> json) => _$LotteryPlayResFromJson(json);

}