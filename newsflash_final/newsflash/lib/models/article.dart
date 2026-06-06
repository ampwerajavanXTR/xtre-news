class Article {
  final String id;
  final String title;
  final String? summary;
  final String content;
  final String? coverImageUrl;
  final String? categoryName;
  final String? categoryIcon;
  final String? authorName;
  final String? authorPicture;
  final String status;
  final int views;
  final DateTime createdAt;
  final DateTime updatedAt;
  final List<String> tags;

  Article({
    required this.id,
    required this.title,
    this.summary,
    required this.content,
    this.coverImageUrl,
    this.categoryName,
    this.categoryIcon,
    this.authorName,
    this.authorPicture,
    required this.status,
    required this.views,
    required this.createdAt,
    required this.updatedAt,
    this.tags = const [],
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      summary: json['summary'],
      content: json['content'] ?? '',
      coverImageUrl: json['cover_image_url'],
      categoryName: json['categories']?['name'],
      categoryIcon: json['categories']?['icon'],
      authorName: json['authors']?['name'],
      authorPicture: json['authors']?['profile_picture_url'],
      status: json['status'] ?? 'published',
      views: json['views'] ?? 0,
      createdAt: DateTime.parse(json['created_at'] ?? DateTime.now().toIso8601String()),
      updatedAt: DateTime.parse(json['updated_at'] ?? DateTime.now().toIso8601String()),
      tags: (json['article_tags'] as List<dynamic>?)
              ?.map((t) => t['tags']?['name']?.toString() ?? '')
              .where((t) => t.isNotEmpty)
              .toList() ??
          [],
    );
  }
}
