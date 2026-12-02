import 'package:flutter/material.dart';

class MemberModel extends ChangeNotifier {
  List<String> names = [];

  void add(String name) {
    names.add(name);
    notifyListeners();
  }
}

final memberModel = MemberModel();   // 画面の外に、1つだけ作る

void main() {
  runApp(const MaterialApp(home: MemberListPage()));
}

class MemberListPage extends StatelessWidget {
  const MemberListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('メンバー')),
      body:
      ListenableBuilder(
        listenable: memberModel,
        builder: (context,child){
          return ListView.builder(itemCount: memberModel.names.length,
          itemBuilder: (context, index){
            return ListTile(title: Text(memberModel.names[index]));
          });
        }
        ) ,// ここを書く
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          memberModel.add('新しい人');
        },
        child: const Icon(Icons.add),
      ),
     child: Row(children: [
        Text('名前'),
        Expanded(child: TextField()),
        ElevatedButton(onPressed: (){}, child: Text('送信')),
      ],
      )
    );
  }
}