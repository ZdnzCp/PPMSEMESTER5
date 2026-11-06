import 'package:flutter/material.dart';

import '../models/post.dart';
import '../services/post_service.dart';
import 'add_post_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  final PostService service;

  const HomeScreen({super.key, PostService? service})
    : service = service ?? const PostService();

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PostService _service = widget.service;
  late Future<List<Post>> _futurePosts;
  final List<Post> _localPosts = [];

  @override
  void initState() {
    super.initState();
    _futurePosts = _service.fetchPosts(); // Future dipanggil di initState
  }

  void _reload() {
    setState(() {
      _futurePosts = _service.fetchPosts();
    });
  }

  Future<void> _refresh() async {
    final future = _service.fetchPosts();
    setState(() {
      _futurePosts = future;
    });
    try {
      await future;
    } catch (_) {
      // Error ditampilkan oleh FutureBuilder
    }
  }

  Future<void> _goToAddPost() async {
    final result = await Navigator.push<Post>(
      context,
      MaterialPageRoute(builder: (_) => AddPostScreen(service: _service)),
    );

    if (result != null && mounted) {
      setState(() {
        _localPosts.insert(0, result);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pengumuman berhasil dibuat! ✅')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('NusaInfo')),
      body: FutureBuilder<List<Post>>(
        future: _futurePosts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 56,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Terjadi kesalahan:\n${snapshot.error}',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _reload,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              ),
            );
          }

          final indexedPosts =
              [
                ..._localPosts,
                ...(snapshot.data ?? <Post>[]),
              ].asMap().entries.toList()..sort((a, b) {
                final idOrder = (b.value.id ?? 0).compareTo(a.value.id ?? 0);
                return idOrder != 0 ? idOrder : a.key.compareTo(b.key);
              });
          final posts = indexedPosts.map((entry) => entry.value).toList();
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${post.id}')),
                    title: Text(
                      post.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      post.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(post: post),
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddPost,
        child: const Icon(Icons.add),
      ),
    );
  }
}
