class StatisticsModel {
  dynamic category;
  dynamic totalTask;
  List<Stats>? stats;

  StatisticsModel({this.category, this.stats});

  StatisticsModel.fromJson(Map<String, dynamic> json) {
    category = json['category'];
    totalTask = json['total_tasks'];
    if (json['stats'] != null) {
      stats = <Stats>[];
      json['stats'].forEach((v) {
        stats!.add(new Stats.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['category'] = category;
    data['total_tasks'] = totalTask;
    if (stats != null) {
      data['stats'] = stats!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Stats {
  dynamic key;
  dynamic label;
  dynamic value;

  Stats({this.key, this.label, this.value});

  Stats.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    label = json['label'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['key'] = key;
    data['label'] = label;
    data['value'] = value;
    return data;
  }
}
