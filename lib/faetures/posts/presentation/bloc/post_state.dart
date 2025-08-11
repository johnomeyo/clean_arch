
import 'package:crud/faetures/posts/dormain/entities/post_entity.dart';

abstract class PostState {}

class PostsInitialState extends PostState {}

class PostsLoadingState extends PostState {}

class PostsLoadedState extends PostState {
  final List<PostEntity> posts;
  PostsLoadedState(this.posts);
}

class PostsErrorState extends PostState {
  final String message;
  PostsErrorState(this.message);
}