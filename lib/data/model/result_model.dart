
import 'package:json_annotation/json_annotation.dart';
part 'result_model.g.dart';

@JsonSerializable()
class ResultModel {
  final int? crid;
  final int lid;
  final int cid;
  final String date;
  final String? digit2;
  final String? digit3;
  final String cnm;
  final bool multi;

  ResultModel(this.crid, this.lid, this.cid, this.date, this.digit2, this.digit3, this.cnm, this.multi);

  factory ResultModel.fromJson(Map<String, dynamic> json) => _$ResultModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResultModelToJson(this);

}