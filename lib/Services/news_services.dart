import 'package:dio/dio.dart';

class NewsServices {
  final Dio _dio = Dio();
  final String baseurl="https://real-time-news-data.p.rapidapi.com";
  final String _apiKey = "fa1e134807msh7db3c185f348abbp166e6cjsn96c33a712066";
  final String _apiHost = 'real-time-news-data.p.rapidapi.com';

  Future<List<dynamic>> fetchNews() async {
    try {
      final response = await _dio.get(
        '$baseurl/search?query=Football&limit=10&time_published=anytime&country=US&lang=en',
        options: Options(
          headers: {
            'X-RapidAPI-Key': _apiKey,
            'X-RapidAPI-Host': _apiHost,
          },
        ),
        queryParameters: {
          'language': 'en',

        },
      );
      return response.data['newslist'];
    } catch (e) {
      throw Exception('Failed to fetch news: $e');
    }
  }
}
