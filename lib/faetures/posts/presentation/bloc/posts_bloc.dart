

import 'package:crud/faetures/posts/dormain/usecases/create_post_usecase.dart';
import 'package:crud/faetures/posts/dormain/usecases/delete_post_usecase.dart';
import 'package:crud/faetures/posts/dormain/usecases/get_posts_usecase.dart';
import 'package:crud/faetures/posts/dormain/usecases/update_post_usecase.dart';
import 'package:crud/faetures/posts/presentation/bloc/post_event.dart';
import 'package:crud/faetures/posts/presentation/bloc/post_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PostsBloc extends Bloc<PostEvent, PostState> {
  final GetPostsUseCase getPostsUseCase;
  final CreatePostUseCase createPostUseCase;
  final UpdatePostUseCase updatePostUseCase;
  final DeletePostUseCase deletePostUseCase;

  PostsBloc({
    required this.getPostsUseCase,
    required this.createPostUseCase,
    required this.updatePostUseCase,
    required this.deletePostUseCase,
  }) : super(PostsInitialState()) {
    on<FetchPostsEvent>(_onFetchPosts);
    on<CreatePostEvent>(_onCreatePost);
    on<UpdatePostEvent>(_onUpdatePost);
    on<DeletePostEvent>(_onDeletePost);
  }

  Future<void> _onFetchPosts(FetchPostsEvent event, Emitter<PostState> emit) async {
    emit(PostsLoadingState());
    try {
      final posts = await getPostsUseCase.call();
      emit(PostsLoadedState(posts));
    } catch (e) {
      emit(PostsErrorState('Failed to fetch posts: $e'));
    }
  }

  Future<void> _onCreatePost(CreatePostEvent event, Emitter<PostState> emit) async {
    try {
      await createPostUseCase.call(event.post);
      add(FetchPostsEvent()); // After creating, refresh the list
    } catch (e) {
      emit(PostsErrorState('Failed to create post: $e'));
    }
  }
  
  Future<void> _onUpdatePost(UpdatePostEvent event, Emitter<PostState> emit) async {
    try {
      await updatePostUseCase.call(event.post);
      add(FetchPostsEvent()); // After updating, refresh the list
    } catch (e) {
      emit(PostsErrorState('Failed to update post: $e'));
    }
  }

  Future<void> _onDeletePost(DeletePostEvent event, Emitter<PostState> emit) async {
    try {
      await deletePostUseCase.call(event.postId);
      add(FetchPostsEvent()); // After deleting, refresh the list
    } catch (e) {
      emit(PostsErrorState('Failed to delete post: $e'));
    }
  }
}