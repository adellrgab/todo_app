import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class TaskProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<Task> _tasks = [];
  List<Task> get tasks => _tasks;

  TaskProvider() {
    fetchTasks();
  }

  Future<void> fetchTasks() async {
    final snapshot = await _firestore.collection('tasks').get();
    _tasks = snapshot.docs.map((doc) => Task.fromMap(doc.data(), doc.id)).toList();
    notifyListeners();
  }

  Future<void> addTask(Task task) async {
    final docRef = await _firestore.collection('tasks').add(task.toMap());
    task.id = docRef.id;
    _tasks.add(task);
    notifyListeners();
  }

  Future<void> deleteTask(Task task) async {
    await _firestore.collection('tasks').doc(task.id).delete();
    _tasks.remove(task);
    notifyListeners();
  }

  Future<void> updateTask(Task task) async {
    await _firestore.collection('tasks').doc(task.id).update(task.toMap());
    notifyListeners();
  }
}
