import 'package:flutter/material.dart';
import 'package:todo_app/main.dart';
List<dynamic> myTask = userBox.get('tasks', defaultValue: []);
class ListViewBuilder extends StatefulWidget {
  const ListViewBuilder({super.key});
  @override
  State <ListViewBuilder> createState() =>  ListViewBuilderState();
}

class  ListViewBuilderState extends State <ListViewBuilder> {
  @override
  Widget build(BuildContext context) {
    return Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: myTask.length,
                padding: const EdgeInsets.all(8.0),
                itemBuilder: (context,ind){
                return Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Column(
                    children:[ ListTile(
                      title: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          " ${myTask[ind]["title"]}   ",
                          style: TextStyle(
                            decoration: myTask[ind]["isCompleted"] ? TextDecoration.lineThrough : TextDecoration.none,
                            fontSize: 18,
                            decorationColor: Colors.black,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      tileColor: Colors.teal[100],
                      leading: GestureDetector(
                        onTap: () {
                          setState(() {
                             myTask[ind]["isCompleted"] = !myTask[ind]["isCompleted"];
                          });
                        },
                        child: myTask[ind]["isCompleted"] ? Icon(Icons.check_box, color: Colors.teal) : Icon(Icons.check_box_outline_blank, color: Colors.teal),
                      ),
                      trailing: IconButton(
                        onPressed: () {
                          setState(() {
                            myTask.removeAt(ind);
                            userBox.put('tasks', myTask);
                          });
                        },
                        icon: Icon(Icons.delete, color: const Color.fromARGB(255, 176, 19, 7)),
                      ),
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    ]
                  ),
                );
              }),
            ),
          ],
        );
  }
}



class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.teal,
        title:  Text(
          'Todo App',
          style: TextStyle(
            color: Colors.teal,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListViewBuilder(),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF009688),
        onPressed: () {
            TextEditingController controller = TextEditingController();
            showDialog(
              context: context,
              builder: (context){
              return Column(children: [
                AlertDialog(
                title: Text("Add Task"),
                content: TextField(
                controller: controller,
                decoration: InputDecoration(
                    hintText: "Enter Task",
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    myTask.add({
                      "title": controller.text,
                      "isCompleted": false
                    });
                    userBox.put('tasks', myTask);
                  });
                  Navigator.pop(context);
                },
                child: Text("Add Task"),
              )

              ],);
              
               }
            );
        },
        child: Icon(
          Icons.add
          ),
      ),
    );
  }
}
