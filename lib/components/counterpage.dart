import 'package:material_ui/material_ui.dart';

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int count = 0; // 変わるデータ

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('カウンター')),
      body: Column(
        children: [
          Text('$count'), // count を表示
          ElevatedButton(
            onPressed: () {
              setState(() {
                count = count + 1;
              }
              );
            },
            child: const Text('増やす'),),
        ElevatedButton(
            onPressed: () {
              setState(() {
                // 画面を描き直す合図
                count = count - 1; // データを更新
              });
            },
            child: const Text('減らす'),
          ),
        ],
      ),
    );
  }
}
