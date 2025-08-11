
import 'package:crud/faetures/posts/dormain/entities/post_entity.dart';

abstract class PostEvent {}

class FetchPostsEvent extends PostEvent {}

class CreatePostEvent extends PostEvent {
  final PostEntity post;
  CreatePostEvent(this.post);
}

class UpdatePostEvent extends PostEvent {
  final PostEntity post;
  UpdatePostEvent(this.post);
}

class DeletePostEvent extends PostEvent {
  final String postId;
  DeletePostEvent(this.postId);
}