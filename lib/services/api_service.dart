import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo_model.dart';

class ApiService {
  static const String baseUrl = 'https://www.amiiboapi.com/api/amiibo';

  Future<List<Amiibo>> getAmiibos() async {
    try {
      final response = await http.get(Uri.parse(baseUrl));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final amiibos = (data['amiibo'] as List)
            .map((item) => Amiibo.fromJson(item))
            .toList();
        return amiibos;
      } else {
        throw Exception('Failed to load amiibos: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load amiibos: $e');
    }
  }

  Future<Amiibo?> getAmiiboByHead(String head) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/?head=$head'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['amiibo'] != null && data['amiibo'].isNotEmpty) {
          return Amiibo.fromJson(data['amiibo'][0]);
        }
        return null;
      } else {
        throw Exception('Failed to load amiibo: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load amiibo: $e');
    }
  }
}
