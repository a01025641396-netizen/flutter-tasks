import 'package:flutter/material.dart';

import 'package:flutter_tasks/todo_detail_page.dart';

// 컴퓨터가 어느 화면인지 알게 해줘요
void addTodo(BuildContext context, Function(ToDoEntity) saveToDo) {
  //바텀시트임
  showModalBottomSheet(
    //context를 왼쪽
    context: context,
    //사용자 입력 적용
    isScrollControlled: true,
    //사용자가 입력을 하면 그때 해줘
    builder: (context) {
      return AddTodoBottomSheet(saveTodo: saveToDo);
    },
  );
}

class AddTodoBottomSheet extends StatefulWidget {
  const AddTodoBottomSheet({super.key, required this.saveTodo});

  final void Function(ToDoEntity todo) saveTodo;
  @override
  State<AddTodoBottomSheet> createState() => AddTodoBottomSheetState();
}

class AddTodoBottomSheetState extends State<AddTodoBottomSheet> {
  //사용자가 누르기전에 꺼져있는 상자
  bool showDescription = false;
  bool isFavorite = false;
  String title = '';
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        //키보드와 상태창을 같이 올라가게 해줌
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20,
        right: 20,
        top: 12,
      ),
      child: Column(
        //min최소값
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            //앱 화면 진입시 입력창에 입력하지 않아도 키보드 가 올라오고 입력가능하게 해줌
            autofocus: true,
            // 입력할곳 택스처
            decoration: InputDecoration(hintText: '새 할 일'),
            style: TextStyle(fontSize: 16),
            maxLines: 1,
            //사용자의 엔터키 모양을 완료로 바꿈
            textInputAction: TextInputAction.done,
            onChanged: (value) {
              setState(() {
                title = value; // 글자가 바뀔 때마다 title에 저장하고 화면을 새로고침함
              });
            },

            //사용자가 키보드에서 엔터(완료)를 딱 쳤을 때 실행되는 함수
            onSubmitted: (title) {
              //trim()에 글자가 들어있나isNotEmpty한테 물어봄
              if (title.trim().isNotEmpty) {
                //저장
                widget.saveTodo(ToDoEntity(title: title));
                // 다끝나면 바텀시트의 입력창을 내려줌
                Navigator.pop(context);
              }
            },
          ),
          if (showDescription)
            TextField(
              decoration: InputDecoration(
                hintText: '세부정보 추가',
                border: InputBorder.none,
              ),
              style: TextStyle(fontSize: 14),
            ),
          Row(
            children: [
              //누를수 있는 아이콘
              if (!showDescription)
                IconButton(
                  icon: Icon(Icons.short_text_rounded, size: 24),
                  //행동 지정
                  onPressed: () {
                    setState(() {
                      showDescription = true;
                    });
                  },
                ),

              //설정 실행시 작동안하는 조건문
              if (!isFavorite)
                IconButton(
                  icon: Icon(Icons.star_border, size: 24),
                  //행동 지정
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                )
              else
                IconButton(
                  icon: Icon(Icons.star, size: 24),
                  onPressed: () {
                    setState(() {
                      isFavorite = !isFavorite;
                    });
                  },
                ),
              //오른쪽으로 보내기
              Spacer(),

              if (title.trim().isNotEmpty)
                TextButton(
                  child: Text("저장", style: TextStyle(color: Colors.blue)),
                  onPressed: () {
                    widget.saveTodo(ToDoEntity(title: title));
                    Navigator.pop(context);
                  },
                )
              else
                // [글자가 없을 때] 비활성화된 회색 버튼
                TextButton(
                  child: Text("저장", style: TextStyle(color: Colors.grey)),
                  onPressed: null, // null을 주면 클릭이 차단됩니다.
                ),
            ],
          ),
        ],
      ),
    );
  }
}
