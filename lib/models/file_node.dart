import 'package:uuid/uuid.dart';

class FileNode {
  final String id;
  String name;
  bool isFolder;
  List<FileNode> children;
  String? parentId;

  FileNode({
    String? id,
    required this.name,
    required this.isFolder,
    this.children = const [],
    this.parentId,
  }) : id = id ?? const Uuid().v4();

  FileNode copyWith({String? name, List<FileNode>? children}) {
    return FileNode(
      id: id,
      name: name ?? this.name,
      isFolder: isFolder,
      children: children ?? this.children,
      parentId: parentId,
    );
  }
}
