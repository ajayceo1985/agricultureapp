class PlannerModel {
  dynamic year;
  List<Months>? months;

  PlannerModel({this.year, this.months});

  PlannerModel.fromJson(Map<String, dynamic> json) {
    year = json['year'];
    if (json['months'] != null) {
      months = <Months>[];
      json['months'].forEach((v) {
        months!.add(new Months.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['year'] = this.year;
    if (this.months != null) {
      data['months'] = this.months!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Months {
  dynamic month;
  dynamic monthName;
  List<Events>? events;

  Months({this.month, this.monthName, this.events});

  Months.fromJson(Map<String, dynamic> json) {
    month = json['month'];
    monthName = json['monthName'];
    if (json['events'] != null) {
      events = <Events>[];
      json['events'].forEach((v) {
        events!.add(new Events.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['month'] = this.month;
    data['monthName'] = this.monthName;
    if (this.events != null) {
      data['events'] = this.events!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Events {
  dynamic date;
  dynamic day;
  List<Activities>? activities;

  Events({this.date, this.day, this.activities});

  Events.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    day = json['day'];
    if (json['activities'] != null) {
      activities = <Activities>[];
      json['activities'].forEach((v) {
        activities!.add(new Activities.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['date'] = this.date;
    data['day'] = this.day;
    if (this.activities != null) {
      data['activities'] = this.activities!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Activities {
  dynamic id;
  dynamic title;
  dynamic type;
  dynamic color;
  Raw? raw;

  Activities({this.id, this.title, this.type, this.color, this.raw});

  Activities.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    type = json['type'];
    color = json['color'];
    raw = json['raw'] != null ? new Raw.fromJson(json['raw']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['title'] = this.title;
    data['type'] = this.type;
    data['color'] = this.color;
    if (this.raw != null) {
      data['raw'] = this.raw!.toJson();
    }
    return data;
  }
}

class Raw {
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
  dynamic lastNotifiedAt;
  dynamic createdAt;
  dynamic updatedAt;
  dynamic deletedAt;
  CategoryDetail? categoryDetail;

  Raw(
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
        this.lastNotifiedAt,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.categoryDetail});

  Raw.fromJson(Map<String, dynamic> json) {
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
    lastNotifiedAt = json['last_notified_at'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    categoryDetail = json['categoryDetail'] != null
        ? new CategoryDetail.fromJson(json['categoryDetail'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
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
    data['last_notified_at'] = this.lastNotifiedAt;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = this.id;
    data['name'] = this.name;
    data['name_german'] = this.nameGerman;
    return data;
  }
}
