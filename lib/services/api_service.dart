import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';

class ApiService {
  static const _linkApi =
      "https://newsdata.io/api/1/latest?apikey=pub_b2e0907794ba4c3aa9a54aba5a84f484&q=pembunuhan";

  Future<List<Article>> fetchArticles() async {
    try {
      final uri = Uri.parse(_linkApi);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = jsonDecode(response.body);

        final status = jsonData['status'] as String? ?? '';
        if (status != 'success') {
          final message = jsonData['message'] ?? 'Unknown error from API';
          throw Exception('API Error: $message');
        }

        final articlesJson = jsonData['results'] as List<dynamic>?;

        if (articlesJson == null) {
          return <Article>[];
        }

        print(jsonData['results'][0]);
        return articlesJson
            .map((item) => Article.fromJson(item as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Gagal memuat artikel (HTTP ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Gagal terkoneksi ke server: $e');
    }
  }
}