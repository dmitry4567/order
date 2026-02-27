import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:order/core/api/api_client.dart';
import 'package:order/core/errors/exceptions.dart';
import 'package:order/features/order/data/model/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<OrderModel> createOrder({required int userId, required int serviceId});
}

class OrderRemoteDataSourceImpl implements OrderRemoteDataSource {
  final ApiClient apiClient;

  const OrderRemoteDataSourceImpl({required this.apiClient});

  @override
  Future<OrderModel> createOrder({
    required int userId,
    required int serviceId,
  }) async {
    final data = {"user_id": userId, "service_id": serviceId};

    final response = await apiClient.post(
      "api/orders",
      data: jsonEncode(data),
      options: Options(),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.data);

      return OrderModel.fromJson(json);
    }

    throw APIException(
      message: 'Unexpected response: ${response.statusCode}',
      statusCode: response.statusCode ?? 0,
    );
  }
}
