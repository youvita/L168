
import 'package:l168/data/model/lottery_model.dart';
import 'package:l168/data/model/profile_model.dart';

abstract class AppStorage {

  void setLotteries(List<LotteryModel> list);
  Future<List<LotteryModel>?> getLotteries();

  void setProfile(ProfileModel? profile);
  Future<ProfileModel?> getProfile();

  void setAccessToken(String token);
  Future<String?> getAccessToken();

  void setRefreshToken(String token);
  Future<String?> getRefreshToken();

  void clearData();

}