class ContactCustomFieldModel {
  String date = "";
  String time = "";
  String checklist = "";
  String urlField = "";
  String textField = "";
  String emailField = "";
  String numberField = "";
  String dropdownField = "";

  ContactCustomFieldModel({
    required this.date,
    required this.time,
    required this.checklist,
    required this.urlField,
    required this.textField,
    required this.emailField,
    required this.numberField,
    required this.dropdownField,
  });

  ContactCustomFieldModel.fromJson(Map<String, dynamic> json) {
    date = json['date_'];
    time = json['time_'];
    checklist = json['checklist'];
    urlField = json['url_field'];
    textField = json['text_field'];
    emailField = json['email_field'];
    numberField = json['number_field'];
    dropdownField = json['dropdown_field'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date_'] = date;
    data['time_'] = time;
    data['checklist'] = checklist;
    data['url_field'] = urlField;
    data['text_field'] = textField;
    data['email_field'] = emailField;
    data['number_field'] = numberField;
    data['dropdown_field'] = dropdownField;
    return data;
  }
}
