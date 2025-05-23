import 'package:json_annotation/json_annotation.dart';
part 'channel_model.g.dart';

@JsonSerializable()
class ChannelModel {
  final int id;
  final int cpid;
  final String cnm;
  final String org;
  final int digit2;
  final int digit3;
  final int digit4;
  final bool display;

  const ChannelModel({ // Use const constructor if all fields are final
    required this.id,
    required this.cpid,
    required this.cnm,
    required this.org,
    required this.digit2,
    required this.digit3,
    required this.digit4,
    required this.display,
  });

  factory ChannelModel.fromJson(Map<String, dynamic> json) => _$ChannelModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChannelModelToJson(this);

}