import 'dart:io';
class Item {
  int? id;
  List<File> images;
  String title;
  String body;
  bool favorite;

  Item({
    this.id,
    required this.images,
    required this.title,
    required this.body,
    required this.favorite,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'images': images.map((file) => file.path).toList().join(','), // Store as comma-separated paths
      'title': title,
      'body': body,
      'favorite': favorite ? 1 : 0,
    };
  }

  factory Item.fromMap(Map<String, dynamic> map) {
    return Item(
      id: map['id'],
      images: (map['images'] as String).split(',').map((path) => File(path)).toList(),
      title: map['title'],
      body: map['body'],
      favorite: map['favorite'] == 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'images': images.map((file) => file.path).toList(),
      'title': title,
      'body': body,
      'favorite': favorite,
    };
  }

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      images: (json['images'] as List<dynamic>).map((path) => File(path)).toList(),
      title: json['title'],
      body: json['body'],
      favorite: json['favorite'],
    );
  }
}
