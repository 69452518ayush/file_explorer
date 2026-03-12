import 'package:equatable/equatable.dart';
import 'package:file_explorer/models/file_node.dart';

class ExplorerState extends Equatable {
  final FileNode currentFolder;
  final List<FileNode> breadcrumb;
  final List<String> selectedIds;
  final List<FileNode> searchResults;

  const ExplorerState({
    required this.currentFolder,
    this.breadcrumb = const [],
    this.selectedIds = const [],
    this.searchResults = const [],
  });

  ExplorerState copyWith({
    FileNode? currentFolder,
    List<FileNode>? breadcrumb,
    List<String>? selectedIds,
    List<FileNode>? searchResults,
  }) {
    return ExplorerState(
      currentFolder: currentFolder ?? this.currentFolder,
      breadcrumb: breadcrumb ?? this.breadcrumb,
      selectedIds: selectedIds ?? this.selectedIds,
      searchResults: searchResults ?? this.searchResults,
    );
  }

  @override
  List<Object?> get props => [
    currentFolder,
    breadcrumb,
    selectedIds,
    searchResults,
  ];
}
