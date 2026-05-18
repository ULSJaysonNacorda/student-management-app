import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class StudentListScreen extends StatelessWidget {
  final List students = [
    {"name": "John Doe", "course": "IT"},
    {"name": "Jane Smith", "course": "Computer Science"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Students")),

      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(students[index]["name"]),
            subtitle: Text(students[index]["course"]),
            leading: CircleAvatar(
              child: Text(students[index]["name"][0]),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Next module: Add Student form
        },
        child: Icon(Icons.add),
      ),
    );
  }
}