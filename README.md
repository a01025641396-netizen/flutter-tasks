# 1. 데이터 모델 설계 (ToDoEntity)
모든 필드를 final로 선언하여 데이터의 불변성을 유지했습니다.

제목(title), 상세 설명(description), 즐겨찾기(isFavorite), 완료 여부(isDone)를 포함합니다.


```dart
class ToDoEntity {
  final String title;
  final String? description;
  final bool isFavorite;
  final bool isDone;

  ToDoEntity({
    required this.title,
    this.description,
    this.isFavorite = false,
    this.isDone = false,
  });
}
```
# 2. 메인 화면 및 상태 관리 (HomePage)
todoList라는 리스트 바구니를 만들어 할 일 목록을 관리합니다.

setState를 사용하여 데이터가 추가되거나 변경될 때 화면이 즉각 반응하도록 설계했습니다.

# 3. 조건부 렌더링 (isEmpty)
할 일이 없을 때 짱구 이미지와 함께 안내 문구를 보여주는 Empty State(빈상태)를 구현했습니다.

 ```dart
if (todoList.isEmpty)
  Container(...) // 할 일이 없을 때 보여줄 짱구 화면
else
  Expanded(child: ListView.builder(...)) // 목록이 있을 때 보여줄 리스트
# 4. 할 일 추가 모달창 (AddTodoBottomSheet)
```
showModalBottomSheet를 사용하여 화면 하단에서 입력창이 올라오도록 했습니다.

사용자가 텍스트를 입력하지 않으면 저장 버튼이 비활성화(Grey) 되며, 입력 시 활성화되는 로직을 포함합니다.

키보드가 올라올 때 화면이 가려지지 않도록 viewInsets.bottom 패딩을 적용했습니다.

# 5. 컴포넌트화 및 객체 교체 로직
각 할 일 항목을 ToDoView라는 별도의 위젯으로 분리하여 관리합니다.

final 객체의 특성상 직접 수정이 불가능하므로, 상태 변경 시 기존 데이터를 복사하여 새로운 객체로 교체하는 방식을 사용했습니다.


```dart
// 완료 상태 토글 시 예시
onTogglDone: () {
  setState(() {
    todoList[index] = ToDoEntity(
      title: todo.title,
      isDone: !todo.isDone, // 반전된 상태로 새 객체 생성
      isFavorite: todo.isFavorite,
    );
  });
},
```

