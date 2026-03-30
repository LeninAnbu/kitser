

import 'package:get/get.dart';
import 'package:kitser_app/Pages/DashBoard/DashboardPage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/newprojectpage.dart';
import 'package:kitser_app/Pages/DesignChecklist/Screens/Designchecklistpage.dart';
import 'package:kitser_app/Pages/DesignChecklist/Screens/designsecond.dart';
import 'package:kitser_app/Pages/Drawingpage/DrawingPage.dart';
import 'package:kitser_app/Pages/Engginfopage/pages/engginfopage.dart';
import 'package:kitser_app/Pages/Initialpage/InitialPage.dart';
import 'package:kitser_app/Pages/LoginPage/Loginpage.dart';
import 'package:kitser_app/Pages/LoginPage/logincheck.dart';
import 'package:kitser_app/Pages/MeasurementPage/Screens/Mesurementpage.dart';
import 'package:kitser_app/Pages/cusinfopage/cusinfopage.dart';
import 'package:kitser_app/Pages/siteinfoPage/Screens/siteinfopage.dart';
import 'package:kitser_app/constants/constantroutes.dart';

class Routes {
  static List<GetPage> allRoutes = [
    
    GetPage<dynamic>(
        name: ConstantRoutes.engginfo,
        page: () => const Engginfopage(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
      GetPage<dynamic>(
        name: ConstantRoutes.measurement,
        page: () => const measurementpage(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
     GetPage<dynamic>(
        name: ConstantRoutes.siteinfopage,
        page: () => const siteinfopage(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
    GetPage<dynamic>(
        name: ConstantRoutes.drawingpage,
        page: () => const Drawingpage(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
     GetPage<dynamic>(
        name: ConstantRoutes.cusinfopage,
        page: () => const cusinfopage(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
       GetPage<dynamic>(
        name: ConstantRoutes.loginPagecheck,
        page: () => const LoginPagecheck(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
         GetPage<dynamic>(
        name: ConstantRoutes.newprojectpage,
        page: () => const Newprojectpage(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
         GetPage<dynamic>(
        name: ConstantRoutes.designchecklist2,
        page: () => const DesignCheck22(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
      // GetPage<dynamic>(
      //   name: ConstantRoutes.designchecklist,
      //   page: () => const DesignChecklist(),
      //   transition: Transition.fade,
      //   transitionDuration:const Duration(seconds: 1)),
     GetPage<dynamic>(
        name: ConstantRoutes.initialscreen,
        page: () => const InitialPage(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
         GetPage<dynamic>(
        name: ConstantRoutes.dashboard,
        page: () =>  Dashboard(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
        GetPage<dynamic>(
        name: ConstantRoutes.loginscreen,
        page: () => const LoginPage(),
        transition: Transition.fade,
        transitionDuration:const Duration(seconds: 1)),
  ];
}