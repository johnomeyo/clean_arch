
import 'package:crud/faetures/posts/data/repository/post_repository.dart';

class DeletePostUseCase {
  final PostRepository repository;

  DeletePostUseCase(this.repository);

  Future<void> call(String id) {
    return repository.deletePost(id);
  }
}