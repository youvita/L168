import 'dart:convert';

SigInReq sigInReqFromJson(String str) => SigInReq.fromJson(json.decode(str));

String sigInReqToJson(SigInReq data) => json.encode(data.toJson());

class SigInReq {
  String username;
  String password;

  SigInReq({
    required this.username,
    required this.password,
  });

  factory SigInReq.fromJson(Map<String, dynamic> json) => SigInReq(
    username: json["username"],
    password: json["password"],
  );

  Map<String, dynamic> toJson() => {
    "username": username,
    "password": password,
  };
}
