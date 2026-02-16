import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskapp/data/tododatabase.dart';

import '../util/dialog_box.dart';
import '../util/todotile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _mybox = Hive.box('myBox');
  tododb db = tododb();

  void initState() {
    if (_mybox.get("TODOLIST") == null) {
      db.initdata();
    } else {
      db.loaddata();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final _controller = TextEditingController();

    void changed(int index, bool? value) {
      setState(() {
        db.todoList[index][1] = !db.todoList[index][1];
      });
      db.updatedata();
    }

    void saveTask() {
      setState(() {
        db.todoList.add([_controller.text, false]);
        _controller.clear();
      });
      Navigator.of(context).pop();
      db.updatedata();
    }

    void deletetask(int index) {
      setState(() {
        db.todoList.removeAt(index);
      });
      db.updatedata();
    }

    void createTask() {
      showDialog(
        context: context,
        builder: (context) {
          return DialogBox(
            controller: _controller,
            onCancel: () => Navigator.of(context).pop(),
            onSaved: saveTask,
          );
        },
      );
    }

    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: AppBar(
        title: Center(child: const Text("TO DO APP")),
        backgroundColor: Colors.yellow[500],
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createTask,
        child: Icon(Icons.add),
        backgroundColor: Colors.yellow,
      ),
      body: ListView.builder(
        itemCount: db.todoList.length,
        itemBuilder: (context, index) {
          return Todotile(
            taskname: db.todoList[index][0],
            taskCompleted: db.todoList[index][1],
            onChanged: (value) => changed(index, value),
            deletefn: (context) => deletetask(index),
          );
        },
      ),
    );
  }
}
