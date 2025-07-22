import 'dart:convert';

import '../models/user.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ApiHandler {
  final String baseUri = "https://snake-moving-dory.ngrok-free.app";//"https://localhost:7141/api/users";

  Future<List<User>> getUserData() async {
    List<User> data = [];

    final uri = Uri.parse(baseUri);
    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final List<dynamic> jsonData = json.decode(response.body);
        data = jsonData.map((json) => User.fromJson(json)).toList();
      }
    } catch (e) {
      return data;
    }
    return data;
  }

  Future<http.Response> updateUser(
      {required int userId, required User user}) async {
    final uri = Uri.parse("$baseUri/$userId");
    late http.Response response;

    try {
      response = await http.put(
        uri,
        headers: <String, String>{
          'Content-type': 'application/json; charset=UTF-8',
        },
        body: json.encode(user),
      );
    } catch (e) {
      return response;
    }

    return response;
  }

  Future<http.Response> addUser({required User user}) async {
    final uri = Uri.parse(baseUri);
    late http.Response response;

    try {
      response = await http.post(
        uri,
        headers: <String, String>{
          'Content-type': 'application/json; charset=UTF-8',
        },
        body: json.encode(user),
      );
    } catch (e) {
      return response;
    }

    return response;
  }

  Future<http.Response> deleteUser({required int userId}) async {
    final uri = Uri.parse("$baseUri/$userId");
    late http.Response response;

    try {
      response = await http.delete(
        uri,
        headers: <String, String>{
          'Content-type': 'application/json; charset=UTF-8',
        },
      );
    } catch (e) {
      return response;
    }
    return response;
  }

  Future<User> getUserById({required int userId}) async {
    final uri = Uri.parse("$baseUri/$userId");
    User? user;
    try {
      final response = await http.get(
        uri,
        headers: <String, String>{
          'Content-type': 'application/json; charset=UTF-8',
        },
      );

      if (response.statusCode >= 200 && response.statusCode <= 299) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        user = User.fromJson(jsonData);
      }
    } catch (e) {
      return user!;
    }
    return user!;
  }


  Future<bool> checkPhoneNumberExists(String phoneNumber) async {
final url = Uri.parse("$baseUri/api/users/CheckPhoneNumber?phoneNumber=$phoneNumber");
try {
final response = await http.get(url,  headers: <String, String>{
          'Content-type': 'application/json; charset=UTF-8',
          'ngrok-skip-browser-warning': 'true',
        },);
if (response.statusCode == 200) {
final data =
json.decode(response.body);
return data['exists'] ?? false;
} else {
throw Exception("Failed to check phone number: ${response.statusCode}");
}
} catch (e) {
print("Error checking phone number:$e");
rethrow;
}
}


Future<String?> sendOtp(String phone) async {
  final response = await http.post(
    Uri.parse('$baseUri/api/otp/send'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'phoneNumber': phone}),
  );

  if (response.statusCode == 200) {
    final json = jsonDecode(response.body);
    return json['otp']; // only for testing
  }

  return null;
}

Future<bool> verifyOtp(String phone, String otp) async {
  final response = await http.post(
    Uri.parse('$baseUri/api/otp/verify'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({'phoneNumber': phone, 'otpCode': otp}),
  );

  return response.statusCode == 200;
}



Future<bool> login(String phoneNumber, String otpCode) async {
    final url = Uri.parse('$baseUri/api/Auth/login');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'phoneNumber': phoneNumber,
        'otpCode': otpCode,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final token = data['token'];
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('auth_token', token);
      return true;
    } else {
      print('Login failed: ${response.body}');
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');
    if (token != null) {
      final response = await http.post(
        Uri.parse('$baseUri/api/Auth/logout'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      print('Logout status: ${response.statusCode}');
      await prefs.remove('auth_token');
    }
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<bool> isLoggedIn() async {
    return (await getToken()) != null;
  }
}
