import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/article.dart';

class NewsService {
  static final SupabaseClient _client = Supabase.instance.client;

  static const Map<String, String> categories = {
    'all': 'All',
    'General': 'General',
    'Technology': 'Tech',
    'Sports': 'Sports',
    'Business': 'Business',
    'Health': 'Health',
    'Entertainment': 'Entertainment',
    'Science': 'Science',
  };

  static const Map<String, String> categoryEmojis = {
    'all': '🌍',
    'General': '📰',
    'Technology': '💻',
    'Sports': '⚽',
    'Business': '💼',
    'Health': '🏥',
    'Entertainment': '🎬',
    'Science': '🔬',
  };

  Future<List<Article>> getArticles({String? category}) async {
    try {
      var query = _client
          .from('articles')
          .select('''
            id, title, summary, content, cover_image_url, status, views, created_at, updated_at,
            categories ( name, icon ),
            authors ( name, profile_picture_url ),
            article_tags ( tags ( name ) )
          ''')
          .eq('status', 'published')
          .order('created_at', ascending: false);

      if (category != null && category != 'all') {
        // filter by joining category name
        final categoryData = await _client
            .from('categories')
            .select('id')
            .eq('name', category)
            .maybeSingle();

        if (categoryData != null) {
          query = _client
              .from('articles')
              .select('''
                id, title, summary, content, cover_image_url, status, views, created_at, updated_at,
                categories ( name, icon ),
                authors ( name, profile_picture_url ),
                article_tags ( tags ( name ) )
              ''')
              .eq('status', 'published')
              .eq('category_id', categoryData['id'])
              .order('created_at', ascending: false);
        }
      }

      final response = await query.limit(20);
      return (response as List).map((json) => Article.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to load articles: $e');
    }
  }

  Future<List<Article>> searchArticles(String query) async {
    try {
      final response = await _client
          .from('articles')
          .select('''
            id, title, summary, content, cover_image_url, status, views, created_at, updated_at,
            categories ( name, icon ),
            authors ( name, profile_picture_url ),
            article_tags ( tags ( name ) )
          ''')
          .eq('status', 'published')
          .or('title.ilike.%$query%,summary.ilike.%$query%,content.ilike.%$query%')
          .order('created_at', ascending: false)
          .limit(20);

      return (response as List).map((json) => Article.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Search failed: $e');
    }
  }

  Future<void> incrementViews(String articleId) async {
    try {
      await _client.rpc('increment_views', params: {'article_id': articleId});
    } catch (_) {}
  }
}
