

// import 'package:shared_preferences/shared_preferences.dart';

// class HelperFunctions{
//   static String sharedPreferenceUserLoggedInKey = "ISLOGGEDIN";
//   static String sharedPreferenceUserCheckedOnBoard = "OnBoard";
  
//   static Future<bool> saveOnBoardSharedPreference(bool userName) async {
//     SharedPreferences preferences = await SharedPreferences.getInstance();
//     return await preferences.setBool(
//         sharedPreferenceUserCheckedOnBoard, userName);
//   }
//   static Future<bool?> getOnBoardSharedPreference() async {
//     SharedPreferences preferences = await SharedPreferences.getInstance();
//     return preferences.getBool(sharedPreferenceUserCheckedOnBoard);
//   }
  
//   static clearCheckedOnBoardSharedPref() async {
//     SharedPreferences preferences = await SharedPreferences.getInstance();
//     preferences.remove(sharedPreferenceUserCheckedOnBoard);
//   }
// }