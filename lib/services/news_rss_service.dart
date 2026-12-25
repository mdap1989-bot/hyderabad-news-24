import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:xml/xml.dart';

import '../main.dart';

/// Fetches live Hyderabad news:
/// 1) First tries your daily GitHub `news.json` (edit anytime, no APK rebuild needed).
/// 2) Falls back to Google News RSS for Hyderabad.
/// 3) Falls back cleanly to curated [kArticles] when offline.
class NewsRssService {
  static const String _githubNewsJsonUrl =
      'https://raw.githubusercontent.com/mdap1989-bot/hyderabad-news-24/main/news.json';

  static const String _hyderabadRssUrl =
      'https://news.google.com/rss/search?q=Hyderabad&hl=en-IN&gl=IN&ceid=IN:en';

  static Future<List<NewsArticle>> fetchLatest({
    http.Client? client,
  }) async {
    final httpClient = client ?? http.Client();
    try {
      // 1. Try daily edited GitHub news.json first
      final jsonArticles = await _tryFetchGithubJson(httpClient);
      if (jsonArticles != null && jsonArticles.isNotEmpty) {
        return jsonArticles;
      }

      // 2. Fallback to live Google News RSS
      final response = await httpClient
          .get(Uri.parse(_hyderabadRssUrl))
          .timeout(const Duration(seconds: 8));

      if (response.statusCode != 200) {
        return kArticles;
      }

      final doc = XmlDocument.parse(response.body);
      final items = doc.findAllElements('item').take(12).toList();
      if (items.isEmpty) return kArticles;

      final articles = <NewsArticle>[];
      var id = 100;

      for (final item in items) {
        final rawTitle = item.getElement('title')?.innerText.trim() ?? '';
        if (rawTitle.isEmpty) continue;

        final source = item.getElement('source')?.innerText.trim().isNotEmpty == true
            ? item.getElement('source')!.innerText.trim()
            : 'HN24 Live';
        final pubDate = item.getElement('pubDate')?.innerText.trim() ?? 'Just now';
        final category = _detectCategory(rawTitle);
        final visual = _visualForCategory(category);

        articles.add(
          NewsArticle(
            id: id++,
            category: category,
            isBreaking: articles.isEmpty,
            icon: visual.icon,
            gradient: visual.gradient,
            title: rawTitle,
            source: source,
            timeAgo: _shortTime(pubDate),
            readTime: '2 min read',
            paragraphs: [
              rawTitle,
              'Yeh live update Google News RSS feed se Hyderabad News 24 app mein fetch ki gayi hai.',
            ],
            pullQuote:
                'Seedhi baat, no bakwas — roz subah 7 baje Hyderabad ki taaza khabrein.',
          ),
        );
      }

      return articles.isEmpty ? kArticles : articles;
    } catch (_) {
      return kArticles;
    } finally {
      if (client == null) {
        httpClient.close();
      }
    }
  }

  static Future<List<NewsArticle>?> _tryFetchGithubJson(
    http.Client client,
  ) async {
    try {
      final response = await client
          .get(Uri.parse(_githubNewsJsonUrl))
          .timeout(const Duration(seconds: 6));
      if (response.statusCode != 200) return null;

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final rawList = data['articles'] as List<dynamic>?;
      if (rawList == null || rawList.isEmpty) return null;

      return rawList.map((entry) {
        final map = entry as Map<String, dynamic>;
        final category = (map['category'] ?? 'Sheher').toString();
        final visual = _visualForCategory(category);
        final paragraphs = (map['paragraphs'] as List<dynamic>?)
                ?.map((p) => p.toString())
                .toList() ??
            [(map['title'] ?? '').toString()];

        return NewsArticle(
          id: (map['id'] as num?)?.toInt() ?? 0,
          category: category,
          isBreaking: map['isBreaking'] == true,
          icon: visual.icon,
          gradient: visual.gradient,
          title: (map['title'] ?? '').toString(),
          source: (map['source'] ?? 'HN24 Desk').toString(),
          timeAgo: (map['timeAgo'] ?? 'Today').toString(),
          readTime: (map['readTime'] ?? '2 min read').toString(),
          paragraphs: paragraphs,
          pullQuote: (map['pullQuote'] ??
                  'Seedhi baat, no bakwas — Hyderabad News 24.')
              .toString(),
        );
      }).toList();
    } catch (_) {
      return null;
    }
  }

  static String _detectCategory(String title) {
    final lower = title.toLowerCase();
    if (lower.contains('traffic') ||
        lower.contains('metro') ||
        lower.contains('road') ||
        lower.contains('flyover') ||
        lower.contains('airport')) {
      return 'Traffic';
    }
    if (lower.contains('exam') ||
        lower.contains('college') ||
        lower.contains('school') ||
        lower.contains('student') ||
        lower.contains('university') ||
        lower.contains('scholarship')) {
      return 'Taleem';
    }
    if (lower.contains('cricket') ||
        lower.contains('match') ||
        lower.contains('ipl') ||
        lower.contains('srh') ||
        lower.contains('sport') ||
        lower.contains('stadium')) {
      return 'Khel';
    }
    return 'Sheher';
  }

  static ({IconData icon, List<Color> gradient}) _visualForCategory(
    String category,
  ) {
    return switch (category) {
      'Traffic' => (
          icon: Icons.subway_rounded,
          gradient: const [Color(0xFF133B76), Color(0xFF0D2549)],
        ),
      'Taleem' => (
          icon: Icons.school_rounded,
          gradient: const [Color(0xFF0F766E), Color(0xFF115E59)],
        ),
      'Khel' => (
          icon: Icons.sports_cricket_rounded,
          gradient: const [Color(0xFFC2410C), Color(0xFF7C2D12)],
        ),
      _ => (
          icon: Icons.location_city_rounded,
          gradient: const [Color(0xFF6B21A8), Color(0xFF3B0764)],
        ),
    };
  }

  static String _shortTime(String pubDate) {
    final parts = pubDate.split(' ');
    if (parts.length >= 5) {
      return '${parts[1]} ${parts[2]} • ${parts[4].substring(0, 5)}';
    }
    return 'Live';
  }
}
