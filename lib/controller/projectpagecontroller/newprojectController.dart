

import 'package:flutter/material.dart';

class newprojectcontroller extends ChangeNotifier{
 List<TextEditingController> mycontroller =
      List.generate(50, (i) => TextEditingController());
  List<GlobalKey<FormState>> formkey =
      List.generate(20, (i) => GlobalKey<FormState>()); 
      init(){
        clearall();
        notifyListeners();
      }
      clearall(){
        mycontroller[1].clear();
        mycontroller[2].clear();
        mycontroller[3].clear();
        mycontroller[4].clear();
        mycontroller[5].clear();
        mycontroller[6].clear();
        mycontroller[7].clear();
        mycontroller[8].clear();
        notifyListeners();
      }
}