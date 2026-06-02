/// Wrapper for all API responses — keeps UI code clean
class ApiResponse<T> {
  final T? data;
  final String? message;
  final bool success;
  final int? statusCode;
  final List<T>? list;

  const ApiResponse._({
    this.data,
    this.message,
    this.success = true,
    this.statusCode,
    this.list,
  });

  factory ApiResponse.success(T data, {String? message, int? statusCode}) {
    return ApiResponse._(data: data, success: true, message: message, statusCode: statusCode);
  }

  factory ApiResponse.successList(List<T> list, {String? message}) {
    return ApiResponse._(list: list, success: true, message: message);
  }

  factory ApiResponse.error(String message, {int? statusCode}) {
    return ApiResponse._(message: message, success: false, statusCode: statusCode);
  }

  @override
  String toString() =>
      'ApiResponse(success: $success, message: $message, data: $data)';
}
