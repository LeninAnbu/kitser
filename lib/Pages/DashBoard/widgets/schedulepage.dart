
import 'package:flutter/material.dart';

class Schedulepage extends StatefulWidget {
  const Schedulepage({super.key});

  @override
  State<Schedulepage> createState() => _SchedulepageState();
}

class _SchedulepageState extends State<Schedulepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("SCHEDULE DETAILS"),
        centerTitle: true,
        automaticallyImplyLeading :false
      ),
      body: Center(
        child: Text("Schedule Page"),
      ),
    );
  }
}