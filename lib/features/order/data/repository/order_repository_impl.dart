import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:order/core/errors/exceptions.dart';
import 'package:order/core/errors/failures.dart';
import 'package:order/core/api/network_info.dart';
import 'package:order/core/utils/typedefs.dart';
import 'package:order/features/order/data/datasource/order_remote_datasource.dart';
import 'package:order/features/order/data/mapper/created_order_mapper.dart';
import 'package:order/features/order/domain/entitiy/order.dart';
import 'package:order/features/order/domain/repository/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final NetworkInfo networkInfo;
  final OrderRemoteDataSource remoteDataSource;

  const OrderRepositoryImpl({
    required this.networkInfo,
    required this.remoteDataSource,
  });

  @override
  ResultFuture<OrderEntity> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    if (!await networkInfo.isConnected) {
      return Left(NoInternetFailure());
    }

    try {
      final order = await remoteDataSource.createOrder(
        userId: userId,
        serviceId: serviceId,
      );

      final result = CreatedOrderMapper.toEntity(order);

      return Right(result);
    } on DioException catch (e) {
      return Left(ApiFailure.fromDioException(e));
    } on APIException catch (e) {
      return Left(ApiFailure.fromException(e));
    }
  }
}
