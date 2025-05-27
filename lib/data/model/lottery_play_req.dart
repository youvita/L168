
import 'package:json_annotation/json_annotation.dart';
import 'package:l168/data/model/play_model.dart';

part 'lottery_play_req.g.dart';

@JsonSerializable()
class LotteryPlayReq {

  int lid;
  double total;
  List<PlayModel> data;

  LotteryPlayReq({
    required this.lid, required this.total, required this.data,
  });

  Map<String, dynamic> toJson() => _$LotteryPlayReqToJson(this);

}