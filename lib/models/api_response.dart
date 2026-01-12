class ApiResponse<T> {
  final String status;
  final String message;
  final int statusCode;
  final T? data;
  final List<ApiError>? errors;

  ApiResponse({
    required this.status,
    required this.message,
    required this.statusCode,
    this.data,
    this.errors,
  });

  factory ApiResponse.success({
    required T data,
    String message = 'Success',
  }) {
    return ApiResponse(
      status: 'success',
      message: message,
      statusCode: 200,
      data: data,
    );
  }

  factory ApiResponse.error({
    required String message,
    int statusCode = 400,
    List<ApiError>? errors,
  }) {
    return ApiResponse(
      status: 'error',
      message: message,
      statusCode: statusCode,
      errors: errors,
    );
  }
}

class ApiError {
  final String field;
  final String message;

  ApiError({
    required this.field,
    required this.message,
  });
}
