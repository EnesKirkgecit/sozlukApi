import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/kelime.dart';

class ApiService {
  // 🔥 SENİN PORTUNA GÖRE AYARLANDI
  static const String baseUrl = "http://localhost:5183/api/kelimeapi";

  // ✅ GET ALL
  static Future<List<Kelime>> getKelimeler() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      print("STATUS: ${response.statusCode}");
      print("BODY: ${response.body}");

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        return data.map((e) => Kelime.fromJson(e)).toList();
      } else {
        throw Exception("API Hata: ${response.statusCode}");
      }
    } catch (e) {
      print("HATA: $e");
      return [];
    }
  }

  // ✅ CREATE
  static Future<void> addKelime(Kelime k) async {
    try {
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "ad": k.ad,
          "anlam": k.anlam,
          "cumle": k.cumle
        }),
      );

      print("ADD STATUS: ${response.statusCode}");
      print("ADD BODY: ${response.body}");
    } catch (e) {
      print("ADD HATA: $e");
    }
  }

  // ✅ DELETE
  static Future<void> deleteKelime(int id) async {
    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/$id"),
      );

      print("DELETE STATUS: ${response.statusCode}");
    } catch (e) {
      print("DELETE HATA: $e");
    }
  }

  // ✅ UPDATE
  static Future<void> updateKelime(Kelime k) async {
    try {
      final response = await http.put(
        Uri.parse("$baseUrl/${k.id}"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": k.id,
          "ad": k.ad,
          "anlam": k.anlam,
          "cumle": k.cumle
        }),
      );

      print("UPDATE STATUS: ${response.statusCode}");
    } catch (e) {
      print("UPDATE HATA: $e");
    }
  }
}