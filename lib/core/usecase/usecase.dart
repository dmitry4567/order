import 'package:order/core/utils/typedefs.dart';

abstract class UseCase<T, Params> {
  Future<T> call(Params params);
}

abstract class UseCaseWithParams<T, Params> {
  const UseCaseWithParams();

  ResultFuture<T> call(Params params);
}

class NoParams {}

abstract class UseCaseWithoutParams<T> {
  const UseCaseWithoutParams();

  ResultFuture<T> call();
}
