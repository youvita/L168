import 'package:l168/data/model/agency_model.dart';
import 'package:l168/data/model/home_model.dart';
import 'package:l168/data/model/lottery_model.dart';
import 'package:l168/data/model/report_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

import '../model/channel_model.dart';
import '../model/lottery_play_req.dart';
import '../model/lottery_play_res.dart';
import '../model/result_model.dart';
import '../model/result_res_model.dart';
import '../network/base_response.dart';

part 'rest_client.g.dart';

@RestApi()
abstract class RestClient {
  factory RestClient(Dio dio, {String baseUrl}) = _RestClient;

  @GET('playlist')
  Future<BaseResponse<List<HomeModel>>> getPlaylist(
    @Query('page') int page,
    @Query('size') int size,
    @Query('date') String date,
    @Query('agencyId') int? agencyId,
  );

  @GET('lottery-result')
  Future<BaseResponse<List<ResultResModel>>> getResult(
    @Query('date') String date,
  );

  @GET('lotteries')
  Future<BaseResponse<List<LotteryModel>>> getLotteries();

  @POST('lottery-update')
  Future<BaseResponse<dynamic>> updateLottery(@Body() LotteryModel model);

  @GET("channels")
  Future<BaseResponse<List<ChannelModel>>> getChannelByLotteryId(
    @Query("lid") int lid,
  );

  @POST("channel-dis/{cid}")
  Future<BaseResponse<dynamic>> toggleChannel(@Path("cid") int cid);

  @POST("lottery-play")
  Future<BaseResponse<LotteryPlayRes>> lotteryPlay(@Body() LotteryPlayReq body);

  @GET("agencies")
  Future<BaseResponse<List<AgencyModel>>> getAgencies();

  @POST('update-result')
  Future<BaseResponse<int>> updateResult(@Body() ResultModel body);

  @GET('admin-report')
  Future<BaseResponse<ReportModel>> getReport(
    @Query('year') int year,
    @Query('month') int month,
    @Query('day') int day,
  );

  @PUT('agency-status/{uid}')
  Future<BaseResponse<int>> changeAgencyStatus(@Path('uid') int uid);

  @POST('agency-save')
  Future<BaseResponse<int>> saveAgency(@Body() AgencyModel obj);
}
