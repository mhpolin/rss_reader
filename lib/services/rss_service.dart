import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;
import 'package:dart_rss/dart_rss.dart';

class RssService {
  static String _proxyUrl(String url) {
    if (kIsWeb) {
      return 'https://api.allorigins.win/raw?url=${Uri.encodeComponent(url)}';
    }
    return url;
  }

  static Future<RssFeed> fetchFeed(String url) async {
    try {
      final fetchUrl = _proxyUrl(url);   // ← wraps URL in proxy on web

      final response = await http.get(
        Uri.parse(fetchUrl),
        headers: {'User-Agent': 'RSSReaderApp/1.0'},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        return RssFeed.parse(response.body);
      } else {
        throw Exception('HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load feed: $e');
    }
  }
}