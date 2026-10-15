// Model classes for the error response
class GraphQLErrorResponse {
  final List<GraphQLError> errors;
  final dynamic data;

  GraphQLErrorResponse({
    required this.errors,
    this.data,
  });

  factory GraphQLErrorResponse.fromJson(Map<String, dynamic> json) {
    return GraphQLErrorResponse(
      errors: (json['errors'] as List)
          .map((e) => GraphQLError.fromJson(e))
          .toList(),
      data: json['data'],
    );
  }
}

class GraphQLError {
  final String message;
  final List<ErrorLocation>? locations;
  final List<String>? path;
  final ErrorExtensions? extensions;

  GraphQLError({
    required this.message,
    this.locations,
    this.path,
    this.extensions,
  });

  factory GraphQLError.fromJson(Map<String, dynamic> json) {
    return GraphQLError(
      message: json['message'] ?? '',
      locations: json['locations'] != null
          ? (json['locations'] as List)
              .map((e) => ErrorLocation.fromJson(e))
              .toList()
          : null,
      path: json['path'] != null ? List<String>.from(json['path']) : null,
      extensions: json['extensions'] != null
          ? ErrorExtensions.fromJson(json['extensions'])
          : null,
    );
  }
}

class ErrorLocation {
  final int line;
  final int column;

  ErrorLocation({required this.line, required this.column});

  factory ErrorLocation.fromJson(Map<String, dynamic> json) {
    return ErrorLocation(
      line: json['line'],
      column: json['column'],
    );
  }
}

class ErrorExtensions {
  final int? errorStatus;
  final String? errorCode;

  ErrorExtensions({this.errorStatus, this.errorCode});

  factory ErrorExtensions.fromJson(Map<String, dynamic> json) {
    return ErrorExtensions(
      errorStatus: json['errorStatus'],
      errorCode: json['errorCode'],
    );
  }
}

// Exception class for better error handling
class GraphQLException implements Exception {
  final String message;
  final int? statusCode;
  final String? errorCode;

  GraphQLException({
    required this.message,
    this.statusCode,
    this.errorCode,
  });

  @override
  String toString() => message;
}
