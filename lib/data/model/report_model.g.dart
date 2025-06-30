// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportModel _$ReportModelFromJson(Map<String, dynamic> json) => ReportModel(
  (json['agencyAmount'] as num).toInt(),
  (json['agencyTotal'] as num).toDouble(),
  (json['myAmount'] as num).toInt(),
  (json['myTotal'] as num).toDouble(),
  (json['agencies'] as List<dynamic>)
      .map((e) => AgencyReportModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ReportModelToJson(ReportModel instance) =>
    <String, dynamic>{
      'agencyAmount': instance.agencyAmount,
      'agencyTotal': instance.agencyTotal,
      'myAmount': instance.myAmount,
      'myTotal': instance.myTotal,
      'agencies': instance.agencies,
    };
