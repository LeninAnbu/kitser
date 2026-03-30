
import 'package:flutter/material.dart';

class activitypage extends StatefulWidget {
  const activitypage({super.key});

  @override
  State<activitypage> createState() => _activitypageState();
}

class _activitypageState extends State<activitypage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("ACTIVITY DETAILS"),
        centerTitle: true,
        automaticallyImplyLeading :false
      ),
      body: Center(
        child: Text("Activity Page"),
      ),
    );
  }
}