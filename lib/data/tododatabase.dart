import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class tododb {
  final _mybox = Hive.box("myBox");
  List todoList = [];

  void initdata() {
    todoList = [
      ["Add Task", false],
      ["Swipe Right", false],
    ];
  }

  void loaddata() {
    todoList = _mybox.get("TODOLIST");
  }

  void updatedata() {
    _mybox.put("TODOLIST", todoList);
  }
}
