import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/features/order/presentation/cubit/create_order_cubit.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Demo Home Page')),
      body: Center(
        child: BlocBuilder<CreateOrderCubit, CreateOrderState>(
          builder: (context, state) {
            return Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 40),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (state.status == CreateOrderStatus.error &&
                      state.errorMessage != null) ...[
                    Text(
                      "Error: ${state.errorMessage}",
                      textAlign: TextAlign.center,
                    ),
                  ],
                  if (state.isSuccess &&
                      state.createdOrder != null) ...[
                    Text(
                      "Data: ${state.createdOrder}",
                      textAlign: TextAlign.center,
                    ),
                  ],
                  SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: state.isLoading
                        ? null
                        : () {
                            context.read<CreateOrderCubit>().submitOrder(
                              userId: 1,
                              serviceId: 1,
                            );
                          },
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(
                        Colors.black,
                      ),
                    ),
                    child: state.isLoading
                        ? SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            "Создать заказ",
                            style: TextStyle(color: Colors.white),
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
