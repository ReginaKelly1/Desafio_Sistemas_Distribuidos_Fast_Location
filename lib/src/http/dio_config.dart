import 'package:dio/dio.dart';

class DioConfig {
  static const String baseUrl = 'https://viacep.com.br/ws';
  static const int connectTimeout = 30000; // 30 segundos
  static const int receiveTimeout = 30000; // 30 segundos

  static Dio createDio() {
    final dio = Dio();
    
    // Configurações básicas
    dio.options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );

    // Interceptors para logging (opcional)
    if (const bool.fromEnvironment('dart.vm.product') == false) {
      dio.interceptors.add(
        LogInterceptor(
          request: true,
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
          responseBody: true,
          error: true,
        ),
      );
    }

    return dio;
  }

  // Singleton instance
  static Dio? _instance;
  static Dio get instance {
    _instance ??= createDio();
    return _instance!;
  }
}