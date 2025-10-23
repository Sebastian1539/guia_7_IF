class Guide {
  int? id;
  String title;
  String content;
  String imagePath;

  Guide({this.id, required this.title, required this.content, required this.imagePath});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'imagePath': imagePath,
    };
  }

  factory Guide.fromMap(Map<String, dynamic> map) {
    return Guide(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      imagePath: map['imagePath'] ?? '',
    );
  }
}
