class ErrorModel {
  const ErrorModel({
    required this.statusCode,
    required this.errMessage,
  });

  final int? statusCode;
  final String errMessage;

  factory ErrorModel.fromJson(Map<String, dynamic> jsonData) {
    return ErrorModel(
      statusCode: jsonData['status'] as int?,
      errMessage: (jsonData['message'] ?? jsonData['error'] ?? 'Unknown error')
          .toString(),
    );
  }
}

class ServerException implements Exception {
  const ServerException({required this.errModel});

  final ErrorModel errModel;

  String get message => errModel.errMessage;
}
