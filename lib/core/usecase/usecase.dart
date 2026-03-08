import 'package:world_weather/core/utils/type_def.dart';

abstract class UseWithParams<Type, Params> {
  UseWithParams();
  ResultFuture<Type> call(Params params);
}

abstract class UseWithOutParams<Type> {
  UseWithOutParams();
  ResultFuture<Type> call();
}
