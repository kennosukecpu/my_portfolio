import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CountButton(
          count: count,
          onPressed: () {
            setState(() {
              count++;
            });
          },
        ),
      ),
    );
  }
}

// ここから、書く
class CountButton extends StatelessWidget {
  // 1. 受け取る値 count(int)を、宣言する
  final int count;

  // 2. 受け取る関数 onPressed(VoidCallback)を、宣言する
  final VoidCallback onPressed;
  // 3. コンストラクタ(super.key、required this.count、required this.onPressed)
 

  // 3. コンストラクタ(super.key、required this.count、required this.onPressed)
const CountButton({super.key, required this.count, required this.onPressed});
  // 4. build: ElevatedButton を返す
  @override
  Widget build(BuildContext context){
    return ElevatedButton(
      onPressed: onPressed,
      child: Text('$count'),
    );
  }
  //    onPressed: には、受け取った onPressed を、そのまま、渡す(括弧は付けない)
  //    child: には、Text で、count を表示する
}