import 'package:crud/faetures/posts/presentation/bloc/post_event.dart';
import 'package:crud/faetures/posts/presentation/bloc/post_state.dart';
import 'package:crud/faetures/posts/presentation/bloc/posts_bloc.dart';
import 'package:crud/faetures/posts/presentation/screens/create_posts_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  @override
  void initState() {
    super.initState();
    // Tell the toy master to get the posts when the page first opens
    BlocProvider.of<PostsBloc>(context).add(FetchPostsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Posts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              // Push the "refresh" button
              BlocProvider.of<PostsBloc>(context).add(FetchPostsEvent());
            },
          ),
        ],
      ),
      body: BlocBuilder<PostsBloc, PostState>(
        builder: (context, state) {
          // The toy master tells us how to look
          if (state is PostsLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PostsLoadedState) {
            return ListView.builder(
              itemCount: state.posts.length,
              itemBuilder: (context, index) {
                final post = state.posts[index];
                return ListTile(
                  title: Text(post.title),
                  subtitle: Text(post.body),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      // Push the "delete" button for this specific post
                      BlocProvider.of<PostsBloc>(context).add(DeletePostEvent(post.id!));
                    },
                  ),
                );
              },
            );
          } else if (state is PostsErrorState) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Get the bloc instance from the current context and pass it to the new page
          final postsBloc = BlocProvider.of<PostsBloc>(context);
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CreatePostPage(postsBloc: postsBloc),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}