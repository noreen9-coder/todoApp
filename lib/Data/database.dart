import 'package:hive/hive.dart';

class ToDoDataBase {
  List toDoList = [];
  //reference the box
  final _box = Hive.box('Box');

  //run this method if this is the first time ever opening this app
  void createInitialData() {
    toDoList = [
      ['This is a first task', false],
      ['This is a second task', true],
    ];
  }

  // load Data From Database
  void loadData() {
    toDoList = _box.get('TODOLIST');
  }

  // Update The Data
  void updateDataBase() {
    _box.put("TODOLIST", toDoList);
  }
}
