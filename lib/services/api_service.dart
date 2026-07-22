import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  Future<double> convertCurrency(
    String from,
    String to,
    double amount,
  ) async {

    final url = Uri.parse(
      "https://api.exchangerate-api.com/v4/latest/$from",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      final double rate =
          (data["rates"][to] as num).toDouble();

      return amount * rate;

    } else {

      throw Exception(
        "Failed to load exchange rates",
      );

    }
  }
}