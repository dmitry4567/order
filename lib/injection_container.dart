import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:order/core/api/api_client.dart';
import 'package:order/core/constants/app_constants.dart';
import 'package:order/core/api/network_info.dart';
import 'package:order/features/order/data/datasource/order_remote_datasource.dart';
import 'package:order/features/order/data/repository/order_repository_impl.dart';
import 'package:order/features/order/domain/repository/order_repository.dart';
import 'package:order/features/order/domain/usecase/create_order_use_case.dart';
import 'package:order/features/order/presentation/cubit/create_order_cubit.dart';

final sl = GetIt.instance;

void init() {
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());
  sl.registerLazySingleton(() => Dio());
  sl.registerLazySingleton(() => ApiClient(dio: sl()));
  sl<ApiClient>().initialize(baseUrl: AppConstants.baseUrl);

  order();
}

void order() {
  sl.registerLazySingleton<OrderRemoteDataSource>(
    () => OrderRemoteDataSourceImpl(apiClient: sl()),
  );

  sl.registerLazySingleton<OrderRepository>(
    () => OrderRepositoryImpl(
      networkInfo: sl<NetworkInfo>(),
      remoteDataSource: sl(),
    ),
  );

  sl.registerLazySingleton(() => CreateOrderUseCase(repository: sl()));

  sl.registerFactory(() => CreateOrderCubit(createOrderUseCase: sl()));
}
