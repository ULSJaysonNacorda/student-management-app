import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;


class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  String email = '';
  String password = '';

/*
  * Code to Test API
  void login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => DashboardScreen()),
      );
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(
              "Error",
              style: TextStyle(color: Colors.red)
          ),
          content: Text("Validation failed. Please fill all fields correctly."),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("OK"),
            ),
          ],
        ),
      );
    }
  }

  void testApi() async {
      final response = await http.get(
        Uri.parse('https://jsonplaceholder.typicode.com/posts'),
      );

      print(response.body);
    }
  *
  */

  void login() async {
    print("LOGIN START ✅");

    final response = await http.post(
      Uri.parse('http://10.104.155.124:8000/api/login'), // change if real phone
      headers: {'Accept': 'application/json'},
      body: {
        'email': email,
        'password': password,
      },
    );

    print("RESPONSE: ${response.body}");

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      String token = data['token'];

      print("TOKEN: $token ✅");

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => DashboardScreen()),
      );
    } else {
      print("LOGIN FAILED ❌");

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(
              "Login Failed",
            style: TextStyle(color: Colors.red),
          ),
          content: Text("Invalid credentials"),
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Smart Student System",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),

              TextFormField(
                decoration: InputDecoration(labelText: "Email"),
                validator: (value) =>
                value!.isEmpty ? 'Enter email' : null,
                onChanged: (value) => email = value,
              ),

              TextFormField(
                decoration: InputDecoration(labelText: "Password"),
                obscureText: true,
                validator: (value) =>
                value!.length < 6 ? 'Min 6 chars' : null,
                onChanged: (value) => password = value,
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: login, // 👈 change this temporarily
                child: Text("Login"),
              )
            ],
          ),
        ),
      ),
    );
  }
}