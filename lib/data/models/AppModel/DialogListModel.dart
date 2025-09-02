
class DialogListModel {
  String id;
  String title;
  String subtitle;
  String createdAt;
  bool isSelected;

  DialogListModel(this.id, this.title, this.subtitle, this.createdAt, this.isSelected);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'createdAt': createdAt,
      'isSelected': isSelected,
    };
  }
}
class WorkspaceUsersDialogModel {
  String id;
  String name;
  String role;
  String userId;
  String userName;

  WorkspaceUsersDialogModel(this.id,this.name,this.role,this.userId,this.userName);

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'userId': userId,
      'userName': userName,

    };
  }
}
