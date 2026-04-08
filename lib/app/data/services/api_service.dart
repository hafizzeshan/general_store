import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response, FormData, MultipartFile;
import '../models/api_exception.dart';
import 'storage_service.dart';
import '../../../core/utils/logger.dart';

class ApiService extends GetxService {
  static const String baseUrl = 'http://13.236.146.72:8000/api/v1';

  late final Dio dio;
  final StorageService _storage = Get.find<StorageService>();

  @override
  void onInit() {
    super.onInit();
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = _storage.getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          Logger.debug('${options.method} ${options.path}', tag: 'API');
          handler.next(options);
        },
        onError: (error, handler) async {
          Logger.error(
            '${error.requestOptions.method} ${error.requestOptions.path} -> ${error.response?.statusCode}',
            tag: 'API',
            error: error.response?.data,
          );

          if (error.response?.statusCode == 401) {
            await _storage.clearAll();
            Get.offAllNamed('/sign-in');
          }
          handler.next(error);
        },
      ),
    );
  }

  ApiException _extractError(DioException e) {
    final data = e.response?.data;
    if (data is Map<String, dynamic>) {
      final message =
          data['detail']?.toString() ??
          data['message']?.toString() ??
          'Something went wrong.';
      final details = data['details'] is Map<String, dynamic>
          ? data['details'] as Map<String, dynamic>
          : null;
      return ApiException(
        message,
        details: details,
        statusCode: e.response?.statusCode,
      );
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return ApiException('Connection timed out. Please try again.');
    }
    if (e.type == DioExceptionType.connectionError) {
      return ApiException(
        'Cannot connect to server. Please check your connection.',
      );
    }
    return ApiException('Something went wrong. Please try again.');
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      return await dio.get(path, queryParameters: queryParameters);
    } on DioException catch (e) {
      throw _extractError(e);
    }
  }

  Future<Response> post(String path, {dynamic data}) async {
    try {
      return await dio.post(path, data: data);
    } on DioException catch (e) {
      throw _extractError(e);
    }
  }

  Future<Response> patch(String path, {dynamic data}) async {
    try {
      return await dio.patch(path, data: data);
    } on DioException catch (e) {
      throw _extractError(e);
    }
  }

  Future<Response> put(String path, {dynamic data}) async {
    try {
      return await dio.put(path, data: data);
    } on DioException catch (e) {
      throw _extractError(e);
    }
  }

  Future<Response> delete(String path) async {
    try {
      return await dio.delete(path);
    } on DioException catch (e) {
      throw _extractError(e);
    }
  }
}
