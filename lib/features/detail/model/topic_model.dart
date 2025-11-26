class TopicModel {
  final String title;
  final List<TopicItem> topics;

  TopicModel({required this.title, required this.topics});

  factory TopicModel.fromJson(Map<String, dynamic> json) {
    return TopicModel(
      title: json['title'],
      topics:
          (json['topics'] as List).map((e) => TopicItem.fromJson(e)).toList(),
    );
  }
}

class TopicItem {
  final int id;
  final String title;
  final String description;
  final String examples;

  TopicItem({
    required this.id,
    required this.title,
    required this.description,
    required this.examples,
  });

  factory TopicItem.fromJson(Map<String, dynamic> json) {
    return TopicItem(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      examples: json['examples'],
    );
  }
}
