import 'package:json_annotation/json_annotation.dart';
part 'api_result.g.dart';

/// Adding all API success/error response in to this generic class
@JsonSerializable(/*genericArgumentFactories: true*/)
class ApiResult {

  dynamic data;
  String message;
  bool succeed;

  ApiResult(this.data, this.message, this.succeed);

  factory ApiResult.fromJson(Map<String, dynamic> json) => _$ApiResultFromJson(json);

  Map<String, dynamic> toJson() => _$ApiResultToJson(this);

}