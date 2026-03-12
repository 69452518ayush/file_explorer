import '../models/file_node.dart';

class MockFileSystem {
  static FileNode root = FileNode(
      name: "Root",
      isFolder: true,
      children: [
        FileNode(
          name: "Documents",
          isFolder: true,
          children: [FileNode(name: "cv.pdf", isFolder: false),
            FileNode(name: "project.docx", isFolder: false)],
        ),
        FileNode(name: "Images",
            isFolder: true,
            children: [FileNode(name: "photo.png", isFolder: false),
            ])
      ]
  );
}