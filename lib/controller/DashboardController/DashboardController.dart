

import 'package:flutter/material.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/activiespage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/homepage22.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/newprojectpage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/personpage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/projectpage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/schedulepage.dart';

class DashBoardController extends ChangeNotifier{
   int index=0;
   init(){
    index=0;
    notifyListeners();
   }
     final pages = [
    const homepage22(),
    const projectpage(),
    const activitypage(),
    const Schedulepage(),
     const personpage(),
     Newprojectpage(),
  ];
}