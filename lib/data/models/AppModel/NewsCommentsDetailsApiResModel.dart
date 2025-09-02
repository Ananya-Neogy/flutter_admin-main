class NewsCommentsApiResModel {
  int? status;
  String? message;
  List<Response>? response;
  int? totalComment;

  NewsCommentsApiResModel(
      {this.status, this.message, this.response, this.totalComment});

  NewsCommentsApiResModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['response'] != null) {
      response = <Response>[];
      json['response'].forEach((v) {
        response!.add(Response.fromJson(v));
      });
    }
    totalComment = json['total_comment'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (response != null) {
      data['response'] = response!.map((v) => v.toJson()).toList();
    }
    data['total_comment'] = totalComment;
    return data;
  }
}

class Response {
  String? id;
  int? newsId;
  String? parentId;
  String? userName;
  String? userId;
  String? email;
  String? image;
  String? comment;
  String? reactionImage;
  String? posttime;
  String? commentLikes;
  List<Children>? children;
  int? totalLike;
  int? totalDislike;

  Response(
      {this.id,
        this.newsId,
        this.parentId,
        this.userName,
        this.email,
        this.image,
        this.userId,
        this.comment,
        this.posttime,
        this.commentLikes,
        this.children,
        this.reactionImage,
        this.totalLike,
        this.totalDislike});

  Response.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    newsId = json['news_id'];
    parentId = json['parent_id'];
    userName = json['user_name'];
    email = json['email'];
    image = json['image'];
    userId = json['userId'];
    comment = json['comment'];
    posttime = json['posttime'];
    commentLikes = json['comment_likes'];
    if (json['children'] != null) {
      children = <Children>[];
      json['children'].forEach((v) {
        children!.add(Children.fromJson(v));
      });
    }
    totalLike = json['total_like'];
    totalDislike = json['total_dislike'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['news_id'] = newsId;
    data['parent_id'] = parentId;
    data['user_name'] = userName;
    data['userId'] = userId;
    data['email'] = email;
    data['image'] = image;
    data['comment'] = comment;
    data['posttime'] = posttime;
    data['comment_likes'] = commentLikes;
    if (children != null) {
      data['children'] = children!.map((v) => v.toJson()).toList();
    }
    data['total_like'] = totalLike;
    data['total_dislike'] = totalDislike;
    return data;
  }
}

class Children {
  String? id;
  int? newsId;
  String? parentId;
  String? userName;
  String? userId;
  String? email;
  String? image;
  String? comment;
  String? posttime;
  String? reactionImage;
  String? commentLikes;
  int? totalLike;
  int? totalDislike;

  Children(
      {this.id,
        this.newsId,
        this.parentId,
        this.userName,
        this.email,
        this.image,
        this.userId,
        this.reactionImage,
        this.comment,
        this.posttime,
        this.commentLikes,
        this.totalLike,
        this.totalDislike});

  Children.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    newsId = json['news_id'];
    parentId = json['parent_id'];
    userName = json['user_name'];
    email = json['email'];
    image = json['image'];
    userId = json['userId'];
    comment = json['comment'];
    posttime = json['posttime'];
    commentLikes = json['comment_likes'];
    totalLike = json['total_like'];
    totalDislike = json['total_dislike'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['news_id'] = newsId;
    data['parent_id'] = parentId;
    data['user_name'] = userName;
    data['email'] = email;
    data['image'] = image;
    data['userId'] = userId;
    data['comment'] = comment;
    data['posttime'] = posttime;
    data['comment_likes'] = commentLikes;
    data['total_like'] = totalLike;
    data['total_dislike'] = totalDislike;
    return data;
  }
}
