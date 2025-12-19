class Note {
  int? id;
  String title;
  String content;
  bool isFavorite;

  Note({
    this.id,
    required this.title,
    required this.content,
    this.isFavorite = false,
  });

  Note.fromMap(Map<String, dynamic> map)
      : id = map["id"],
        title = map["title"],
        content = map["content"],
        isFavorite = map["isFavorite"] == 1;

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "title": title,
      "content": content,
      "isFavorite": isFavorite ? 1 : 0,
    };
  }
}
