class UpComingTaskModel {
  dynamic id;
  dynamic userId;
  dynamic categoryId;
  dynamic reminderDate;
  dynamic image;
  dynamic appointment;
  dynamic note;
  dynamic noteGerman;
  dynamic nitrogen;
  dynamic potassium;
  dynamic cadium;
  dynamic categoryData;
  dynamic createdAt;
  dynamic updatedAt;
  Null? deletedAt;
  CategoryDetail? categoryDetail;

  UpComingTaskModel(
      {this.id,
        this.userId,
        this.categoryId,
        this.reminderDate,
        this.image,
        this.appointment,
        this.note,
        this.noteGerman,
        this.nitrogen,
        this.potassium,
        this.cadium,
        this.categoryData,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.categoryDetail});

  UpComingTaskModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    categoryId = json['category_id'];
    reminderDate = json['reminder_date'];
    image = json['image'];
    appointment = json['appointment'];
    note = json['note'];
    noteGerman = json['note_german'];
    nitrogen = json['nitrogen'];
    potassium = json['potassium'];
    cadium = json['cadium'];
    categoryData = json['category_data'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    categoryDetail = json['categoryDetail'] != null
        ? new CategoryDetail.fromJson(json['categoryDetail'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['category_id'] = this.categoryId;
    data['reminder_date'] = this.reminderDate;
    data['image'] = this.image;
    data['appointment'] = this.appointment;
    data['note'] = this.note;
    data['note_german'] = this.noteGerman;
    data['nitrogen'] = this.nitrogen;
    data['potassium'] = this.potassium;
    data['cadium'] = this.cadium;
    data['category_data'] = this.categoryData;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    if (this.categoryDetail != null) {
      data['categoryDetail'] = this.categoryDetail!.toJson();
    }
    return data;
  }
}

class CategoryDetail {
  dynamic id;
  dynamic name;
  dynamic nameGerman;

  CategoryDetail({this.id, this.name, this.nameGerman});

  CategoryDetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    nameGerman = json['name_german'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_german'] = this.nameGerman;
    return data;
  }
}
