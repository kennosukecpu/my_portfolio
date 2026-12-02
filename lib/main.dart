import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final members = {'田中': 34, '佐藤': 25, '鈴木': 41};

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('会員一覧')),
        body: Column(
          children: [
            for (final entry in members.entries)
             if( entry.value >= 30)
              Row(
                children: [
                  Text(entry.key),
                  SizedBox(width: 16),
                  Text('${entry.value}'),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
