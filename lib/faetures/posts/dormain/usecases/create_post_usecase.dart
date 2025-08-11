import 'package:crud/faetures/posts/data/repository/post_repository.dart';

import '../entities/post_entity.dart';

class CreatePostUseCase {
  final PostRepository repository;

  CreatePostUseCase(this.repository);

  Future<PostEntity> call(PostEntity post) {
    return repository.createPost(post);
  }
}