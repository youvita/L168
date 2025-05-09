import 'package:l168/data/network/api_result.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

import '../model/refresh_token_req.dart';
import '../model/result_res_model.dart';
import '../model/sign_in_req.dart';
import '../network/base_response.dart';

part 'rest_client.g.dart';

@RestApi()
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  /*@POST('sign-in')
  Future<ApiResult> login(@Body() SigInReq req);

  @POST('refresh-token')
  Future<Object> getRefreshToken(@Body() RefreshTokenReq req);*/

  @GET('playlist')
  Future<ApiResult> getPlaylist(@Query('page') int page, @Query('size') int size, @Query('date') String date);

  @GET('lottery-result')
  Future<BaseResponse<List<ResultResModel>>> getResult(@Query('date') String date);

}