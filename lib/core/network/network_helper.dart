part of 'network.dart';

class NetworkHelper {
  factory NetworkHelper() => instance;

  NetworkHelper._() : _dio = _configureDio();

  late final Dio _dio;

  static final NetworkHelper instance = NetworkHelper._();

//  ! Configuring Dio
  static Dio _configureDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: WEATHER_BASE_URL,
        receiveDataWhenStatusError: true,
        // connectTimeout: const Duration(seconds: 5),
      ),
    );

    if (!kReleaseMode) {
      // ! Using PrettyDioLogger to log requests and responses in debug mode
      // ! This is useful for debugging and development purposes
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
        ),
      );
    }

    // ! Using InterceptorsWrapper to log requests and responses
    // ! This is useful for debugging and development purposes
    final logInterceptor = InterceptorsWrapper(
      onRequest: (options, handler) {
        if (kDebugMode) log('Request: ${options.method} ${options.path}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        if (kDebugMode) {
          log('Response: ${response.statusCode} ${response.data}');
        }
        return handler.next(response);
      },
      onError: (error, handler) {
        ErrorHandler.handle(error).failure!;
        return handler.next(error);
      },
    );
    dio.interceptors.add(logInterceptor);

    return dio;
  }

// ! Using this method to make a (Get Request) to the server
  Future<Response> get({
    required String endPoint,
    Map<String, dynamic>? params,
  }) async {
    final response = await _dio.get<dynamic>(endPoint, queryParameters: params);
    return response;
  }
}
