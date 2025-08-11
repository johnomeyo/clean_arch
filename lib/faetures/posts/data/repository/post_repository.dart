import 'package:crud/faetures/posts/data/models/post_model.dart';
import 'package:crud/faetures/posts/dormain/entities/post_entity.dart';

import '../services/post_crud_service.dart';

class PostRepository {
  final PostCrudService _crudService;

  PostRepository(this._crudService);

  Future<List<PostEntity>> getPosts() async {
    final posts = await _crudService.getPosts();
    return posts.map((postModel) => PostEntity(
          id: postModel.id,
          title: postModel.title,
          body: postModel.body,
        )).toList();
  }

  Future<PostEntity> createPost(PostEntity post) async {
    final postModel = Post(
      title: post.title,
      body: post.body,
    );
    final createdPost = await _crudService.createPost(postModel);
    return PostEntity(
      id: createdPost.id,
      title: createdPost.title,
      body: createdPost.body,
    );
  }

  Future<void> updatePost(PostEntity post) async {
    final postModel = Post(
      id: post.id,
      title: post.title,
      body: post.body,
    );
    await _crudService.updatePost(postModel);
  }

  Future<void> deletePost(String id) async {
    await _crudService.deletePost(id);
  }
}