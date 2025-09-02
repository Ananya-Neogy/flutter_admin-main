/*
{
    "error": 0,
    "data": [
        {
            "_id": "658ec95bdeacfb00ccbb8c38",
            "country": "Afghanistan",
            "code": "93",
            "iso": "AF"
        }
        ]
 }
 */

class CountryCodeModel {
  int? error;
  List<Data>? data;

  CountryCodeModel({this.error, this.data});

  CountryCodeModel.fromJson(Map<String, dynamic> json) {
    error = json['error'];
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? sId;
  String? country;
  String? code;
  String? iso;

  Data({this.sId, this.country, this.code, this.iso});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    country = json['country'];
    code = json['code'];
    iso = json['iso'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['country'] = this.country;
    data['code'] = this.code;
    data['iso'] = this.iso;
    return data;
  }
}
