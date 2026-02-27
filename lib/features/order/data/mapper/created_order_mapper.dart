import 'package:order/features/order/data/model/order_model.dart';
import 'package:order/features/order/domain/entitiy/order.dart';

class CreatedOrderMapper {
  static OrderEntity toEntity(OrderModel model) {
    return OrderEntity(
      orderId: model.orderId,
      status: model.status,
      paymentUrl: model.paymentUrl,
    );
  }
}
