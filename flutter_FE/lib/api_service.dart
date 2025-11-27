import 'dart:convert';
import 'package:http/http.dart' as http;
import 'place.dart';

class ApiService {
  static const baseUrl = "http://localhost:8080/api/places";

  static Future<List<Place>> getAllPlace() async {
    final res = await http.get(Uri.parse(baseUrl));
    if (res.statusCode == 200) {
      final List data = json.decode(res.body);
      return data.map((e) => Place.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load");
    }
  }
}