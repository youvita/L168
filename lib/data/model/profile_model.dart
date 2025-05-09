
import 'package:json_annotation/json_annotation.dart';
part 'profile_model.g.dart';

@JsonSerializable()
class ProfileModel {
  final int uid;
  final String name;
  final String phone;
  final int status;
  final int role;
  final bool temp;
  ProfileModel(this.uid, this.name, this.phone, this.status, this.role, this.temp);

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);

}