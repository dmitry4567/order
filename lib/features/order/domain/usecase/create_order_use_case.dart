import 'package:order/core/usecase/usecase.dart';
import 'package:order/core/utils/typedefs.dart';
import 'package:order/features/order/domain/entitiy/order.dart';
import 'package:order/features/order/domain/repository/order_repository.dart';

class CreateOrderUseCase
    implements UseCaseWithParams<OrderEntity, CreateOrderUseCaseParams> {
  final OrderRepository repository;

  const CreateOrderUseCase({required this.repository});

  @override
  ResultFuture<OrderEntity> call(CreateOrderUseCaseParams params) {
    return repository.createOrder(
      userId: params.userId,
      serviceId: params.serviceId,
    );
  }
}

class CreateOrderUseCaseParams {
  final int userId;
  final int serviceId;

  const CreateOrderUseCaseParams({
    required this.userId,
    required this.serviceId,
  });
}
