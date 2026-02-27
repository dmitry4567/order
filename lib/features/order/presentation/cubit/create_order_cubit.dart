import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:order/features/order/domain/entitiy/order.dart';
import 'package:order/features/order/domain/usecase/create_order_use_case.dart';

part 'create_order_state.dart';

class CreateOrderCubit extends Cubit<CreateOrderState> {
  final CreateOrderUseCase createOrderUseCase;

  CreateOrderCubit({required this.createOrderUseCase})
    : super(CreateOrderState.initial());

  Future<void> submitOrder({
    required int userId,
    required int serviceId,
  }) async {
    emit(state.copyWith(status: CreateOrderStatus.loading, errorMessage: null));

    final result = await createOrderUseCase(
      CreateOrderUseCaseParams(userId: userId, serviceId: serviceId),
    );

    result.fold(
      (error) => emit(
        state.copyWith(
          status: CreateOrderStatus.error,
          errorMessage: error.message,
        ),
      ),
      (createdOrder) => emit(
        state.copyWith(
          status: CreateOrderStatus.success,
          createdOrder: createdOrder,
          errorMessage: null,
        ),
      ),
    );
  }
}
