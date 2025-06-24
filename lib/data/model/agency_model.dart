import 'package:json_annotation/json_annotation.dart';
part 'agency_model.g.dart';

@JsonSerializable()
class AgencyModel {

  final int uid;
  final String name;
  final String phone;
  final int status;

  AgencyModel(this.uid, this.name, this.phone, this.status);

  factory AgencyModel.fromJson(Map<String, dynamic> json) => _$AgencyModelFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyModelToJson(this);

}