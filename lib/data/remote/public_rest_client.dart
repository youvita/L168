import 'package:l168/data/network/api_result.dart';
import 'package:l168/data/network/base_response.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

import '../model/refresh_token_req.dart';
import '../model/sign_in_req.dart';
import '../model/sign_in_res.dart';

part 'public_rest_client.g.dart';

@RestApi()
abstract class PublicRestClient {
  factory PublicRestClient(Dio dio, {String baseUrl}) = _PublicRestClient;

  @POST('sign-in')
  Future<ApiResult> login(@Body() SigInReq req);

  @POST('refresh-token')
  Future<BaseResponse<SignInRes>> getRefreshToken(@Body() RefreshTokenReq req);

}