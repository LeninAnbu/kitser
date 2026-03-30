
import 'package:flutter/material.dart';
import 'package:kitser_app/constants/colors.dart';

class InitialController extends ChangeNotifier{

  ThemeData themeData = lightmode;
  
  ThemeData get getthemeData => themeData;

  set getthemeData(ThemeData themeData){
    themeData =themeData;
    notifyListeners();

  }
  togglebutton(){
    if(themeData ==lightmode){
      themeData =darkmode;
       notifyListeners();
    }else{
        themeData =lightmode;
        notifyListeners();
    }
  }

}