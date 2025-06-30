import 'package:json_annotation/json_annotation.dart';
part 'agency_report_model.g.dart';

@JsonSerializable()
class AgencyReportModel {

  final int uid;
  final String name;
  final double total;
  final int amount;

  AgencyReportModel(this.uid, this.name, this.total, this.amount);

  factory AgencyReportModel.fromJson(Map<String, dynamic> json) => _$AgencyReportModelFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyReportModelToJson(this);

}