import 'package:file_explorer/models/file_node.dart';

class TreeUtils{
  static FileNode? findNode(FileNode root, String id){
    if(root.id == id ) return root;
    for(var child in root.children){
      final result = findNode(child, id);
      if(result!=null) return result;
    }
    return null;
  }
  static void removeNode(FileNode root,String id){
    root.children.removeWhere((e) => e.id == id);
    for(var child in root.children){
      removeNode(child, id);
    }
  }
  static List<FileNode> search(FileNode root, String query){
    List<FileNode> results = [];
    void traverse(FileNode node){
      if(node.name.toLowerCase().contains(query.toLowerCase())){
        results.add(node);
      }
      for(var child in node.children){
        traverse(child);
      }
    }
    traverse(root);
    return results;
  }
}