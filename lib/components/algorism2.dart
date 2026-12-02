class Algorithm2 extends StatelessWidget {
  const Algorithm2({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title:const Text('メンバー'),
      ),
      body: ListView.builder(
        itemsCount: members.length,
        itemBuilder: (context, index) {
          final member = members[index];
          return ListTile(
            title: Text(member.name),
            trailing: Text('${member.age}'),
          );
        },
           )
  }
}
