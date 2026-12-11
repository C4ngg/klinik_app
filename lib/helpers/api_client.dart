import 'package:dio/dio.dart';

// Ganti alamat ini dengan API endpoint milik project MockAPI Anda.
const String baseUrl = 'https://6b01b1ca1c637a569e534ca2.mockapi.io/';

class ApiClient {
  final Dio _dio = Dio(BaseOptions(baseUrl: baseUrl));

  Future<List<dynamic>> getList(String resource) async {
    final response = await _dio.get(resource);
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> getById(String resource, String id) async {
    final response = await _dio.get('$resource/$id');
    return Map<String, dynamic>.from(response.data);
  }

  Future<Map<String, dynamic>> post(String resource, Map<String, dynamic> data) async {
    final response = await _dio.post(resource, data: data);
    return Map<String, dynamic>.from(response.data);
  }

  Future<Map<String, dynamic>> put(String resource, String id, Map<String, dynamic> data) async {
    final response = await _dio.put('$resource/$id', data: data);
    return Map<String, dynamic>.from(response.data);
  }

  Future<void> delete(String resource, String id) async {
    await _dio.delete('$resource/$id');
  }
}
