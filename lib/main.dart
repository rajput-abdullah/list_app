import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ShoppingListPage(),
    );
  }
}
class Item {
  final String name;
  bool bought;
  Item(this.name, {this.bought = false});
}

class ShoppingListPage extends StatefulWidget {
  const ShoppingListPage({super.key});

  @override
  State<ShoppingListPage> createState() => _ShoppingListPageState();
}

class _ShoppingListPageState extends State<ShoppingListPage> {
  final _controller = TextEditingController();
  final List<Item> _items = [];
  
  void _addItem() {
    final text = _controller.text.trim();
    if(text.isEmpty) return;
    setState(() => _items.add(Item(text)));
    _controller.clear();
  }
  
  @override void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final boughtCount = _items.where((i)=> i.bought).length;
    
    return Scaffold(
      appBar: AppBar(title: Text("Shopping List"),),
      body: Padding(padding: EdgeInsets.all(16),
      child: Column(
        children: [
          Text("$boughtCount of ${_items.length} bought"),
          const SizedBox(height: 12,),
          Row(
            children: [
              Expanded(child: TextField(
                controller: _controller,
                decoration: const InputDecoration(
                  labelText: 'Label name',
                      border : OutlineInputBorder()
                ),
                onSubmitted: (_)=> _addItem(),

              )),
              SizedBox(width: 8,),
              ElevatedButton(onPressed: _addItem, child: const Text("Add"))
            ],
          ),
          const SizedBox(height: 12,),
          Expanded(child: _items.isEmpty
              ?
              const Center(child: Text('No items yet')) :
              ListView.builder(
                itemCount: _items.length,
                  itemBuilder: (context, index){
                  final item = _items[index];
                  return ListTile (

                    leading: Checkbox(value: item.bought,
                        onChanged: (v)=> setState(()=> item.bought = v ?? false),
                  ),
                      title:Text(item.name,
                      style: TextStyle(decoration: item.bought ?
                          TextDecoration.lineThrough : null,
                       ),) ,
                      trailing: IconButton(
                          icon: Icon(Icons.delete),
                        onPressed: ()=> setState(() =>_items.removeAt(index),)
                      ),
                      onTap: ()=>setState(()=> item.bought=!item.bought));
                      

                  })


          )

        ],
      ),
      ),
      
    );
  }
}

