
import 'dart:developer';

import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/activiespage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/homepage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/homepage22.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/newprojectpage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/personpage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/projectpage.dart';
import 'package:kitser_app/Pages/DashBoard/widgets/schedulepage.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/controller/DashboardController/DashboardController.dart';
import 'package:provider/provider.dart';

class Dashboard extends StatefulWidget {
   Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
   @override
  void initState(){
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((timeStamp){


     });

  }
 
    
DateTime? currentBackPressTime;
  
  Future<bool> onbackpress() async {
    DateTime now = DateTime.now();
 setState(() {
           
      });
    if (currentBackPressTime == null ||
        now.difference(currentBackPressTime!) > Duration(seconds: 2)) {
      currentBackPressTime = now;
      print("object");
      setState(() {
        if(context.read<DashBoardController>().index ==5){
 context.read<DashBoardController>().index=1;
     
        }
           });
      
   
      return Future.value(true);
    } else {
      return Future.value(true);
    }
  }
  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    return PopScope(
       canPop: false,
      onPopInvoked: (bool didpop){
        if(didpop) return;
      setState((){
 onbackpress();
 
      });
       
      },
      child: Scaffold(
      // backgroundColor: theme.colorScheme.secondary,
      backgroundColor: Colors.grey[100],
        resizeToAvoidBottomInset: false,
        body:context.read<DashBoardController>(). pages[context.read<DashBoardController>().index],
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            iconTheme: IconThemeData(color: Colors.white),
            textTheme:TextTheme(bodyMedium: TextStyle(fontWeight: FontWeight.w500, fontSize: 13,color: Colors.white),)
          ),
          child: Container(
            padding: EdgeInsets.all(1),
      
            child: Card(
              elevation: 6,
              child: CurvedNavigationBar(
                color: theme.colorScheme.primary,
                height: Screens.padingHeight(context)*0.07,
                animationCurve: Curves.ease,
                backgroundColor :Colors.transparent,
                buttonBackgroundColor: theme.colorScheme.primary,
                items: [
                   Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("Asset/home.png",
          height: Screens.padingHeight(context)*0.03,
          width: Screens.width(context)*0.07,
          color: Colors.white,
          ),
           SizedBox(height: Screens.padingHeight(context)*0.005,),
          Text("Home", )
        ],
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
            Image.asset("Asset/notes.png",  height: Screens.padingHeight(context)*0.03,
          width: Screens.width(context)*0.07,
          color: Colors.white,),
          SizedBox(height: Screens.padingHeight(context)*0.005,),
          // Icon(Icons.search, size: 30, ),
          Text("Project", )
        ],
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("Asset/activity.png",  height: Screens.padingHeight(context)*0.03,
          width: Screens.width(context)*0.07,
          color: Colors.white,),
           SizedBox(height: Screens.padingHeight(context)*0.005,),
          // Icon(Icons.favorite, size: 30,),
          Text("Activities", )
        ],
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
           Image.asset("Asset/calendar.png",  height: Screens.padingHeight(context)*0.03,
          width: Screens.width(context)*0.07,
          color: Colors.white,),
           SizedBox(height: Screens.padingHeight(context)*0.005,),
          // Icon(Icons.person, size: 30, ),
          Text("Schedule", )
        ],
      ),
      Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
            Image.asset("Asset/user.png",  height: Screens.padingHeight(context)*0.03,
          width: Screens.width(context)*0.07,
          color: Colors.white,),
           SizedBox(height: Screens.padingHeight(context)*0.005,),
          Text("Profile", )
        ],
      ),
        // Opacity(opacity: 0.0, child: Icon(Icons.block)),
                ],
                index:context.read<DashBoardController>().index==5?1: context.read<DashBoardController>().index.clamp(0, 4),
                onTap: (ind){
                  setState(() {
                    log("aaaa::"+ind.toString());
                  context.read<DashBoardController>().  index =ind;
                  });
                },
                
              ),
            ),
          ),
        ),
         floatingActionButton:context.read<DashBoardController>().  index ==1? FloatingActionButton(
      onPressed: (){
        setState(() {
          context.read<DashBoardController>().  index =5;
        });
       
      //  Get.toNamed(ConstantRoutes.newprojectpage);
      },
      backgroundColor: theme.colorScheme.primary,
      child: Icon(Icons.add,color:Colors.white,),
      ):null,
      ),
    );
  }
}