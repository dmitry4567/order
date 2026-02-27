class OrderEntity {
  final int orderId;
  final String status;
  final String? paymentUrl;

  const OrderEntity({
    required this.orderId,
    required this.status,
    required this.paymentUrl,
  });
}
