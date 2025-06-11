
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

  final url = "https://l168-api.onrender.com/api/mobile/";
  //final url = "http://192.168.0.103:8081/api/mobile/";

  final dio = DioClient().buildDioClient(url);
  sl.registerLazySingleton<RestClient>(
          () => RestClient(dio)
  );

  final dioPublic = DioClient().buildPublicDioClient(url);
  sl.registerLazySingleton<PublicRestClient>(
          () => PublicRestClient(dioPublic)
  );
}