import 'package:file_explorer/bloc/explorer_event.dart';
import 'package:file_explorer/bloc/explorer_state.dart';
import 'package:file_explorer/data/mock_file_system.dart';
import 'package:flutter_bloc/flutter_bloc.dart/';

import '../core/utils/tree_utils.dart';
import '../models/file_node.dart';

class ExplorerBloc extends Bloc<ExplorerEvent, ExplorerState> {
  final FileNode root = MockFileSystem.root;

  ExplorerBloc() : super(ExplorerState(currentFolder: MockFileSystem.root)) {
    on<LoadExplorer>((event, emit) {
      emit(ExplorerState(currentFolder: root));
    });

    on<OpenFolder>((event, emit) {
      final folder = TreeUtils.findNode(root, event.folderId);
      if (folder != null && folder.isFolder) {
        final newBreadcrumb = [...state.breadcrumb, folder];
        emit(state.copyWith(currentFolder: folder, breadcrumb: newBreadcrumb));
      }
    });
    on<CreateFolder>((event, emit) {
      final newFolder = FileNode(name: event.name, isFolder: true);
      state.currentFolder.children = [...state.currentFolder.children,newFolder];
      emit(state.copyWith());
    });
    on<DeleteNode>((event, emit){
      TreeUtils.removeNode(root,event.id);
      emit(state.copyWith());
    });
    on<ToggleSelection>((event, emit){
      final selected = [...state.selectedIds];
      if(selected.contains(event.id)){
        selected.remove(event.id);
      } else {
        selected.add(event.id);
      }
      emit(state.copyWith(selectedIds: selected));
    });
    on<SearchQuery>((event, emit){
      final results = TreeUtils.search(root,event.query);
      emit(state.copyWith(searchResults: results));
    });
  }
}
