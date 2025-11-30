import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

// 🔥 Use your LAPTOP IP so your PHONE can reach Django
// Django running at: http://192.168.1.3:8002/
const String _baseUrl = "http://192.168.1.3:8002/api/";

class ApiService {
  // ===================== TOKEN (OPTIONAL) =====================

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  static Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  // ===================== CORE POST CALL =======================

  static Future<Map<String, dynamic>> post(
      String endpoint,
      Map<String, dynamic> data,
      ) async {
    final url = Uri.parse(_baseUrl + endpoint);
    final token = await getToken();

    final headers = <String, String>{
      'Content-Type': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    // 🔍 Debug print to verify call
    print("➡️ POST $url");
    print("   BODY: $data");

    try {
      final response =
      await http.post(url, headers: headers, body: json.encode(data));

      print("⬅️ STATUS: ${response.statusCode}");
      print("⬅️ BODY  : ${response.body}");

      final responseData =
      response.body.isNotEmpty ? json.decode(response.body) : {};

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {'success': true, 'data': responseData};
      }

      final errorMessage = (responseData is Map &&
          (responseData['error'] != null ||
              responseData['message'] != null))
          ? (responseData['error'] ?? responseData['message'])
          : 'An unknown error occurred';

      return {'success': false, 'message': errorMessage};
    } catch (e) {
      print("❌ NETWORK ERROR: $e");
      return {
        'success': false,
        'message':
        'Network Error: Could not connect to the server. Check your URL, WiFi, and that Django is running.',
      };
    }
  }

  // ===================== AUTH APIs =======================

  static Future<Map<String, dynamic>> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    // Django expects: full_name, email, password
    return post('register/', {
      'full_name': fullName,
      'email': email,
      'password': password,
    });
  }

  static Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    return post('login/', {
      'email': email,
      'password': password,
    });
  }
}
