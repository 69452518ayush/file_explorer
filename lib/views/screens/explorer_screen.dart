import 'package:file_explorer/bloc/explorer_bloc.dart';
import 'package:file_explorer/bloc/explorer_event.dart';
import 'package:file_explorer/bloc/explorer_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExplorerScreen extends StatelessWidget {
  const ExplorerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Logic File Explorer")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<ExplorerBloc>().add(CreateFolder("New Folder"));
        },
        child: const Icon(Icons.create_new_folder),
      ),
      body: BlocBuilder<ExplorerBloc, ExplorerState>(
        builder: (context, state) {
          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.3,
            ),
            itemCount: state.currentFolder.children.length,
            itemBuilder: (context, index) {
              final node = state.currentFolder.children[index];
              return GestureDetector(
                onTap: () {
                  if (node.isFolder) {
                    context.read<ExplorerBloc>().add(OpenFolder(node.id));
                  }
                },
                child: Card(
                  elevation: 3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        node.isFolder ? Icons.folder : Icons.insert_drive_file,
                        size: 40,
                        color: node.isFolder ? Colors.amber : Colors.blue,
                      ),
                      const SizedBox(height: 10),
                      Text(node.name),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
