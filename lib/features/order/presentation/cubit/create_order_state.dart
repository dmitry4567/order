part of 'create_order_cubit.dart';

enum CreateOrderStatus { initial, loading, success, error }

class CreateOrderState extends Equatable {
  const CreateOrderState({
    required this.status,
    this.createdOrder,
    this.errorMessage,
  });

  final CreateOrderStatus status;
  final OrderEntity? createdOrder;
  final String? errorMessage;

  bool get isLoading => status == CreateOrderStatus.loading;
  bool get isSuccess => status == CreateOrderStatus.success;

  const CreateOrderState.initial() : this(status: CreateOrderStatus.initial);

  CreateOrderState copyWith({
    CreateOrderStatus? status,
    OrderEntity? createdOrder,
    String? errorMessage,
  }) {
    return CreateOrderState(
      status: status ?? this.status,
      createdOrder: createdOrder ?? this.createdOrder,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, createdOrder, errorMessage];
}
