import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post.dart';

/// Error yang pesannya aman ditampilkan langsung ke pengguna.
class ApiException implements Exception {
  final String message;
  const ApiException(this.message);

  @override
  String toString() => message;
}

/// Semua request HTTP ke JSONPlaceholder ada di sini.
///
/// Urutan setiap method: (1) buat alamat, (2) kirim request,
/// (3) cek status code, (4) ubah JSON menjadi objek.
class PostService {
  static const String _host = 'jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 10);

  final http.Client _client;

  PostService({http.Client? client}) : _client = client ?? http.Client();

  /// GET /posts
  Future<List<Post>> fetchPosts() {
    return _guard(() async {
      final uri = Uri.https(_host, '/posts'); // 1. buat alamat
      final response = await _client.get(uri).timeout(_timeout); // 2. kirim
      _checkStatus(response, 200); // 3. cek status code
      final list = jsonDecode(response.body) as List<dynamic>; // 4. ke objek
      return list
          .map((e) => Post.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  /// GET /posts/{id}/comments
  Future<List<Comment>> fetchComments(int postId) {
    return _guard(() async {
      final uri = Uri.https(_host, '/posts/$postId/comments');
      final response = await _client.get(uri).timeout(_timeout);
      _checkStatus(response, 200);
      final list = jsonDecode(response.body) as List<dynamic>;
      return list
          .map((e) => Comment.fromJson(e as Map<String, dynamic>))
          .toList();
    });
  }

  /// POST /posts
  Future<Post> createPost(Post post) {
    return _guard(() async {
      final uri = Uri.https(_host, '/posts');
      final response = await _client
          .post(
            uri,
            headers: {'Content-Type': 'application/json; charset=UTF-8'},
            body: jsonEncode(post.toJson()),
          )
          .timeout(_timeout);
      _checkStatus(response, 201); // POST sukses = 201 Created
      return Post.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    });
  }

  void _checkStatus(http.Response response, int expected) {
    if (response.statusCode != expected) {
      throw ApiException(
        'Server menjawab dengan kode ${response.statusCode}. Coba lagi nanti.',
      );
    }
  }

  /// Mengubah semua jenis kegagalan menjadi pesan yang ramah pengguna.
  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on ApiException {
      rethrow;
    } on TimeoutException {
      throw const ApiException(
        'Koneksi terlalu lama. Periksa internet kamu lalu coba lagi.',
      );
    } on FormatException {
      throw const ApiException('Data dari server tidak bisa dibaca.');
    } catch (_) {
      // SocketException / ClientException dll. (internet mati, DNS gagal)
      throw const ApiException(
        'Tidak ada koneksi internet. Periksa jaringan kamu lalu coba lagi.',
      );
    }
  }
}
