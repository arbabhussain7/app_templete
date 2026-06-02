import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart' hide Response, FormData;
import '../storage/local_storage.dart';
import '../error/exceptions.dart';
import '../../config/constants/app_constants.dart';
import '../../config/constants/app_strings.dart';

/// ─────────────────────────────────────────────────────────────
///  CENTRALIZED API CLIENT
///  All GET / POST / PUT / PATCH / DELETE go through here.
///  Just change AppConstants.baseUrl to point to any API.
/// ─────────────────────────────────────────────────────────────
class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(milliseconds: AppConstants.connectTimeout),
        receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeout),
        sendTimeout: const Duration(milliseconds: AppConstants.sendTimeout),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    _dio.interceptors.addAll([
      _AuthInterceptor(),
      _LogInterceptor(),
      _ErrorInterceptor(),
    ]);
  }

  // ─── GET ────────────────────────────────────────────────────
  Future<dynamic> get(
    String url, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.get(
        url,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // ─── POST ───────────────────────────────────────────────────
  Future<dynamic> post(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // ─── PUT ────────────────────────────────────────────────────
  Future<dynamic> put(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.put(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // ─── PATCH ──────────────────────────────────────────────────
  Future<dynamic> patch(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.patch(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // ─── DELETE ─────────────────────────────────────────────────
  Future<dynamic> delete(
    String url, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      final response = await _dio.delete(
        url,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // ─── MULTIPART / FILE UPLOAD ─────────────────────────────────
  Future<dynamic> uploadFile(
    String url, {
    required FormData formData,
    Function(int, int)? onSendProgress,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
        onSendProgress: onSendProgress,
      );
      return response.data;
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  // ─── Error Handler ───────────────────────────────────────────
  Exception _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return TimeoutException(message: AppStrings.requestTimeout);

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;
        final message = _extractErrorMessage(error.response?.data) ??
            AppStrings.somethingWentWrong;
        if (statusCode == 401) return UnauthorizedException(message: message);
        if (statusCode == 404) return NotFoundException(message: message);
        return ServerException(message: message, statusCode: statusCode);

      case DioExceptionType.cancel:
        return ServerException(message: 'Request cancelled');

      case DioExceptionType.connectionError:
        return NetworkException(message: AppStrings.noInternet);

      default:
        return ServerException(
          message: error.message ?? AppStrings.somethingWentWrong,
        );
    }
  }

  String? _extractErrorMessage(dynamic data) {
    if (data == null) return null;
    if (data is Map) {
      return data['message'] as String? ??
          data['error'] as String? ??
          data['msg'] as String?;
    }
    return null;
  }
}

// ─── Auth Interceptor ────────────────────────────────────────
class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Safely get storage; if not registered yet, skip token injection
    try {
      final storage = Get.find<LocalStorage>();
      final token = storage.token;
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    } catch (_) {}
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Token expired → optionally refresh token here
      // For now, clear session and navigate to login
      try {
        final storage = Get.find<LocalStorage>();
        await storage.clearSession();
      } catch (_) {}
    }
    handler.next(err);
  }
}

// ─── Log Interceptor ─────────────────────────────────────────
class _LogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (kDebugMode) {
      print('┌── REQUEST ──────────────────────────────────');
    }
    if (kDebugMode) {
      print('│ ${options.method} ${options.uri}');
    }
    // ignore: curly_braces_in_flow_control_structures
    if (options.data != null) if (kDebugMode) {
      print('│ Body: ${options.data}');
    }
    if (options.queryParameters.isNotEmpty)
      // ignore: curly_braces_in_flow_control_structures
      if (kDebugMode) {
        print('│ Query: ${options.queryParameters}');
      }
    if (kDebugMode) {
      print('└─────────────────────────────────────────────');
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (kDebugMode) {
      print('┌── RESPONSE ─────────────────────────────────');
    }
    if (kDebugMode) {
      print('│ ${response.statusCode} ${response.requestOptions.uri}');
    }
    if (kDebugMode) {
      print('│ Data: ${response.data.toString().substring(0, response.data.toString().length.clamp(0, 200))}...');
    }
    if (kDebugMode) {
      print('└─────────────────────────────────────────────');
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (kDebugMode) {
      print('┌── ERROR ────────────────────────────────────');
    }
    if (kDebugMode) {
      print('│ ${err.response?.statusCode} ${err.requestOptions.uri}');
    }
    if (kDebugMode) {
      print('│ Message: ${err.message}');
    }
    if (kDebugMode) {
      print('└─────────────────────────────────────────────');
    }
    handler.next(err);
  }
}

// ─── Error Interceptor ───────────────────────────────────────
class _ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Global error handling (e.g. show snackbar)
    handler.next(err);
  }
}
