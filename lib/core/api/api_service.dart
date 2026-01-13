import 'dart:convert';

import 'package:ezgigs/core/api/api_constants.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const _validEmail = 'eve.holt@reqres.in';
  static const _validPassword = 'cityslicka';

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    debugPrint('Simulating login for $email...');
    await Future.delayed(const Duration(seconds: 2));

    if (email == _validEmail && password == _validPassword) {
      final response = {
        'token': 'dummy-token-${DateTime.now().millisecondsSinceEpoch}',
        'user': {'email': email},
      };
      debugPrint('success: $response');
      return response;
    }

    debugPrint('failure: invalid credentials');
    throw Exception('Invalid email or password');
  }

  Future<List<dynamic>> fetchTalents({
    required String endpoint,
    int limit = 10,
    int skip = 0,
  }) async {
    final Uri url = Uri.parse(
      '${ApiConstants.baseUrl}$endpoint?limit=$limit&skip=$skip',
    );

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return data['users'] as List<dynamic>;
      } else {
        throw Exception(
          'Failed to load talents: Status ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<dynamic> get(String endpoint) async {
    final url = Uri.parse('${ApiConstants.baseUrl}$endpoint');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Server Error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }
}
