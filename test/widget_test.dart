import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_info/models/post.dart';

void main() {
  test('Post.fromJson dan toJson saling bersesuaian', () {
    final json = {'id': 1, 'userId': 2, 'title': 'Judul', 'body': 'Isi'};
    final post = Post.fromJson(json);

    expect(post.id, 1);
    expect(post.userId, 2);
    expect(post.title, 'Judul');
    expect(post.body, 'Isi');
    expect(post.toJson(), json);
  });

  test('Comment.fromJson membaca semua field', () {
    final c = Comment.fromJson({
      'postId': 1,
      'id': 5,
      'name': 'Budi',
      'email': 'budi@mail.com',
      'body': 'Mantap',
    });
    expect(c.postId, 1);
    expect(c.email, 'budi@mail.com');
  });
}
