
import 'package:json_annotation/json_annotation.dart';
import 'package:l168/data/model/result_model.dart';
part 'result_res_model.g.dart';

@JsonSerializable()
class ResultResModel {
  final int lid;
  final String lnm;
  final List<ResultModel> result;

  ResultResModel(this.lid, this.lnm, this.result);

  factory ResultResModel.fromJson(Map<String, dynamic> json) => _$ResultResModelFromJson(json);

  Map<String, dynamic> toJson() => _$ResultResModelToJson(this);

}