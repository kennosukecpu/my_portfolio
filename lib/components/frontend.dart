import 'package:material_ui/material_ui.dart';

class Frontend extends StatelessWidget {
  const Frontend({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> names = {'田中', '佐藤', '鈴木'};

    return Scaffold(
      appBar: AppBar(const Text('会員一覧')),
      body: ListView.builder(
        itemCount: names.length,
        itemBuilder: (context, index) {
          return ListTile(title: Text(names[index]));
        },
      ),
    );
  }
}
