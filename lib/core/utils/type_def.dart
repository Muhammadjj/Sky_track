import 'package:fpdart/fpdart.dart';
import 'package:world_weather/core/network/network.dart';

typedef ResultFuture<T> = Future<Either<Failure, T>>;
