import 'package:json_annotation/json_annotation.dart';
import 'package:l168/data/model/play_model.dart';

part 'home_model.g.dart';

@JsonSerializable()
class HomeModel {
  final String lnm;
  final double total;
  final int pid;
  final DateTime created;
  final bool repay;
  final List<PlayModel> data;

  HomeModel({
    required this.lnm,
    required this.total,
    required this.pid,
    required this.created,
    required this.repay,
    required this.data,
  });

  Map<String, dynamic> toJson() => _$HomeModelToJson(this);

  factory HomeModel.fromJson(Map<String, dynamic> json) =>
      _$HomeModelFromJson(json);

}
