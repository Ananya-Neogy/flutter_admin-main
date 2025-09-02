/*
{
    "error": 0,
    "message": "All Reaction Lists",
    "data": [
        {
            "_id": "6788dda1c94ef1e2fe32f38b",
            "title": "test like",
            "image": "",
            "status": 1
        }
    ]
}
 */

class AllReactionsApiResModel {
  int? error;
  String? message;
  List<Data>? data;

  AllReactionsApiResModel({this.error, this.message, this.data});

  AllReactionsApiResModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['error'] = this.error;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? sId;
  String? title;
  String? image;
  int? status;

  Data({this.sId, this.title, this.image, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    title = json['title'];
    image = json['image'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['title'] = this.title;
    data['image'] = this.image;
    data['status'] = this.status;
    return data;
  }
}

