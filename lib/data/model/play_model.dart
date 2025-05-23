import 'package:json_annotation/json_annotation.dart';
part 'play_model.g.dart';

@JsonSerializable()
class PlayModel {
  final int cpid;
  final String num1;
  final String? num2;
  final double price;
  final int quantity;
  final String detail;
  final int ord;
  final String? cnm;

  const PlayModel({ // Use const constructor if all fields are final
    required this.cpid,
    required this.num1,
    required this.num2,
    required this.price,
    required this.quantity,
    required this.detail,
    required this.ord,
    required this.cnm,
  });

  factory PlayModel.fromJson(Map<String, dynamic> json) => _$PlayModelFromJson(json);

  Map<String, dynamic> toJson() => _$PlayModelToJson(this);

}