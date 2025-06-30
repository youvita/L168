// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'agency_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AgencyReportModel _$AgencyReportModelFromJson(Map<String, dynamic> json) =>
    AgencyReportModel(
      (json['uid'] as num).toInt(),
      json['name'] as String,
      (json['total'] as num).toDouble(),
      (json['amount'] as num).toInt(),
    );

Map<String, dynamic> _$AgencyReportModelToJson(AgencyReportModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'name': instance.name,
      'total': instance.total,
      'amount': instance.amount,
    };
