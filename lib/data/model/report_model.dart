import 'package:json_annotation/json_annotation.dart';
import 'package:l168/data/model/agency_report_model.dart';
part 'report_model.g.dart';

@JsonSerializable()
class ReportModel {

  final int agencyAmount;
  final double agencyTotal;
  final int myAmount;
  final double myTotal;
  final List<AgencyReportModel> agencies;

  ReportModel(this.agencyAmount, this.agencyTotal, this.myAmount, this.myTotal, this.agencies);

  factory ReportModel.fromJson(Map<String, dynamic> json) => _$ReportModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportModelToJson(this);

}