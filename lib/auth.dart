import 'package:dio/dio.dart';

class AuthService {
  final Dio _dio = Dio();
  final String _baseUrl = 'https://dummyjson.com/auth';

  Future<Map<String, dynamic>> loginUser(String username, String password) async {
    final String trimmedUsername = username.trim();
    final String trimmedPassword = password.trim();

    if (trimmedUsername.isEmpty || trimmedPassword.isEmpty) {
      throw DioException(
        requestOptions: RequestOptions(path: '$_baseUrl/login'),
        type: DioExceptionType.badResponse,
        error: 'Username and password cannot be empty.',
        message: 'Username and password cannot be empty.',
      );
    }

    try {
      final response = await _dio.post(
        '$_baseUrl/login',
        data: {
          'username': trimmedUsername,
          'password': trimmedPassword,
        },
        options: Options(
          contentType: 'application/json',
        ),
      );

      if (response.statusCode == 200) {
        return response.data as Map<String, dynamic>;
      }

      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        type: DioExceptionType.badResponse,
        error: 'Authentication failed with status code ${response.statusCode}',
      );

    } on DioException catch (e) {
      print('--- DioException Details ---');
      print('Status Code: ${e.response?.statusCode}');
      print('Error Type: ${e.type}');
      print('Data: ${e.response?.data}');
      print('--------------------------');

      rethrow;
    }
  }
}