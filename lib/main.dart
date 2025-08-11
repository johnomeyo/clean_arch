import 'package:crud/faetures/posts/dormain/usecases/create_post_usecase.dart';
import 'package:crud/faetures/posts/dormain/usecases/delete_post_usecase.dart';
import 'package:crud/faetures/posts/dormain/usecases/get_posts_usecase.dart';
import 'package:crud/faetures/posts/dormain/usecases/update_post_usecase.dart';
import 'package:crud/faetures/posts/presentation/bloc/posts_bloc.dart';
import 'package:crud/faetures/posts/presentation/screens/posts_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'faetures/posts/data/repository/post_repository.dart';
import 'faetures/posts/data/services/post_crud_service.dart';


void main() {
  // Initialize the entire dependency graph (our toy box)
  final postCrudService = PostCrudService();
  final postRepository = PostRepository(postCrudService);
  final getPostsUseCase = GetPostsUseCase(postRepository);
  final createPostUseCase = CreatePostUseCase(postRepository);
  final updatePostUseCase = UpdatePostUseCase(postRepository);
  final deletePostUseCase = DeletePostUseCase(postRepository);

  runApp(MyApp(
    getPostsUseCase: getPostsUseCase,
    createPostUseCase: createPostUseCase,
    updatePostUseCase: updatePostUseCase,
    deletePostUseCase: deletePostUseCase,
  ));
}

class MyApp extends StatelessWidget {
  final GetPostsUseCase getPostsUseCase;
  final CreatePostUseCase createPostUseCase;
  final UpdatePostUseCase updatePostUseCase;
  final DeletePostUseCase deletePostUseCase;

  const MyApp({
    super.key,
    required this.getPostsUseCase,
    required this.createPostUseCase,
    required this.updatePostUseCase,
    required this.deletePostUseCase,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Architecture Posts',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // Provide the PostsBloc to the entire app
      home: BlocProvider(
        create: (context) => PostsBloc(
          getPostsUseCase: getPostsUseCase,
          createPostUseCase: createPostUseCase,
          updatePostUseCase: updatePostUseCase,
          deletePostUseCase: deletePostUseCase,
        ),
        child: const PostsPage(),
      ),
    );
  }
}