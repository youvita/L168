
import 'dart:convert';

import 'package:l168/data/model/lottery_model.dart';
import 'package:l168/data/model/profile_model.dart';
import 'package:l168/data/storage/app_storage.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:l168/key/app_key.dart';

class AppStorageImp extends AppStorage {

  final storage = FlutterSecureStorage();

  @override
  Future<void> setLotteries(List<LotteryModel> list) async {
    String encodedJson = jsonEncode(list);
    await storage.write(key: AppKey.lotteries, value: encodedJson);
  }

  @override
  Future<List<LotteryModel>?> getLotteries() async {
    String? jsonString = await storage.read(key: AppKey.lotteries);
    var tagObjsJson = jsonDecode(jsonString!) as List;
    List<LotteryModel> tagObjs = tagObjsJson.map((tagJson) => LotteryModel.fromJson(tagJson)).toList();
    return tagObjs;
  }

  @override
  Future<void> setAccessToken(String token) async {
    await storage.write(key: AppKey.accessToken, value: token);
  }

  @override
  Future<String?> getAccessToken() async {
    return await storage.read(key: AppKey.accessToken);
  }

  @override
  Future<void> setRefreshToken(String token) async {
    await storage.write(key: AppKey.refreshToken, value: token);
  }

  @override
  Future<String?> getRefreshToken() async {
    return await storage.read(key: AppKey.refreshToken);
  }

  @override
  void clearData() {
    storage.deleteAll();
  }

  @override
  Future<ProfileModel?> getProfile() async {
    String? jsonString = await storage.read(key: AppKey.profile);
    ProfileModel profile = ProfileModel.fromJson(jsonDecode(jsonString??'{}'));
    return profile;
  }

  @override
  void setProfile(ProfileModel? profile) async {
    await storage.write(key: AppKey.profile, value: jsonEncode.call(profile));
  }

}