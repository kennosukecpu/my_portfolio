import 'package:material_ui/material_ui.dart';

class CustomerListPage extends StatelessWidget {
  final List<String> names;
  const CustomerListPage({super.key,required this.names});

 @override
 Widget build(BuildContext context) {
  return Scaffold(appBar: AppBar (title:const Text('メンバー')),
  body:ListView.builder(itemCount: names.length,itemBuilder: (context, index){
  return ListTile(title:Text(names[index]));
  },
  ),
 
  );
 }


}
