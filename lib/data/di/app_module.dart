
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:l168/data/remote/rest_client.dart';

import '../remote/dio_client.dart';
import '../remote/public_rest_client.dart';
import '../storage/app_storage.dart';
import '../storage/app_storage_imp.dart';

final sl = GetIt.I;

final _url = "https://joint-reliably-liger.ngrok-free.app/l168/api/mobile/";
//final _url = "http://192.168.0.108:8081/api/mobile/";

AppStorage get storage => sl.get<AppStorage>();
RestClient get restClient => sl.get<RestClient>();
PublicRestClient get publicRestClient => sl.get<PublicRestClient>();
Dio dio = DioClient().buildDioClient(_url);

Future initLocator() async {
  sl.registerLazySingleton<AppStorage>(
          () => AppStorageImp()
  );

  final dio = DioClient().buildDioClient(_url);
  sl.registerLazySingleton<RestClient>(
          () => RestClient(dio)
  );

  final dioPublic = DioClient().buildPublicDioClient(_url);
  sl.registerLazySingleton<PublicRestClient>(
          () => PublicRestClient(dioPublic)
  );
}