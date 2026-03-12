import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  Future<String> checkPaymentStatus() async {

    final response = await http.get(
      Uri.parse("https://api.example.com/payment-status"),
    );

    final data = jsonDecode(response.body);

    return data["status"];
  }
}