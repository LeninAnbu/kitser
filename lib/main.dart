import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kitser_app/Pages/Initialpage/InitialPage.dart';
import 'package:kitser_app/constants/allroutes.dart';
import 'package:kitser_app/constants/colors.dart';
import 'package:kitser_app/controller/DashboardController/DashboardController.dart';
import 'package:kitser_app/controller/DesigncheckController/DesignCheckController.dart';
import 'package:kitser_app/controller/DrawingController/DrawingController.dart';
import 'package:kitser_app/controller/Engginfocontroller/Engginfocontroller.dart';
import 'package:kitser_app/controller/InitialController/initialController.dart';
import 'package:kitser_app/controller/SiteinfoController/SitevisitController.dart';
import 'package:kitser_app/controller/cusinfoController/cusinfocontroller.dart';
import 'package:kitser_app/controller/loginController.dart/loginController.dart';
import 'package:kitser_app/controller/measureController/MeasureController.dart';
import 'package:kitser_app/controller/projectpagecontroller/newprojectController.dart';
import 'package:kitser_app/controller/projectpagecontroller/projectpagecontroller.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => InitialController()),
        ChangeNotifierProvider(create: (_) => LoginCOntroller()),
         ChangeNotifierProvider(create: (_) => DesignChecklistcontrol()),
          ChangeNotifierProvider(create: (_) => projectpagecontroller()),
           ChangeNotifierProvider(create: (_) => newprojectcontroller()),
           ChangeNotifierProvider(create: (_) => DashBoardController()),
           ChangeNotifierProvider(create: (_) => cusinfocontroller()),
           ChangeNotifierProvider(create: (_) => Drawingcontroller()),
           ChangeNotifierProvider(create: (_) => siteinfocontroller()),
           ChangeNotifierProvider(create: (_) => Measurecontroller()),
           ChangeNotifierProvider(create: (_) => Engginfocontroller()),
           
           
           
           
          
         
        
      ],
      child: Consumer<InitialController>(builder: (context, langcon, child) {
        return GetMaterialApp(
          title: 'kitser modular',
          debugShowCheckedModeBanner: false,
          theme:langcon.getthemeData,
          // ThemeData(
          //   primaryColor: kprimarylightccolor,

          //   // colorScheme: ColorScheme.fromSeed(seedColor: C),
          //   useMaterial3: false,
          // ),

          home: InitialPage(),
          getPages: Routes.allRoutes,
          builder: (context, child) {
            return MediaQuery(
                data: MediaQuery.of(context).copyWith(textScaleFactor: 0.9),
                child: child!);
          },
        );
      }),
    );
  }
}
