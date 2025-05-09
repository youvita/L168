
import 'package:json_annotation/json_annotation.dart';

part 'refresh_token_req.g.dart';

@JsonSerializable()
class RefreshTokenReq {
  String refreshToken;

  RefreshTokenReq({
    required this.refreshToken,
  });

  Map<String, dynamic> toJson() => _$RefreshTokenReqToJson(this);

}