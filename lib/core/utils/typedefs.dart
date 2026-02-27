import 'package:dartz/dartz.dart';
import 'package:order/core/errors/failures.dart';

typedef ResultFuture<T> = Future<Either<Failure, T>>;