import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/features/order/presentation/cubit/create_order_cubit.dart';
import 'package:order/features/order/presentation/page/order.dart';
import 'injection_container.dart' as di;

void main() async {
  di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: BlocProvider(
        create: (context) => di.sl<CreateOrderCubit>(),
        child: OrderScreen(),
      ),
    );
  }
}
