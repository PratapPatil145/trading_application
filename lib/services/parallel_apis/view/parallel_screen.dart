import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_project/services/parallel_apis/models/parallel_model.dart';

import '../bloc/parallel_bloc.dart';

class ParallelScreen extends StatefulWidget {
  const ParallelScreen({super.key});

  @override
  State<ParallelScreen> createState() => _ParallelScreenState();
}

class _ParallelScreenState extends State<ParallelScreen> {
  @override
  void initState() {
    super.initState();
    // Dispatch event immediately when screen initializes
    context.read<ParallelBloc>().add(const ParallelEvent.getData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Parallel API Posts')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: BlocConsumer<ParallelBloc, ParallelState>(
                listener: (context, state) {
                  state.maybeWhen(
                    error: (errorMessage) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error: $errorMessage')),
                      );
                    },
                    orElse: () {},
                  );
                },
                builder: (context, state) {
                  return state.when(
                    initial: () => const Center(child: Text('Initializing...')),
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (message) => Center(
                      child: Text('Failed to load data. Tap to retry.'),
                    ),
                    success: (listOfPosts) {
                      // Safety check for empty data responses
                      if (listOfPosts.isEmpty) {
                        return const Center(child: Text('No posts found.'));
                      }

                      // Render incoming JSONPlaceholder items safely
                      return ListView.builder(
                        itemCount: listOfPosts.length,
                        padding: const EdgeInsets.all(8.0),
                        itemBuilder: (context, index) {
                          final post = listOfPosts[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 6.0),
                            child: ListTile(
                              leading: CircleAvatar(
                                child: Text(post.id?.toString() ?? '#'),
                              ),
                              title: Text(
                                post.title ?? 'No Title available',
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(post.body ?? ''),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
