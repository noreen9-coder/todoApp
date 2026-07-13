import 'package:flutter/material.dart';
import 'package:new_app/Data/database.dart';
import 'package:new_app/util/dialod_box.dart';
import 'package:new_app/util/todo_title.dart';
import 'package:hive_flutter/hive_flutter.dart';

// StateFulWidget is a Widgetthat has mutabe state.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //reference the hive box
  final _box = Hive.box('Box');
  ToDoDataBase db = ToDoDataBase();

  @override
  void initState() {
    // لو اول مره يفتح الابلكيشن انشاء داتا
    if (_box.get("TODOLIST") == null) {
      db.createInitialData();
    } else {
      db.loadData();
    }
    super.initState();
    db.updateDataBase();
  }

  // text Controller
  final _controller = TextEditingController();
  //Save New Task
  void saveNewTask() {
    setState(() {
      db.toDoList.add([_controller.text, false]);
      // Clear the textfield after adding the task
      _controller.clear();
    });
    Navigator.of(context).pop();
    db.updateDataBase();
  }

  // Checkbox was tapped
  void checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateDataBase();
  }

  // Create a new task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
    db.updateDataBase();
  }

  // Delet Task
  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDataBase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(title: Center(child: Text('TO DO List'))),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),
      // listView > عشان يسكرول في اتجاهات معينه يبقى في قابليه للكونتينر
      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context, index) {
          return TodoTitle(
            taskName: db.toDoList[index][0],
            taskcompleted: db.toDoList[index][1],
            onChanged: (value) => checkBoxChanged(value, index),
            deleteFunction: (Context) => deleteTask(index),
          );
        },
      ),
    );
  }
}
