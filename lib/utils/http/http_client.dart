import 'package:http/http.dart' as http;
import 'dart:convert';

class THttpHelper {
  static const String _baseurl =
      'https://api.example.com'; // Base URL for the API

  // helper method to make a GET request
  static Future<Map<String, dynamic>> get(String endpoint) async {
    final response = await http.get(Uri.parse('$_baseurl/$endpoint'));
    // make the GET request using http package and return the response as a Map
    // handle errors and exceptions appropriately
    return _handleResponse(response);
  }

  // helper method to make a POST request
  static Future<Map<String, dynamic>> post(
      String endpoint, dynamic data) async {
    final response = await http.post(
      Uri.parse('$_baseurl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    // make the POST request using http package and return the response as a Map
    // handle errors and exceptions appropriately
    return _handleResponse(response);
  }

  // helper method to make a PUT request
  static Future<Map<String, dynamic>> put(String endpoint, dynamic data) async {
    final response = await http.put(
      Uri.parse('$_baseurl/$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    // make the PUT request using http package and return the response as a Map
    // handle errors and exceptions appropriately
    return _handleResponse(response);
  }

  // helper method to make a DELETE request
  static Future<Map<String, dynamic>> delete(String endpoint) async {
    final response = await http.delete(
      Uri.parse('$_baseurl/$endpoint'),
    );
    // make the DELETE request using http package and return the response as a Map
    // handle errors and exceptions appropriately
    return _handleResponse(response);
  }

  // Handle the HTTP response
  static Map<String, dynamic> _handleResponse(http.Response response) {
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('HTTP error: ${response.statusCode}');
    }
  }
}
