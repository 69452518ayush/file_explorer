import 'package:equatable/equatable.dart';
abstract class  ExplorerEvent extends Equatable{
  @override
  List<Object?> get props => [];
}

class LoadExplorer extends ExplorerEvent{}

class OpenFolder extends ExplorerEvent{
  final String folderId;
  OpenFolder(this.folderId);
}

class GoBack extends ExplorerEvent{}
class CreateFolder extends ExplorerEvent{
  final String name;
  CreateFolder(this.name);
}

class DeleteNode extends ExplorerEvent{
  final String id;
  DeleteNode(this.id);
}

 class RenameNode extends ExplorerEvent{
  final String id;
  final String newName;
  RenameNode(this.id, this.newName);
 }

 class ToggleSelection extends ExplorerEvent{
  final String id;
  ToggleSelection(this.id);
 }

 class MoveModes extends ExplorerEvent{
  final List<String> ids;
  final String destinationId;
  MoveModes(this.ids,this.destinationId);
 }

 class SearchQuery extends ExplorerEvent{
  final String query;
  SearchQuery(this.query);
 }
