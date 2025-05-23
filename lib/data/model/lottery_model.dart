import 'package:json_annotation/json_annotation.dart';
part 'lottery_model.g.dart';

@JsonSerializable()
class LotteryModel {
  final int lid; // Typically IDs are final once set
  final String lnm;
  final int closedH;
  final int closedM;
  final int status; // Status might also be final depending on usage
  final int ord; // Order might also be final

  LotteryModel(
    this.lid,
    this.lnm,
    this.closedH,
    this.closedM,
    this.status,
    this.ord,
  );

  factory LotteryModel.fromJson(Map<String, dynamic> json) => _$LotteryModelFromJson(json);

  Map<String, dynamic> toJson() => _$LotteryModelToJson(this);

}