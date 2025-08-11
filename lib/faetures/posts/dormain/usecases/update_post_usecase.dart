import 'package:crud/faetures/posts/data/repository/post_repository.dart';
import 'package:crud/faetures/posts/dormain/entities/post_entity.dart';

class UpdatePostUseCase {
  final PostRepository repository;

  UpdatePostUseCase(this.repository);

  Future<void> call(PostEntity post) async {
    await repository.updatePost(post);
  }
}