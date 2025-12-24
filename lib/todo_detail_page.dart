class ToDoEntity {
  final String title;
  final String? description;
  final bool isFavorite;
  final bool isDone;

  ToDoEntity({
    //이름
    required this.title,
    //설명
    this.description,
    //즐겨찾기
    this.isFavorite = false,
    //완료 여부
    this.isDone = false,
  });
}
