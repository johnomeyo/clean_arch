import 'package:crud/faetures/posts/dormain/entities/post_entity.dart';
import 'package:crud/faetures/posts/presentation/bloc/post_event.dart';
import 'package:crud/faetures/posts/presentation/bloc/posts_bloc.dart';
import 'package:flutter/material.dart';


class CreatePostPage extends StatelessWidget {
  // This is the key change: we accept the bloc instance directly
  final PostsBloc postsBloc;

  const CreatePostPage({Key? key, required this.postsBloc}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final titleController = TextEditingController();
    final bodyController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Post'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: bodyController,
              decoration: const InputDecoration(labelText: 'Body'),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                final newPost = PostEntity(
                  title: titleController.text,
                  body: bodyController.text,
                );
                // Now we use the bloc instance that was passed to the widget
                postsBloc.add(CreatePostEvent(newPost));
                Navigator.pop(context);
              },
              child: const Text('Save Post'),
            ),
          ],
        ),
      ),
    );
  }
}