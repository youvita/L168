import 'package:json_annotation/json_annotation.dart';
import 'package:l168/data/model/profile_model.dart';
part 'sign_in_res.g.dart';

@JsonSerializable(explicitToJson: true)
class SignInRes {
  final String accessToken;
  final String refreshToken;
  final int? expire;
  final int? refreshExpire;
  final ProfileModel? profile;

  SignInRes(this.accessToken, this.refreshToken, this.expire, this.refreshExpire, this.profile);

  factory SignInRes.fromJson(Map<String, dynamic> json) => _$SignInResFromJson(json);

  Map<String, dynamic> toJson() => _$SignInResToJson(this);

}