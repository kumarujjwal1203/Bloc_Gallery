import 'dart:convert';
import 'package:http/http.dart' as http;

class PicsumRepository {
  final String _baseUrl = 'https://picsum.photos/v2/list?limit=11';

  Future<List<dynamic>> fetchImages() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load images');
    }
  }
}
