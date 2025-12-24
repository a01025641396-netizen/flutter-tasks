import 'package:flutter/material.dart';
import 'package:flutter_tasks/add_todo_modal.dart';
import 'package:flutter_tasks/todo_detail_page.dart';

String title = "승현 s Tasks";

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  //기억 장치 생성
  State<HomePage> createState() => _HomePageState();
}

//기억장치 없으면 내가 키보드에 입력한걸 기억못함
class _HomePageState extends State<HomePage> {
  //목록 바구니
  List<ToDoEntity> todoList = [];
  //제목을 받아오는 함수
  void saveToDo(ToDoEntity todo) {
    //새로운내용추가
    setState(() {
      //목록 바구니에 추가
      todoList.add(todo);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //키보드에 가려지지않게 함
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        //앱바 색상 화이트로 바꾸기
        backgroundColor: Colors.white,
        //제목을 강제로 중앙에 오게 합니다.
        centerTitle: true,
        //제목에 사이즈 정하기
        title: Text(
          title,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),

      //나머지 부분 색상 회색
      backgroundColor: Colors.grey,
      body: Column(
        children: [
          if (todoList.isEmpty)
            Container(
              //가로 길이 조정 //최대로
              width: double.infinity,
              //인터리어 세트
              decoration: BoxDecoration(
                color: Colors.white,
                //박스끝부분 둥글게 해준다
                borderRadius: BorderRadius.circular(12),
              ),
              //박스 바깥쪽 여백 간격을 20씩 벌려줌
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.all(20),
              //박스 안쪽 여백20
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/111.webp',
                    width: 100,
                    height: 100,
                  ),

                  Text(
                    "아직 할일이 없음",
                    textAlign: TextAlign.center,
                    //글자 굵기를 늘려줍니다
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  //\n으로 글자 내리기
                  Text(
                    //$myAppTitle
                    "할일을 추가하고 $title에서 할 \n일을 추적하세요",
                    //중앙열로 강제이동
                    textAlign: TextAlign.center,
                    //글자 크기및 높이
                    style: TextStyle(fontSize: 14, height: 1.5),
                  ),
                ],
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: todoList.length,
                itemBuilder: (context, index) {
                  final todo = todoList[index];
                  return ToDoView(
                    todo: todo,
                    // 완료 상태 토글 (새 객체로 교체)
                    onTogglDone: () {
                      setState(() {
                        todoList[index] = ToDoEntity(
                          title: todo.title,
                          isDone: !todo.isDone,
                          isFavorite: todo.isFavorite,
                        );
                      });
                    },
                    // 즐겨찾기 상태 토글 (새 객체로 교체)
                    onToggleFavorite: () {
                      setState(() {
                        todoList[index] = ToDoEntity(
                          title: todo.title,
                          isDone: todo.isDone,

                          isFavorite: !todo.isFavorite,
                        );
                      });
                    },
                  );
                },
              ),
            ),
        ],
      ),
      // 플러팅 액션 버튼:화면의 떠있는 버튼
      floatingActionButton: FloatingActionButton(
        //행동 지정
        onPressed: () {
          //주소,바구니의 함수
          addTodo(context, saveToDo);
        },
        //동근 모양으로 고정
        shape: CircleBorder(),
        //배경색 빨강
        backgroundColor: Colors.red,
        //+모양 아이콘  //컬러로 하얀색
        child: Icon(Icons.add, color: Colors.white, size: 24),
      ),

      //아이콘 방향 정하기
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

class ToDoView extends StatelessWidget {
  final ToDoEntity todo;
  final VoidCallback onToggleFavorite;
  final VoidCallback onTogglDone;

  const ToDoView({
    super.key,
    required this.todo,
    required this.onToggleFavorite,
    required this.onTogglDone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onTogglDone,
            icon: Icon(
              //일할이 끝났을때
              todo.isDone ? Icons.check_circle : Icons.circle_outlined,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            // 2. 글자가 남은 공간을 다 차지하게 함
            child: Text(
              todo.title, // 할 일 제목 표시
              style: TextStyle(
                // 3. 완료됐으면 취소선, 아니면 보통 글자
                decoration:
                    todo.isDone
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 12), // 4. 글자와 별 버튼 사이 12 띄우기
          IconButton(
            onPressed: onToggleFavorite, // 별 버튼 함수 연결
            icon: Icon(
              todo.isFavorite ? Icons.star : Icons.star_border,
              color: todo.isFavorite ? Colors.yellow : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
