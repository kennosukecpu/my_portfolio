class MemberListPage extends StatelessWidget {
  const MemberListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final members = {'田中': 34, '佐藤': 25, '鈴木': 41, '高橋': 29, '伊藤': 52};
    final entries = members.entries.toList();     // Map を、リストに変える

    return Scaffold(
      appBar: AppBar(title: const Text('会員一覧')),
      body: ListView.builder(
        itemCount: members.length,
        itemBuilder: (context, index) {
          final entry = entries[index];            // index 番目の1人分
          return ListTile(
            title: Text(entry.key),                      // 名前
            trailing: Text('${entry.value}'),                    // 年齢(右端に出る)
          );
        },
      ),
    );
  }
}