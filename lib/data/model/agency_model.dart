import 'package:json_annotation/json_annotation.dart';
part 'agency_model.g.dart';

@JsonSerializable()
class AgencyModel {

  int? uid;
  String name;
  String phone;
  String? password;
  int status;
  String? addr;

  AgencyModel(this.uid, this.name, this.phone, this.password, this.status, this.addr);

  factory AgencyModel.fromJson(Map<String, dynamic> json) => _$AgencyModelFromJson(json);

  Map<String, dynamic> toJson() => _$AgencyModelToJson(this);

}