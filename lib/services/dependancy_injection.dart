import 'package:aaba_soft_machine_test/services/api_services.dart';
import 'package:get_it/get_it.dart';

GetIt locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton<ApiService>(() => ApiService());
}

ApiService get apiServices => locator<ApiService>();
