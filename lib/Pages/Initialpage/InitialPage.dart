

import 'dart:developer';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/constants/constantroutes.dart';
import 'package:kitser_app/constants/helper.dart';

class InitialPage extends StatefulWidget {
  const InitialPage({super.key});

  @override
  State<InitialPage> createState() => _InitialPageState();
}

class _InitialPageState extends State<InitialPage> {
   void initState(){
    super.initState();
   }
  @override
  Widget build(BuildContext context) {
     final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        body: Container(
           width: Screens.width(context),
                    height: Screens.padingHeight(context),
          child: Column(
            children: [
              FadeInRight(
                child: Container(
                    width: Screens.width(context),
                      height: Screens.padingHeight(context),
                  child: 
                  IntroductionScreen(
                               done: Text(
                                "Done",
                                style: theme.textTheme.bodyMedium!.copyWith(color: Color(0xff425B74),fontSize: 15,fontWeight: FontWeight.w500),
                              ),
                              onDone: () => gotoHome(context),
                              next: Icon(Icons.arrow_forward,color: Color(0xff425B74),),
                              showSkipButton: true,
                              skip: Text("Skip",style: theme.textTheme.bodyMedium!.copyWith(color:Color(0xff425B74),fontSize: 15,fontWeight: FontWeight.w500),),
                              onSkip: () => gotoHome(context),
                              dotsDecorator: dotsDecorations(theme),
                              // globalBackgroundColor: theme.primaryColor,
                              isProgressTap: false,
                              freeze: false,
                                rawPages: [
                
                                  
                                  firstImage("Asset/initial2.jpeg"),
                                   firstImage("Asset/initial3.jpeg"),
                                    firstImage("Asset/initial4.jpeg")
                
                                ],
                  
                                // pages: [
                                //   PageViewModel(
                                //     title: "",
                                //     body:
                                //         "",
                                //     image: firstImage('Asset/initial1.jpeg'),
                                //     decoration: getPageDecoration(theme),
                                //   ),
                                //   PageViewModel(
                                //     title: "",
                                //     body:
                                //         "",
                                //     image: firstImage('Asset/initial2.jpeg'),
                                //     decoration: getPageDecoration(theme),
                                //   ),
                                //   PageViewModel(
                                //     title: "",
                                //     body:
                                //         "",
                                //     image: firstImage('Asset/initial3.jpeg'),
                                //     decoration: getPageDecoration(theme),
                                //   ),
                                // ],
                              ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget buildrawpage(BuildContext context,String path) {
    return Container(
      // height: Screens.padingHeight(context),
      // width: Screens.width(context),
      // color:Colors.red,
      child: firstImage( path),
    );
  }
  Widget firstImage(String path) => Container(
  color: Colors.white,
  child: Column(
    children: [
      Container(
        height: Screens.padingHeight(context)*0.3,
        width: Screens.width(context),
        alignment: Alignment.topCenter,
        // color: Colors.amber,
        child: Image.asset("Asset/kitserLogo.jpeg",
      
        )),
      Image.asset(
        path,
        filterQuality: FilterQuality.high,
        fit: BoxFit.contain,
      //   width: double.infinity,
      // height: double.infinity,
      ),
    ],
  ),
);
  PageDecoration getPageDecoration(ThemeData theme) => PageDecoration(
      titleTextStyle:
          theme.textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
      bodyTextStyle:
          theme.textTheme.bodyMedium!.copyWith(fontWeight: FontWeight.w300),
//    imagePadding: EdgeInsets.only(top:Screens.padingHeight(context)*0.1),
//    titlePadding: EdgeInsets.only(top:Screens.padingHeight(context)*0.1),
// bodyPadding: EdgeInsets.only(top:Screens.padingHeight(context)*0.05),
      // pageColor: Colors.amber
      );
  void gotoHome(Context) async {
    await HelperFunctions.saveOnBoardSharedPreference(true);
    await HelperFunctions.getOnBoardSharedPreference().then((value) {
      log("onboard: " + value.toString());
    });
    Get.offAllNamed(ConstantRoutes.loginscreen);
  }
  
  DotsDecorator dotsDecorations(ThemeData theme) => DotsDecorator(
      color: Colors.grey, 
      size: Size(10, 10),
      activeSize: Size(30, 10),
      activeColor: Color(0xff425B74),
      activeShape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)));
}