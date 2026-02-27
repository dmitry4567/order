import 'package:order/core/utils/typedefs.dart';
import 'package:order/features/order/domain/entitiy/order.dart';

abstract class OrderRepository {
  ResultFuture<OrderEntity> createOrder({
    required int userId,
    required int serviceId,
  });
}
