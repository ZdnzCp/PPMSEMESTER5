import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post.dart';

class PostService {
  const PostService();

  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  // GET /posts
  Future<List<Post>> fetchPosts() async {
    // 1. Buat alamat
    final uri = Uri.parse('$_baseUrl/posts');
    // 2. Kirim request
    final response = await http.get(uri);
    // 3. Cek status code
    if (response.statusCode == 200) {
      // 4. Ubah JSON menjadi objek
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Post.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat pengumuman (${response.statusCode})');
    }
  }

  // GET /posts/{id}/comments
  Future<List<Comment>> fetchComments(int postId) async {
    final uri = Uri.parse('$_baseUrl/posts/$postId/comments');
    final response = await http.get(uri);
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Comment.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat komentar (${response.statusCode})');
    }
  }

  // POST /posts
  Future<Post> createPost(Post post) async {
    final uri = Uri.parse('$_baseUrl/posts');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(post.toJson()),
    );
    if (response.statusCode == 201) {
      return Post.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Gagal membuat pengumuman (${response.statusCode})');
    }
  }
}
