
import 'package:get_it/get_it.dart';
import 'package:l168/data/remote/rest_client.dart';

import '../remote/dio_client.dart';
import '../remote/public_rest_client.dart';
import '../storage/app_storage.dart';
import '../storage/app_storage_imp.dart';

final sl = GetIt.I;

AppStorage get storage => sl.get<AppStorage>();
RestClient get restClient => sl.get<RestClient>();
PublicRestClient get publicRestClient => sl.get<PublicRestClient>();

Future initLocator() async {
  sl.registerLazySingleton<AppStorage>(
          () => AppStorageImp()
  );

  final dio = DioClient().buildDioClient("http://192.168.0.102:8081/api/mobile/");
  sl.registerLazySingleton<RestClient>(
          () => RestClient(dio)
  );

  final dioPublic = DioClient().buildPublicDioClient("http://192.168.0.102:8081/api/mobile/");
  sl.registerLazySingleton<PublicRestClient>(
          () => PublicRestClient(dioPublic)
  );
}