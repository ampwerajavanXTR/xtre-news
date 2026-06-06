import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:share_plus/share_plus.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/article.dart';
import '../services/news_service.dart';

class ArticleDetailScreen extends StatefulWidget {
  final Article article;

  const ArticleDetailScreen({super.key, required this.article});

  @override
  State<ArticleDetailScreen> createState() => _ArticleDetailScreenState();
}

class _ArticleDetailScreenState extends State<ArticleDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Increment view count
    NewsService().incrementViews(widget.article.id);
  }

  @override
  Widget build(BuildContext context) {
    final article = widget.article;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: Colors.white,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black.withOpacity(0.1), blurRadius: 8)
                  ],
                ),
                child: const Icon(Icons.arrow_back_rounded,
                    color: Colors.black, size: 20),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () {
                  Share.share(
                      '${article.title}\n\n${article.summary ?? ''}');
                },
                child: Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                          color: Colors.black.withOpacity(0.1), blurRadius: 8)
                    ],
                  ),
                  child: const Icon(Icons.share_rounded,
                      color: Colors.black, size: 20),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: article.coverImageUrl != null
                  ? CachedNetworkImage(
                      imageUrl: article.coverImageUrl!,
                      fit: BoxFit.cover,
                      errorWidget: (context, url, error) => Container(
                        color: const Color(0xFFF5F5F5),
                        child: const Icon(Icons.newspaper,
                            color: Colors.grey, size: 60),
                      ),
                    )
                  : Container(
                      color: const Color(0xFFF5F5F5),
                      child: const Icon(Icons.newspaper,
                          color: Colors.grey, size: 60),
                    ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category & Time
                  Row(
                    children: [
                      if (article.categoryName != null) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE53935),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${article.categoryIcon ?? ''} ${article.categoryName!}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                      Text(
                        timeago.format(article.createdAt),
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Title
                  Text(
                    article.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      height: 1.3,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Author
                  if (article.authorName != null)
                    Row(
                      children: [
                        if (article.authorPicture != null)
                          ClipOval(
                            child: CachedNetworkImage(
                              imageUrl: article.authorPicture!,
                              width: 28,
                              height: 28,
                              fit: BoxFit.cover,
                              errorWidget: (_, __, ___) => const CircleAvatar(
                                radius: 14,
                                backgroundColor: Color(0xFFE53935),
                                child: Icon(Icons.person,
                                    color: Colors.white, size: 16),
                              ),
                            ),
                          )
                        else
                          const CircleAvatar(
                            radius: 14,
                            backgroundColor: Color(0xFFE53935),
                            child: Icon(Icons.person,
                                color: Colors.white, size: 16),
                          ),
                        const SizedBox(width: 8),
                        Text(
                          article.authorName!,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 20),

                  // Tags
                  if (article.tags.isNotEmpty)
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: article.tags.map((tag) {
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F0F0),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '#$tag',
                            style: TextStyle(
                              color: Colors.grey[700],
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                  if (article.tags.isNotEmpty) const SizedBox(height: 20),

                  // Divider
                  Container(
                    height: 3,
                    width: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE53935),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Summary
                  if (article.summary != null)
                    Text(
                      article.summary!,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        height: 1.6,
                        color: Color(0xFF2D2D2D),
                      ),
                    ),

                  if (article.summary != null) const SizedBox(height: 16),

                  // Full Content
                  Text(
                    article.content,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.7,
                      color: Colors.grey[700],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Views
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.remove_red_eye_outlined,
                          size: 16, color: Colors.grey[400]),
                      const SizedBox(width: 6),
                      Text(
                        '${article.views} views',
                        style: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
