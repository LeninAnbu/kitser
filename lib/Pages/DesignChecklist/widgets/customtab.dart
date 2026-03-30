import 'dart:developer';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/controller/DesigncheckController/DesignCheckController.dart';
import 'package:provider/provider.dart';

class DesignCheck22 extends StatefulWidget {
  const DesignCheck22({super.key});

  @override
  State<DesignCheck22> createState() => _DesignCheck22State();
}

class _DesignCheck22State extends State<DesignCheck22> with TickerProviderStateMixin{
  @override
  void initState() {
     controller = new TabController(vsync: this, length: 3, initialIndex: 0);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<DesignChecklistcontrol>().init();
    });
  }
 static const List<Tab> myTabs = <Tab>[
    Tab(text: 'Open'),
    Tab(text: 'In-Process'),
    Tab(text: 'Closed'),
  ];
  TabController? controller;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      // backgroundColor: Colors.grey[200],
      // appBar: AppBar(
      //     title: Text("DESIGN CHECKLIST"),
      //     centerTitle: true,
      //     automaticallyImplyLeading: false),
      body: SafeArea(
        child: Container(
          width: Screens.width(context),
          
          padding: EdgeInsets.symmetric(
            // vertical: Screens.padingHeight(context) * 0.01,
            // horizontal: Screens.width(context) * 0.02,
          ),
          color: theme.colorScheme.primary,
          child: Column(
            children: [
                SizedBox(
                    height: Screens.padingHeight(context)*0.03,
                  ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                
                  Container(
                          
                    child:Text("DESIGN CHECKLIST",
                    style: theme.textTheme.bodyMedium!.copyWith(color: Colors.white,fontSize: 15,fontWeight: FontWeight.w500),
                    )
                        ),
                ],
              ),
                SizedBox(
                    height: Screens.padingHeight(context)*0.03,
                  ),
                 
              Expanded(
                child: Container(
                    width: Screens.width(context),
                    
                    padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(30)
                          )
                    
                      ),
                  child: Column(
                    children: [
                       Container(
                                      padding: EdgeInsets.all(5),
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(5)),
                                      height:
                                          Screens.bodyheight(context) * 0.07,
                                      width: Screens.width(context) ,
                                      child: TabBar(
                                        unselectedLabelColor:
                                            theme.colorScheme.primary,
                                        indicatorColor: theme.colorScheme.primary,
                                        indicator: BoxDecoration(
                                            color: theme.colorScheme.primary,
                                            borderRadius:
                                                BorderRadius.circular(5)),
                                        controller: controller,
                                        tabs: myTabs,
                                      ),
                                    ),
                      Expanded(
                        child: TabBarView(
                          controller: controller,
                          children: [
                             Card(
                              elevation: 2,
                               child: Container(
                                width: Screens.width(context),
                                       padding: EdgeInsets.symmetric(
                                         vertical: Screens.padingHeight(context) * 0.01,
                                         horizontal: Screens.width(context) * 0.01,
                                       ),
                                 child: SingleChildScrollView(
                                   child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                     children: [
                                       Container(
                                                      child: Column(
                                                       crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                           Row(
                                                       children: [
                                                         Container(
                                                           child: Text("Date",
                                                               style: theme.textTheme.bodyMedium!.copyWith(
                                                                   fontWeight: FontWeight.bold,
                                                                   fontSize: 14)),
                                                         ),
                                                         SizedBox(
                                                           width: Screens.width(context) * 0.04,
                                                         ),
                                                         Container(
                                                           width: Screens.width(context) * 0.5,
                                                           child: FadeInRight(
                                                             duration: Duration(milliseconds: 900),
                                                             delay: Duration(milliseconds: 700),
                                                             // curve :Curves.bounceOut,
                                                             from: 200,
                                                             child: TextFormField(
                                                               controller: context
                                                                   .read<DesignChecklistcontrol>()
                                                                   .mycontroller[0],
                                                               readOnly: true,
                                                               decoration: InputDecoration(
                                                                 isDense: true,
                                                                 filled: true,
                                                                 contentPadding: EdgeInsets.symmetric(
                                                                     horizontal: 10, vertical: 10),
                                                                 suffixIcon: InkWell(
                                                                   onTap: () {
                                                                     context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .getDate(context);
                                                                   },
                                                                   child: Icon(
                                                                     Icons.calendar_month,
                                                                     size: 22,
                                                                     color: theme.colorScheme.primary,
                                                                   ),
                                                                 ),
                                                                 suffixIconConstraints: BoxConstraints(
                                                                     maxHeight: 20,
                                                                     // maxWidth: 40,
                                                                     minWidth: 30),
                                                                 fillColor: theme.colorScheme.secondary
                                                                     .withOpacity(0.15),
                                                                 border: OutlineInputBorder(
                                                                     borderRadius: BorderRadius.circular(5),
                                                                     borderSide: BorderSide(
                                                                         color: theme.colorScheme.primary)),
                                                                 enabledBorder: OutlineInputBorder(
                                                                     borderRadius: BorderRadius.circular(5),
                                                                     borderSide: BorderSide(
                                                                         color: theme.colorScheme.primary)),
                                                                 focusedBorder: OutlineInputBorder(
                                                                     borderRadius: BorderRadius.circular(5),
                                                                     borderSide: BorderSide(
                                                                         color: theme.colorScheme.primary)),
                                                                 errorBorder: OutlineInputBorder(
                                                                     borderRadius: BorderRadius.circular(5),
                                                                     borderSide: BorderSide(
                                                                         color: theme.colorScheme.primary)),
                                                                 focusedErrorBorder: OutlineInputBorder(
                                                                     borderRadius: BorderRadius.circular(5),
                                                                     borderSide: BorderSide(
                                                                         color: theme.colorScheme.primary)),
                                                               ),
                                                             ),
                                                           ),
                                                         ),
                                                       ],
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Client Name :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[1],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         ),
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Architect :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[2],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         ),
                                                       ],
                                                     ),
                                                     //2nd Row
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Client Contact No :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[3],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         ),
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Architect Contact No :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[4],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                           
                                                     //Email
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                           
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Email ID :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[5],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         ),
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Architect Email ID :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[6],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                           
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Site Address :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Container(
                                                       child: FadeInRight(
                                                         duration: Duration(milliseconds: 900),
                                                         delay: Duration(milliseconds: 700),
                                                         // curve :Curves.bounceOut,
                                                         from: 200,
                                                         child: TextFormField(
                                                           controller: context
                                                               .read<DesignChecklistcontrol>()
                                                               .mycontroller[7],
                                                           minLines: 5,
                                                           maxLines: 10,
                                                           decoration: InputDecoration(
                                                             isDense: true,
                                                             filled: true,
                                                             contentPadding: EdgeInsets.symmetric(
                                                                 horizontal: 10, vertical: 10),
                                                             fillColor: theme.colorScheme.secondary
                                                                 .withOpacity(0.15),
                                                             border: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             enabledBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             focusedBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             errorBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             focusedErrorBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                           ),
                                                         ),
                                                       ),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Address Location As :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainerssitearea(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Site Coordinator Name :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[8],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         ),
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Site Coordinator Contact No :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[9],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Project Stage :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[10],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         ),
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Project Area :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[11],
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Expected date of Occupancy :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[12],
                                                                     readOnly: true,
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       suffixIcon: InkWell(
                                                                         onTap: () {
                                                                           setState(() {
                                                                             context
                                                                                 .read<
                                                                                     DesignChecklistcontrol>()
                                                                                 .getDate2(context);
                                                                           });
                                                                         },
                                                                         child: Icon(
                                                                           Icons.calendar_month,
                                                                           size: 22,
                                                                           color: theme.colorScheme.primary,
                                                                         ),
                                                                       ),
                                                                       suffixIconConstraints: BoxConstraints(
                                                                           maxHeight: 20,
                                                                           // maxWidth: 40,
                                                                           minWidth: 30),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         ),
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Number of Family Members :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[13],
                                                                     keyboardType: TextInputType.number,
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Address Location As :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainerskitchen(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Row(
                                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                       children: [
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("Referred By :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[14],
                                                                     // readOnly: true,
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       // suffixIcon: Icon(
                                                                       //   Icons.calendar_month,
                                                                       //   size: 22,
                                                                       //   color: theme.colorScheme.primary,
                                                                       // ),
                                                                       // suffixIconConstraints: BoxConstraints(
                                                                       //     maxHeight: 20,
                                                                       //     // maxWidth: 40,
                                                                       //     minWidth: 30),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         ),
                                                         Container(
                                                           width: Screens.width(context) * 0.44,
                                                           child: Column(
                                                             crossAxisAlignment: CrossAxisAlignment.start,
                                                             children: [
                                                               Container(
                                                                 child: Text("For Kitser attended by :",
                                                                     style: theme.textTheme.bodyMedium!
                                                                         .copyWith(
                                                                             fontWeight: FontWeight.bold,
                                                                             fontSize: 14)),
                                                               ),
                                                               SizedBox(
                                                                 height:
                                                                     Screens.padingHeight(context) * 0.004,
                                                               ),
                                                               Container(
                                                                 child: FadeInRight(
                                                                   duration: Duration(milliseconds: 900),
                                                                   delay: Duration(milliseconds: 700),
                                                                   // curve :Curves.bounceOut,
                                                                   from: 200,
                                                                   child: TextFormField(
                                                                     controller: context
                                                                         .read<DesignChecklistcontrol>()
                                                                         .mycontroller[15],
                                                                     keyboardType: TextInputType.number,
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                         )
                                                       ],
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.005,
                                                     ),
                                                    //  Padding(
                                                    //    padding: EdgeInsets.symmetric(
                                                    //        horizontal: Screens.width(context) * 0.05),
                                                    //    child: Divider(color: Colors.black, thickness: 1),
                                                    //  ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.005,
                                                     ),
                                       
                                                        ],
                                                      ),
                                                    ),
                                     ],
                                   ),
                                 ),
                               ),
                             ),
                          Card(
                            elevation: 2,
                            child: Container(
                               width: Screens.width(context),
                                         padding: EdgeInsets.symmetric(
                                           vertical: Screens.padingHeight(context) * 0.01,
                                           horizontal: Screens.width(context) * 0.01,
                                         ),
                              child: SingleChildScrollView(
                                child: Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                            Container(
                                                       child: Text("Kitchen Type :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Container(
                                                       child: FadeInRight(
                                                         duration: Duration(milliseconds: 900),
                                                         delay: Duration(milliseconds: 700),
                                                         // curve :Curves.bounceOut,
                                                         from: 200,
                                                         child: TextFormField(
                                                           controller: context
                                                               .read<DesignChecklistcontrol>()
                                                               .mycontroller[16],
                                                           keyboardType: TextInputType.number,
                                                           decoration: InputDecoration(
                                                             isDense: true,
                                                             filled: true,
                                                             contentPadding: EdgeInsets.symmetric(
                                                                 horizontal: 10, vertical: 10),
                                                             fillColor: theme.colorScheme.secondary
                                                                 .withOpacity(0.15),
                                                             border: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             enabledBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             focusedBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             errorBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             focusedErrorBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                           ),
                                                         ),
                                                       ),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainerkitchentype(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Kitchen Theme :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Container(
                                                       child: FadeInRight(
                                                         duration: Duration(milliseconds: 900),
                                                         delay: Duration(milliseconds: 700),
                                                         // curve :Curves.bounceOut,
                                                         from: 200,
                                                         child: TextFormField(
                                                           controller: context
                                                               .read<DesignChecklistcontrol>()
                                                               .mycontroller[17],
                                                           keyboardType: TextInputType.number,
                                                           decoration: InputDecoration(
                                                             isDense: true,
                                                             filled: true,
                                                             contentPadding: EdgeInsets.symmetric(
                                                                 horizontal: 10, vertical: 10),
                                                             fillColor: theme.colorScheme.secondary
                                                                 .withOpacity(0.15),
                                                             border: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             enabledBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             focusedBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             errorBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             focusedErrorBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                           ),
                                                         ),
                                                       ),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       padding: EdgeInsets.symmetric(
                                                           horizontal: Screens.width(context) * 0.01,
                                                           vertical: Screens.padingHeight(context) * 0.01),
                                                       decoration: BoxDecoration(
                                                           borderRadius: BorderRadius.circular(5),
                                                           border: Border.all(
                                                             color: theme.colorScheme.primary,
                                                           )),
                                                       child: Column(
                                                         crossAxisAlignment: CrossAxisAlignment.start,
                                                         children: [
                                                           Container(
                                                             child: Text("Height :",
                                                                 style: theme.textTheme.bodyMedium!.copyWith(
                                                                     fontWeight: FontWeight.bold,
                                                                     fontSize: 14)),
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Wrap(
                                                               spacing: 1.0,
                                                               runSpacing: 0.0,
                                                               children: listContainerheight(theme)),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           context
                                                                       .read<DesignChecklistcontrol>()
                                                                       .currentoption ==
                                                                   'Counter Top'
                                                               ? Container(
                                                                   child: TextFormField(
                                                                     keyboardType: TextInputType.number,
                                                                     decoration: InputDecoration(
                                                                       isDense: true,
                                                                       filled: true,
                                                                       labelText: "Counter Top",
                                                                       contentPadding: EdgeInsets.symmetric(
                                                                           horizontal: 10, vertical: 10),
                                                                       fillColor: theme.colorScheme.secondary
                                                                           .withOpacity(0.15),
                                                                       border: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       enabledBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       errorBorder: OutlineInputBorder(
                                                                           borderRadius:
                                                                               BorderRadius.circular(5),
                                                                           borderSide: BorderSide(
                                                                               color: theme
                                                                                   .colorScheme.primary)),
                                                                       focusedErrorBorder:
                                                                           OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                     ),
                                                                   ),
                                                                 )
                                                               : context
                                                                           .read<DesignChecklistcontrol>()
                                                                           .currentoption ==
                                                                       'Wall Cabinets'
                                                                   ? Container(
                                                                       child: TextFormField(
                                                                         keyboardType: TextInputType.number,
                                                                         decoration: InputDecoration(
                                                                           isDense: true,
                                                                           filled: true,
                                                                           labelText: "Wall Cabinets",
                                                                           contentPadding:
                                                                               EdgeInsets.symmetric(
                                                                                   horizontal: 10,
                                                                                   vertical: 10),
                                                                           fillColor: theme
                                                                               .colorScheme.secondary
                                                                               .withOpacity(0.15),
                                                                           border: OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                           enabledBorder: OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                           focusedBorder: OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                           errorBorder: OutlineInputBorder(
                                                                               borderRadius:
                                                                                   BorderRadius.circular(5),
                                                                               borderSide: BorderSide(
                                                                                   color: theme.colorScheme
                                                                                       .primary)),
                                                                           focusedErrorBorder:
                                                                               OutlineInputBorder(
                                                                                   borderRadius:
                                                                                       BorderRadius.circular(
                                                                                           5),
                                                                                   borderSide: BorderSide(
                                                                                       color: theme
                                                                                           .colorScheme
                                                                                           .primary)),
                                                                         ),
                                                                       ),
                                                                     )
                                                                   : context
                                                                               .read<
                                                                                   DesignChecklistcontrol>()
                                                                               .currentoption ==
                                                                           'Loft'
                                                                       ? Column(
                                                                           crossAxisAlignment:
                                                                               CrossAxisAlignment.start,
                                                                           children: [
                                                                             Container(
                                                                               child: TextFormField(
                                                                                 keyboardType:
                                                                                     TextInputType.number,
                                                                                 decoration: InputDecoration(
                                                                                   isDense: true,
                                                                                   filled: true,
                                                                                   labelText: "Loft",
                                                                                   contentPadding:
                                                                                       EdgeInsets.symmetric(
                                                                                           horizontal: 10,
                                                                                           vertical: 10),
                                                                                   fillColor: theme
                                                                                       .colorScheme.secondary
                                                                                       .withOpacity(0.15),
                                                                                   border: OutlineInputBorder(
                                                                                       borderRadius:
                                                                                           BorderRadius
                                                                                               .circular(5),
                                                                                       borderSide: BorderSide(
                                                                                           color: theme
                                                                                               .colorScheme
                                                                                               .primary)),
                                                                                   enabledBorder:
                                                                                       OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                   focusedBorder:
                                                                                       OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                   errorBorder: OutlineInputBorder(
                                                                                       borderRadius:
                                                                                           BorderRadius
                                                                                               .circular(5),
                                                                                       borderSide: BorderSide(
                                                                                           color: theme
                                                                                               .colorScheme
                                                                                               .primary)),
                                                                                   focusedErrorBorder:
                                                                                       OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                 ),
                                                                               ),
                                                                             ),
                                                                             SizedBox(
                                                                               height: Screens.padingHeight(
                                                                                       context) *
                                                                                   0.01,
                                                                             ),
                                                                             Row(
                                                                               mainAxisAlignment:
                                                                                   MainAxisAlignment
                                                                                       .spaceBetween,
                                                                               children: [
                                                                                 Container(
                                                                                   width: Screens.width(
                                                                                           context) *
                                                                                       0.44,
                                                                                   child: Column(
                                                                                     crossAxisAlignment:
                                                                                         CrossAxisAlignment
                                                                                             .start,
                                                                                     children: [
                                                                                       Container(
                                                                                         child: Text(
                                                                                             "Loft :",
                                                                                             style: theme
                                                                                                 .textTheme
                                                                                                 .bodyMedium!
                                                                                                 .copyWith(
                                                                                                     fontWeight:
                                                                                                         FontWeight
                                                                                                             .w600,
                                                                                                     fontSize:
                                                                                                         14)),
                                                                                       ),
                                                                                       Wrap(
                                                                                           spacing: 0.0,
                                                                                           runSpacing: 0.0,
                                                                                           children:
                                                                                               listContainerloft(
                                                                                                   theme)),
                                                                                     ],
                                                                                   ),
                                                                                 ),
                                                                                 Container(
                                                                                   width: Screens.width(
                                                                                           context) *
                                                                                       0.44,
                                                                                   child: Column(
                                                                                     children: [
                                                                                       Container(
                                                                                         child: Text(
                                                                                             "Civil loft slab at site :",
                                                                                             style: theme
                                                                                                 .textTheme
                                                                                                 .bodyMedium!
                                                                                                 .copyWith(
                                                                                                     fontWeight:
                                                                                                         FontWeight
                                                                                                             .w600,
                                                                                                     fontSize:
                                                                                                         14)),
                                                                                       ),
                                                                                       Wrap(
                                                                                           spacing: 1.0,
                                                                                           runSpacing: 0.0,
                                                                                           children:
                                                                                               listContainercivilloft(
                                                                                                   theme)),
                                                                                     ],
                                                                                   ),
                                                                                 ),
                                                                               ],
                                                                             )
                                                                           ],
                                                                         )
                                                                       : context
                                                                                   .read<
                                                                                       DesignChecklistcontrol>()
                                                                                   .currentoption ==
                                                                               'Island'
                                                                           ? Container(
                                                                               child: TextFormField(
                                                                                 keyboardType:
                                                                                     TextInputType.number,
                                                                                 decoration: InputDecoration(
                                                                                   isDense: true,
                                                                                   filled: true,
                                                                                   labelText: "Island",
                                                                                   contentPadding:
                                                                                       EdgeInsets.symmetric(
                                                                                           horizontal: 10,
                                                                                           vertical: 10),
                                                                                   fillColor: theme
                                                                                       .colorScheme.secondary
                                                                                       .withOpacity(0.15),
                                                                                   border: OutlineInputBorder(
                                                                                       borderRadius:
                                                                                           BorderRadius
                                                                                               .circular(5),
                                                                                       borderSide: BorderSide(
                                                                                           color: theme
                                                                                               .colorScheme
                                                                                               .primary)),
                                                                                   enabledBorder:
                                                                                       OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                   focusedBorder:
                                                                                       OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                   errorBorder: OutlineInputBorder(
                                                                                       borderRadius:
                                                                                           BorderRadius
                                                                                               .circular(5),
                                                                                       borderSide: BorderSide(
                                                                                           color: theme
                                                                                               .colorScheme
                                                                                               .primary)),
                                                                                   focusedErrorBorder:
                                                                                       OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                 ),
                                                                               ),
                                                                             )
                                                                           : context
                                                                                       .read<
                                                                                           DesignChecklistcontrol>()
                                                                                       .currentoption ==
                                                                                   'Brunch Table'
                                                                               ? Container(
                                                                                   child: TextFormField(
                                                                                     keyboardType:
                                                                                         TextInputType
                                                                                             .number,
                                                                                     decoration:
                                                                                         InputDecoration(
                                                                                       isDense: true,
                                                                                       filled: true,
                                                                                       labelText: "Island",
                                                                                       contentPadding:
                                                                                           EdgeInsets
                                                                                               .symmetric(
                                                                                                   horizontal:
                                                                                                       10,
                                                                                                   vertical:
                                                                                                       10),
                                                                                       fillColor: theme
                                                                                           .colorScheme
                                                                                           .secondary
                                                                                           .withOpacity(
                                                                                               0.15),
                                                                                       border: OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                       enabledBorder: OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                       focusedBorder: OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                       errorBorder: OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                       focusedErrorBorder: OutlineInputBorder(
                                                                                           borderRadius:
                                                                                               BorderRadius
                                                                                                   .circular(
                                                                                                       5),
                                                                                           borderSide: BorderSide(
                                                                                               color: theme
                                                                                                   .colorScheme
                                                                                                   .primary)),
                                                                                     ),
                                                                                   ),
                                                                                 )
                                                                               : Container(),
                                                         ],
                                                       ),
                                                     ),
                                           
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       padding: EdgeInsets.symmetric(
                                                           horizontal: Screens.width(context) * 0.01,
                                                           vertical: Screens.padingHeight(context) * 0.01),
                                                       decoration: BoxDecoration(
                                                           borderRadius: BorderRadius.circular(5),
                                                           border: Border.all(
                                                             color: theme.colorScheme.primary,
                                                           )),
                                                       child: Column(
                                                         crossAxisAlignment: CrossAxisAlignment.start,
                                                         children: [
                                                           Container(
                                                             child: Text("HOB :",
                                                                 style: theme.textTheme.bodyMedium!.copyWith(
                                                                     fontWeight: FontWeight.bold,
                                                                     fontSize: 14)),
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Wrap(
                                                               spacing: 5.0,
                                                               // runSpacing: 10,
                                                               children: listContainerhobmain(theme)),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Container(
                                                             padding: EdgeInsets.symmetric(
                                                                 horizontal: Screens.width(context) * 0.02),
                                                             child: Row(
                                                               mainAxisAlignment:
                                                                   MainAxisAlignment.spaceBetween,
                                                               // crossAxisAlignment: CrossAxisAlignment.stretch,
                                                               children: [
                                                                 Container(
                                                                   child: Column(
                                                                     crossAxisAlignment:
                                                                         CrossAxisAlignment.start,
                                                                     children: [
                                                                       Container(
                                                                         child: Text("No of Burners :",
                                                                             style: theme
                                                                                 .textTheme.bodyMedium!
                                                                                 .copyWith(
                                                                                     fontWeight:
                                                                                         FontWeight.w600,
                                                                                     fontSize: 14)),
                                                                       ),
                                                                       SizedBox(
                                                                         height:
                                                                             Screens.padingHeight(context) *
                                                                                 0.004,
                                                                       ),
                                                                       Container(
                                                                         width: Screens.width(context) * 0.4,
                                                                         child: FadeInRight(
                                                                           duration:
                                                                               Duration(milliseconds: 900),
                                                                           delay:
                                                                               Duration(milliseconds: 700),
                                                                           // curve :Curves.bounceOut,
                                                                           from: 200,
                                                                           child: TextFormField(
                                                                             controller: context
                                                                                 .read<
                                                                                     DesignChecklistcontrol>()
                                                                                 .mycontroller[18],
                                                                             keyboardType:
                                                                                 TextInputType.number,
                                                                             decoration: InputDecoration(
                                                                               isDense: true,
                                                                               filled: true,
                                                                               labelText: "",
                                                                               contentPadding:
                                                                                   EdgeInsets.symmetric(
                                                                                       horizontal: 10,
                                                                                       vertical: 10),
                                                                               fillColor: theme
                                                                                   .colorScheme.secondary
                                                                                   .withOpacity(0.15),
                                                                               border: OutlineInputBorder(
                                                                                   borderRadius:
                                                                                       BorderRadius.circular(
                                                                                           5),
                                                                                   borderSide: BorderSide(
                                                                                       color: theme
                                                                                           .colorScheme
                                                                                           .primary)),
                                                                               enabledBorder:
                                                                                   OutlineInputBorder(
                                                                                       borderRadius:
                                                                                           BorderRadius
                                                                                               .circular(5),
                                                                                       borderSide: BorderSide(
                                                                                           color: theme
                                                                                               .colorScheme
                                                                                               .primary)),
                                                                               focusedBorder:
                                                                                   OutlineInputBorder(
                                                                                       borderRadius:
                                                                                           BorderRadius
                                                                                               .circular(5),
                                                                                       borderSide: BorderSide(
                                                                                           color: theme
                                                                                               .colorScheme
                                                                                               .primary)),
                                                                               errorBorder:
                                                                                   OutlineInputBorder(
                                                                                       borderRadius:
                                                                                           BorderRadius
                                                                                               .circular(5),
                                                                                       borderSide: BorderSide(
                                                                                           color: theme
                                                                                               .colorScheme
                                                                                               .primary)),
                                                                               focusedErrorBorder:
                                                                                   OutlineInputBorder(
                                                                                       borderRadius:
                                                                                           BorderRadius
                                                                                               .circular(5),
                                                                                       borderSide: BorderSide(
                                                                                           color: theme
                                                                                               .colorScheme
                                                                                               .primary)),
                                                                             ),
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ],
                                                                   ),
                                                                 ),
                                                                 Container(
                                                                   // alignment: Alignment.topCenter,
                                                                   child: Column(
                                                                     crossAxisAlignment:
                                                                         CrossAxisAlignment.start,
                                                                     children: [
                                                                       Container(
                                                                         child: Text("With induction :",
                                                                             style: theme
                                                                                 .textTheme.bodyMedium!
                                                                                 .copyWith(
                                                                                     fontWeight:
                                                                                         FontWeight.w600,
                                                                                     fontSize: 14)),
                                                                       ),
                                                                       Wrap(
                                                                           spacing: 1.0,
                                                                           runSpacing: 0.0,
                                                                           children:
                                                                               listContainerburner(theme)),
                                                                     ],
                                                                   ),
                                                                 )
                                                               ],
                                                             ),
                                                           ),
                                                           Container(
                                                               padding: EdgeInsets.symmetric(
                                                                   horizontal:
                                                                       Screens.width(context) * 0.02),
                                                               child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text("Cabinets :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.bold,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.002,
                                                                     ),
                                                                     IntrinsicHeight(
                                                                       child: Row(
                                                                         mainAxisAlignment:
                                                                             MainAxisAlignment.spaceBetween,
                                                                         children: [
                                                                           Container(
                                                                             // width: Screens.width(context)*0.40,
                                                                             child: Column(
                                                                               crossAxisAlignment:
                                                                                   CrossAxisAlignment.start,
                                                                               children: [
                                                                                 Container(
                                                                                   child: Text(
                                                                                       "Cutley tray + 2 pan drawer :",
                                                                                       style: theme.textTheme
                                                                                           .bodyMedium!
                                                                                           .copyWith(
                                                                                               fontWeight:
                                                                                                   FontWeight
                                                                                                       .w600,
                                                                                               fontSize:
                                                                                                   14)),
                                                                                 ),
                                                                                 Wrap(
                                                                                     spacing: 1.0,
                                                                                     runSpacing: 0.0,
                                                                                     children:
                                                                                         listContainercabinet1(
                                                                                             theme)),
                                                                               ],
                                                                             ),
                                                                           ),
                                                                         ],
                                                                       ),
                                                                     ),
                                                                     Container(
                                                                       // width: Screens.width(context)*0.40,
                                                                       child: Column(
                                                                         crossAxisAlignment:
                                                                             CrossAxisAlignment.start,
                                                                         children: [
                                                                           Container(
                                                                             child: Text(
                                                                                 "2 pan drawers below hob and cutlery tray adjacent to it :",
                                                                                 textAlign: TextAlign.center,
                                                                                 style: theme
                                                                                     .textTheme.bodyMedium!
                                                                                     .copyWith(
                                                                                         fontWeight:
                                                                                             FontWeight.w600,
                                                                                         fontSize: 14)),
                                                                           ),
                                                                           Wrap(
                                                                               spacing: 1.0,
                                                                               runSpacing: 0.0,
                                                                               children:
                                                                                   listContainercabinet2(
                                                                                       theme)),
                                                                         ],
                                                                       ),
                                                                     )
                                                                   ])),
                                                           Container(
                                                               padding: EdgeInsets.symmetric(
                                                                   horizontal:
                                                                       Screens.width(context) * 0.02),
                                                               child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text(
                                                                           "Oil pullout preference :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.bold,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.005,
                                                                     ),
                                                                     IntrinsicHeight(
                                                                       child: Row(
                                                                         mainAxisAlignment:
                                                                             MainAxisAlignment.spaceBetween,
                                                                         children: [
                                                                           Container(
                                                                             width: Screens.width(context) *
                                                                                 0.40,
                                                                             child: Column(
                                                                               crossAxisAlignment:
                                                                                   CrossAxisAlignment.start,
                                                                               children: [
                                                                                 Container(
                                                                                   child: Text(
                                                                                       "Right to hob :",
                                                                                       style: theme.textTheme
                                                                                           .bodyMedium!
                                                                                           .copyWith(
                                                                                               fontWeight:
                                                                                                   FontWeight
                                                                                                       .w600,
                                                                                               fontSize:
                                                                                                   14)),
                                                                                 ),
                                                                                 Wrap(
                                                                                     spacing: 1.0,
                                                                                     runSpacing: 0.0,
                                                                                     children:
                                                                                         listContainerhobright(
                                                                                             theme)),
                                                                               ],
                                                                             ),
                                                                           ),
                                                                           Container(
                                                                             width: Screens.width(context) *
                                                                                 0.40,
                                                                             child: Column(
                                                                               crossAxisAlignment:
                                                                                   CrossAxisAlignment.start,
                                                                               children: [
                                                                                 Container(
                                                                                   child: Text(
                                                                                       "left to hob :",
                                                                                       textAlign:
                                                                                           TextAlign.center,
                                                                                       style: theme.textTheme
                                                                                           .bodyMedium!
                                                                                           .copyWith(
                                                                                               fontWeight:
                                                                                                   FontWeight
                                                                                                       .w600,
                                                                                               fontSize:
                                                                                                   14)),
                                                                                 ),
                                                                                 Wrap(
                                                                                     spacing: 1.0,
                                                                                     runSpacing: 0.0,
                                                                                     children:
                                                                                         listContainerhobleft(
                                                                                             theme)),
                                                                               ],
                                                                             ),
                                                                           )
                                                                         ],
                                                                       ),
                                                                     )
                                                                   ])),
                                                         ],
                                                       ),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Hood :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainershoods(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Microwave and oven :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     Wrap(
                                                         spacing: 1.0,
                                                         runSpacing: 0.0,
                                                         children: listContainermicro(theme)),
                                                     context.read<DesignChecklistcontrol>().currentmirco ==
                                                             'Free Standing'
                                                         ? SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           )
                                                         : Container(),
                                                     context.read<DesignChecklistcontrol>().currentmirco ==
                                                             'Free Standing'
                                                         ? Wrap(
                                                             spacing: 5.0,
                                                             // runSpacing: 10,
                                                             children: listContainersmicrochild(theme))
                                                         : Container(),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Refrigerator :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainersrefrigerator(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                    
                                    
                                                      ],),
                                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                                        
                          Card(
                            elevation: 2,
                            child: Container(
                               width: Screens.width(context),
                                         padding: EdgeInsets.symmetric(
                                           vertical: Screens.padingHeight(context) * 0.01,
                                           horizontal: Screens.width(context) * 0.01,
                                         ),
                              child: SingleChildScrollView(
                                child: Column(
                                   crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                                    child: Column(
                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                          Container(
                                                       padding: EdgeInsets.symmetric(
                                                           horizontal: Screens.width(context) * 0.01,
                                                           vertical: Screens.padingHeight(context) * 0.01),
                                                       decoration: BoxDecoration(
                                                           borderRadius: BorderRadius.circular(5),
                                                           border: Border.all(
                                                             color: theme.colorScheme.primary,
                                                           )),
                                                       child: Column(
                                                         crossAxisAlignment: CrossAxisAlignment.start,
                                                         children: [
                                                           Container(
                                                             child: Text("Sink :",
                                                                 style: theme.textTheme.bodyMedium!.copyWith(
                                                                     fontWeight: FontWeight.bold,
                                                                     fontSize: 14)),
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Container(
                                                             padding: EdgeInsets.symmetric(
                                                                 horizontal: Screens.width(context) * 0.02),
                                                             child: Column(
                                                               crossAxisAlignment: CrossAxisAlignment.start,
                                                               children: [
                                                                 IntrinsicHeight(
                                                                   child: Row(
                                                                     mainAxisAlignment:
                                                                         MainAxisAlignment.spaceBetween,
                                                                     children: [
                                                                       Container(
                                                                         width: Screens.width(context) * 0.4,
                                                                         child: Column(
                                                                           crossAxisAlignment:
                                                                               CrossAxisAlignment.start,
                                                                           children: [
                                                                             Container(
                                                                               child: Text("No of bowls :",
                                                                                   style: theme
                                                                                       .textTheme.bodyMedium!
                                                                                       .copyWith(
                                                                                           fontWeight:
                                                                                               FontWeight
                                                                                                   .w600,
                                                                                           fontSize: 14)),
                                                                             ),
                                                                             SizedBox(
                                                                               height: Screens.padingHeight(
                                                                                       context) *
                                                                                   0.002,
                                                                             ),
                                                                             Container(
                                                                               child: FadeInRight(
                                                                                 duration: Duration(
                                                                                     milliseconds: 900),
                                                                                 delay: Duration(
                                                                                     milliseconds: 700),
                                                                                 // curve :Curves.bounceOut,
                                                                                 from: 200,
                                                                                 child: TextFormField(
                                                                                   controller: context
                                                                                       .read<
                                                                                           DesignChecklistcontrol>()
                                                                                       .mycontroller[19],
                                                                                   keyboardType:
                                                                                       TextInputType.number,
                                                                                   decoration:
                                                                                       InputDecoration(
                                                                                     isDense: true,
                                                                                     filled: true,
                                                                                     labelText: "",
                                                                                     contentPadding:
                                                                                         EdgeInsets
                                                                                             .symmetric(
                                                                                                 horizontal:
                                                                                                     10,
                                                                                                 vertical:
                                                                                                     10),
                                                                                     fillColor: theme
                                                                                         .colorScheme
                                                                                         .secondary
                                                                                         .withOpacity(0.15),
                                                                                     border: OutlineInputBorder(
                                                                                         borderRadius:
                                                                                             BorderRadius
                                                                                                 .circular(
                                                                                                     5),
                                                                                         borderSide: BorderSide(
                                                                                             color: theme
                                                                                                 .colorScheme
                                                                                                 .primary)),
                                                                                     enabledBorder: OutlineInputBorder(
                                                                                         borderRadius:
                                                                                             BorderRadius
                                                                                                 .circular(
                                                                                                     5),
                                                                                         borderSide: BorderSide(
                                                                                             color: theme
                                                                                                 .colorScheme
                                                                                                 .primary)),
                                                                                     focusedBorder: OutlineInputBorder(
                                                                                         borderRadius:
                                                                                             BorderRadius
                                                                                                 .circular(
                                                                                                     5),
                                                                                         borderSide: BorderSide(
                                                                                             color: theme
                                                                                                 .colorScheme
                                                                                                 .primary)),
                                                                                     errorBorder: OutlineInputBorder(
                                                                                         borderRadius:
                                                                                             BorderRadius
                                                                                                 .circular(
                                                                                                     5),
                                                                                         borderSide: BorderSide(
                                                                                             color: theme
                                                                                                 .colorScheme
                                                                                                 .primary)),
                                                                                     focusedErrorBorder:
                                                                                         OutlineInputBorder(
                                                                                             borderRadius:
                                                                                                 BorderRadius
                                                                                                     .circular(
                                                                                                         5),
                                                                                             borderSide: BorderSide(
                                                                                                 color: theme
                                                                                                     .colorScheme
                                                                                                     .primary)),
                                                                                   ),
                                                                                 ),
                                                                               ),
                                                                             ),
                                                                           ],
                                                                         ),
                                                                       ),
                                                                       Container(
                                                                         width: Screens.width(context) * 0.4,
                                                                         child: Column(
                                                                           crossAxisAlignment:
                                                                               CrossAxisAlignment.start,
                                                                           children: [
                                                                             Container(
                                                                               child: Text("Drain Board :",
                                                                                   style: theme
                                                                                       .textTheme.bodyMedium!
                                                                                       .copyWith(
                                                                                           fontWeight:
                                                                                               FontWeight
                                                                                                   .w600,
                                                                                           fontSize: 14)),
                                                                             ),
                                                                             SizedBox(
                                                                               height: Screens.padingHeight(
                                                                                       context) *
                                                                                   0.002,
                                                                             ),
                                                                             Wrap(
                                                                                 spacing: 1.0,
                                                                                 runSpacing: 0.0,
                                                                                 children:
                                                                                     listContainerdrainboard(
                                                                                         theme)),
                                                                           ],
                                                                         ),
                                                                       )
                                                                     ],
                                                                   ),
                                                                 ),
                                                                 Container(
                                                                   child: Text("Cruser :",
                                                                       style: theme.textTheme.bodyMedium!
                                                                           .copyWith(
                                                                               fontWeight: FontWeight.w600,
                                                                               fontSize: 14)),
                                                                 ),
                                                                 Wrap(
                                                                     spacing: 1.0,
                                                                     runSpacing: 0.0,
                                                                     children: listContainercrusher(theme)),
                                                                 Container(
                                                                   child: Text("Under counter RO :",
                                                                       style: theme.textTheme.bodyMedium!
                                                                           .copyWith(
                                                                               fontWeight: FontWeight.w600,
                                                                               fontSize: 14)),
                                                                 ),
                                                                 Wrap(
                                                                     spacing: 1.0,
                                                                     runSpacing: 0.0,
                                                                     children: listContainerunderRo(theme)),
                                                                 Container(
                                                                   child: Text("Vent in shutters :",
                                                                       style: theme.textTheme.bodyMedium!
                                                                           .copyWith(
                                                                               fontWeight: FontWeight.w600,
                                                                               fontSize: 14)),
                                                                 ),
                                                                 Wrap(
                                                                     spacing: 1.0,
                                                                     runSpacing: 0.0,
                                                                     children: listContainershutters(theme)),
                                                                 Container(
                                                                   child: Text("Detergent holder :",
                                                                       style: theme.textTheme.bodyMedium!
                                                                           .copyWith(
                                                                               fontWeight: FontWeight.w600,
                                                                               fontSize: 14)),
                                                                 ),
                                                                 Wrap(
                                                                     spacing: 5.0,
                                                                     // runSpacing: 10,
                                                                     children:
                                                                         listContainersdetergent(theme)),
                                                               ],
                                                             ),
                                                           ),
                                                         ],
                                                       ),
                                                     ),
                                           
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.005,
                                                     ),
                                                     Container(
                                                       child: Text("Trash can :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainerstrashcan(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Dishwasher :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainersdishwasher(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Corner units :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainerscornerunits(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Storage units :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainersstorageunits(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       width: Screens.width(context),
                                                       padding: EdgeInsets.symmetric(
                                                           horizontal: Screens.width(context) * 0.01,
                                                           vertical: Screens.padingHeight(context) * 0.01),
                                                       decoration: BoxDecoration(
                                                           borderRadius: BorderRadius.circular(5),
                                                           border: Border.all(
                                                             color: theme.colorScheme.primary,
                                                           )),
                                                       child: Column(
                                                         crossAxisAlignment: CrossAxisAlignment.start,
                                                         children: [
                                                           Container(
                                                             child: Text("Wall cabinets :",
                                                                 style: theme.textTheme.bodyMedium!.copyWith(
                                                                     fontWeight: FontWeight.bold,
                                                                     fontSize: 14)),
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Wrap(
                                                               spacing: 5.0,
                                                               // runSpacing: 10,
                                                               children: listContainerswallcabinet(theme)),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Container(
                                                             padding: EdgeInsets.symmetric(
                                                                 horizontal:
                                                                     Screens.padingHeight(context) * 0.02),
                                                             child: Column(
                                                               crossAxisAlignment: CrossAxisAlignment.start,
                                                               children: [
                                                                 Container(
                                                                   child: Text("Above sink :",
                                                                       style: theme.textTheme.bodyMedium!
                                                                           .copyWith(
                                                                               fontWeight: FontWeight.w600,
                                                                               fontSize: 14)),
                                                                 ),
                                                                 SizedBox(
                                                                   height:
                                                                       Screens.padingHeight(context) * 0.004,
                                                                 ),
                                                                 Wrap(
                                                                     spacing: 5.0,
                                                                     // runSpacing: 10,
                                                                     children:
                                                                         listContainersabovesink(theme)),
                                                               ],
                                                             ),
                                                           ),
                                                         ],
                                                       ),
                                                     ),
                                           
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       padding: EdgeInsets.symmetric(
                                                           horizontal: Screens.width(context) * 0.01,
                                                           vertical: Screens.padingHeight(context) * 0.01),
                                                       decoration: BoxDecoration(
                                                           borderRadius: BorderRadius.circular(5),
                                                           border: Border.all(
                                                             color: theme.colorScheme.primary,
                                                           )),
                                                       child: Column(
                                                         crossAxisAlignment: CrossAxisAlignment.start,
                                                         children: [
                                                           Container(
                                                             child: Text("Accessories units:",
                                                                 style: theme.textTheme.bodyMedium!.copyWith(
                                                                     fontWeight: FontWeight.bold,
                                                                     fontSize: 14)),
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Row(
                                                             mainAxisAlignment:
                                                                 MainAxisAlignment.spaceBetween,
                                                             children: [
                                                               Container(
                                                                 width: Screens.width(context) * 0.44,
                                                                 child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text("Wicket basket :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.w600,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.004,
                                                                     ),
                                                                     Container(
                                                                       child: FadeInRight(
                                                                         duration:
                                                                             Duration(milliseconds: 900),
                                                                         delay: Duration(milliseconds: 700),
                                                                         // curve :Curves.bounceOut,
                                                                         from: 200,
                                                                         child: TextFormField(
                                                                           controller: context
                                                                               .read<
                                                                                   DesignChecklistcontrol>()
                                                                               .mycontroller[20],
                                                                           decoration: InputDecoration(
                                                                             isDense: true,
                                                                             filled: true,
                                                                             contentPadding:
                                                                                 EdgeInsets.symmetric(
                                                                                     horizontal: 10,
                                                                                     vertical: 10),
                                                                             fillColor: theme
                                                                                 .colorScheme.secondary
                                                                                 .withOpacity(0.15),
                                                                             border: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             enabledBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             focusedBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             errorBorder: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             focusedErrorBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ),
                                                                   ],
                                                                 ),
                                                               ),
                                                               Container(
                                                                 width: Screens.width(context) * 0.44,
                                                                 child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text("Towel holder :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.w600,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.004,
                                                                     ),
                                                                     Container(
                                                                       child: FadeInRight(
                                                                         duration:
                                                                             Duration(milliseconds: 900),
                                                                         delay: Duration(milliseconds: 700),
                                                                         // curve :Curves.bounceOut,
                                                                         from: 200,
                                                                         child: TextFormField(
                                                                           controller: context
                                                                               .read<
                                                                                   DesignChecklistcontrol>()
                                                                               .mycontroller[21],
                                                                           decoration: InputDecoration(
                                                                             isDense: true,
                                                                             filled: true,
                                                                             contentPadding:
                                                                                 EdgeInsets.symmetric(
                                                                                     horizontal: 10,
                                                                                     vertical: 10),
                                                                             fillColor: theme
                                                                                 .colorScheme.secondary
                                                                                 .withOpacity(0.15),
                                                                             border: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             enabledBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             focusedBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             errorBorder: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             focusedErrorBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ),
                                                                   ],
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Row(
                                                             mainAxisAlignment:
                                                                 MainAxisAlignment.spaceBetween,
                                                             children: [
                                                               Container(
                                                                 width: Screens.width(context) * 0.44,
                                                                 child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text("Tissue holder :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.w600,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.004,
                                                                     ),
                                                                     Container(
                                                                       child: FadeInRight(
                                                                         duration:
                                                                             Duration(milliseconds: 900),
                                                                         delay: Duration(milliseconds: 700),
                                                                         // curve :Curves.bounceOut,
                                                                         from: 200,
                                                                         child: TextFormField(
                                                                           controller: context
                                                                               .read<
                                                                                   DesignChecklistcontrol>()
                                                                               .mycontroller[22],
                                                                           decoration: InputDecoration(
                                                                             isDense: true,
                                                                             filled: true,
                                                                             contentPadding:
                                                                                 EdgeInsets.symmetric(
                                                                                     horizontal: 10,
                                                                                     vertical: 10),
                                                                             fillColor: theme
                                                                                 .colorScheme.secondary
                                                                                 .withOpacity(0.15),
                                                                             border: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             enabledBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             focusedBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             errorBorder: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             focusedErrorBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ),
                                                                   ],
                                                                 ),
                                                               ),
                                                               Container(
                                                                 width: Screens.width(context) * 0.44,
                                                                 child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text("Knife holder :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.w600,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.004,
                                                                     ),
                                                                     Container(
                                                                       child: FadeInRight(
                                                                         duration:
                                                                             Duration(milliseconds: 900),
                                                                         delay: Duration(milliseconds: 700),
                                                                         // curve :Curves.bounceOut,
                                                                         from: 200,
                                                                         child: TextFormField(
                                                                           controller: context
                                                                               .read<
                                                                                   DesignChecklistcontrol>()
                                                                               .mycontroller[23],
                                                                           decoration: InputDecoration(
                                                                             isDense: true,
                                                                             filled: true,
                                                                             contentPadding:
                                                                                 EdgeInsets.symmetric(
                                                                                     horizontal: 10,
                                                                                     vertical: 10),
                                                                             fillColor: theme
                                                                                 .colorScheme.secondary
                                                                                 .withOpacity(0.15),
                                                                             border: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             enabledBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             focusedBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             errorBorder: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             focusedErrorBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ),
                                                                   ],
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Row(
                                                             mainAxisAlignment:
                                                                 MainAxisAlignment.spaceBetween,
                                                             children: [
                                                               Container(
                                                                 width: Screens.width(context) * 0.44,
                                                                 child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text("Cutting tray :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.w600,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.004,
                                                                     ),
                                                                     Container(
                                                                       child: FadeInRight(
                                                                         duration:
                                                                             Duration(milliseconds: 900),
                                                                         delay: Duration(milliseconds: 700),
                                                                         // curve :Curves.bounceOut,
                                                                         from: 200,
                                                                         child: TextFormField(
                                                                           controller: context
                                                                               .read<
                                                                                   DesignChecklistcontrol>()
                                                                               .mycontroller[24],
                                                                           decoration: InputDecoration(
                                                                             isDense: true,
                                                                             filled: true,
                                                                             contentPadding:
                                                                                 EdgeInsets.symmetric(
                                                                                     horizontal: 10,
                                                                                     vertical: 10),
                                                                             fillColor: theme
                                                                                 .colorScheme.secondary
                                                                                 .withOpacity(0.15),
                                                                             border: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             enabledBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             focusedBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             errorBorder: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             focusedErrorBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ),
                                                                   ],
                                                                 ),
                                                               ),
                                                               Container(
                                                                 width: Screens.width(context) * 0.44,
                                                                 child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text("Thali tray :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.w600,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.004,
                                                                     ),
                                                                     Container(
                                                                       child: FadeInRight(
                                                                         duration:
                                                                             Duration(milliseconds: 900),
                                                                         delay: Duration(milliseconds: 700),
                                                                         // curve :Curves.bounceOut,
                                                                         from: 200,
                                           
                                                                         child: TextFormField(
                                                                           controller: context
                                                                               .read<
                                                                                   DesignChecklistcontrol>()
                                                                               .mycontroller[25],
                                                                           decoration: InputDecoration(
                                                                             isDense: true,
                                                                             filled: true,
                                                                             contentPadding:
                                                                                 EdgeInsets.symmetric(
                                                                                     horizontal: 10,
                                                                                     vertical: 10),
                                                                             fillColor: theme
                                                                                 .colorScheme.secondary
                                                                                 .withOpacity(0.15),
                                                                             border: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             enabledBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             focusedBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             errorBorder: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             focusedErrorBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ),
                                                                   ],
                                                                 ),
                                                               ),
                                                             ],
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Container(
                                                             child: Text("Others :",
                                                                 style: theme.textTheme.bodyMedium!.copyWith(
                                                                     fontWeight: FontWeight.w600,
                                                                     fontSize: 14)),
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Container(
                                                             child: FadeInRight(
                                                               duration: Duration(milliseconds: 900),
                                                               delay: Duration(milliseconds: 700),
                                                               // curve :Curves.bounceOut,
                                                               from: 200,
                                                               child: TextFormField(
                                                                 controller: context
                                                                     .read<DesignChecklistcontrol>()
                                                                     .mycontroller[26],
                                                                 minLines: 2,
                                                                 maxLines: 5,
                                                                 decoration: InputDecoration(
                                                                   isDense: true,
                                                                   filled: true,
                                                                   contentPadding: EdgeInsets.symmetric(
                                                                       horizontal: 10, vertical: 10),
                                                                   fillColor: theme.colorScheme.secondary
                                                                       .withOpacity(0.15),
                                                                   border: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                   enabledBorder: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                   focusedBorder: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                   errorBorder: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                   focusedErrorBorder: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                 ),
                                                               ),
                                                             ),
                                                           ),
                                                         ],
                                                       ),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       padding: EdgeInsets.symmetric(
                                                           horizontal: Screens.width(context) * 0.01,
                                                           vertical: Screens.padingHeight(context) * 0.01),
                                                       decoration: BoxDecoration(
                                                           borderRadius: BorderRadius.circular(5),
                                                           border: Border.all(
                                                             color: theme.colorScheme.primary,
                                                           )),
                                                       child: Column(
                                                         crossAxisAlignment: CrossAxisAlignment.start,
                                                         children: [
                                                           Container(
                                                             child: Text("Finishes :",
                                                                 style: theme.textTheme.bodyMedium!.copyWith(
                                                                     fontWeight: FontWeight.bold,
                                                                     fontSize: 14)),
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Container(
                                                             padding: EdgeInsets.symmetric(
                                                                 horizontal: Screens.width(context) * 0.02),
                                                             child: Column(
                                                               crossAxisAlignment: CrossAxisAlignment.start,
                                                               children: [
                                                                 Container(
                                                                   child: Text("Material :",
                                                                       style: theme.textTheme.bodyMedium!
                                                                           .copyWith(
                                                                               fontWeight: FontWeight.w600,
                                                                               fontSize: 14)),
                                                                 ),
                                                                 SizedBox(
                                                                   height:
                                                                       Screens.padingHeight(context) * 0.004,
                                                                 ),
                                                                 Wrap(
                                                                     spacing: 5.0,
                                                                     // runSpacing: 10,
                                                                     children:
                                                                         listContainersMaterial(theme)),
                                                                 SizedBox(
                                                                   height:
                                                                       Screens.padingHeight(context) * 0.004,
                                                                 ),
                                                                 Container(
                                                                   child: Text("Colour :",
                                                                       style: theme.textTheme.bodyMedium!
                                                                           .copyWith(
                                                                               fontWeight: FontWeight.w600,
                                                                               fontSize: 14)),
                                                                 ),
                                                                 SizedBox(
                                                                   height:
                                                                       Screens.padingHeight(context) * 0.004,
                                                                 ),
                                                                 Container(
                                                                   child: FadeInRight(
                                                                     duration: Duration(milliseconds: 900),
                                                                     delay: Duration(milliseconds: 700),
                                                                     // curve :Curves.bounceOut,
                                                                     from: 200,
                                                                     child: TextFormField(
                                                                       controller: context
                                                                           .read<DesignChecklistcontrol>()
                                                                           .mycontroller[27],
                                                                       decoration: InputDecoration(
                                                                         isDense: true,
                                                                         filled: true,
                                                                         labelText: "",
                                                                         contentPadding:
                                                                             EdgeInsets.symmetric(
                                                                                 horizontal: 10,
                                                                                 vertical: 10),
                                                                         fillColor: theme
                                                                             .colorScheme.secondary
                                                                             .withOpacity(0.15),
                                                                         border: OutlineInputBorder(
                                                                             borderRadius:
                                                                                 BorderRadius.circular(5),
                                                                             borderSide: BorderSide(
                                                                                 color: theme
                                                                                     .colorScheme.primary)),
                                                                         enabledBorder: OutlineInputBorder(
                                                                             borderRadius:
                                                                                 BorderRadius.circular(5),
                                                                             borderSide: BorderSide(
                                                                                 color: theme
                                                                                     .colorScheme.primary)),
                                                                         focusedBorder: OutlineInputBorder(
                                                                             borderRadius:
                                                                                 BorderRadius.circular(5),
                                                                             borderSide: BorderSide(
                                                                                 color: theme
                                                                                     .colorScheme.primary)),
                                                                         errorBorder: OutlineInputBorder(
                                                                             borderRadius:
                                                                                 BorderRadius.circular(5),
                                                                             borderSide: BorderSide(
                                                                                 color: theme
                                                                                     .colorScheme.primary)),
                                                                         focusedErrorBorder:
                                                                             OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                       ),
                                                                     ),
                                                                   ),
                                                                 ),
                                                                 SizedBox(
                                                                   height:
                                                                       Screens.padingHeight(context) * 0.004,
                                                                 ),
                                                                 Container(
                                                                   child: Text("Handle type :",
                                                                       style: theme.textTheme.bodyMedium!
                                                                           .copyWith(
                                                                               fontWeight: FontWeight.w600,
                                                                               fontSize: 14)),
                                                                 ),
                                                                 SizedBox(
                                                                   height:
                                                                       Screens.padingHeight(context) * 0.004,
                                                                 ),
                                                                 Wrap(
                                                                     spacing: 5.0,
                                                                     // runSpacing: 10,
                                                                     children:
                                                                         listContainershandletype(theme)),
                                                               ],
                                                             ),
                                                           ),
                                                         ],
                                                       ),
                                                     ),
                                           
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Lighting :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainerslightings(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Skirting :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Container(
                                                       padding: EdgeInsets.symmetric(
                                                           horizontal: Screens.width(context) * 0.02),
                                                       child: Column(
                                                         crossAxisAlignment: CrossAxisAlignment.start,
                                                         children: [
                                                           Row(
                                                             mainAxisAlignment:
                                                                 MainAxisAlignment.spaceBetween,
                                                             children: [
                                                               Container(
                                                                 width: Screens.width(context) * 0.4,
                                                                 child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text("height :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.w600,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.004,
                                                                     ),
                                                                     Container(
                                                                       child: FadeInRight(
                                                                         duration:
                                                                             Duration(milliseconds: 900),
                                                                         delay: Duration(milliseconds: 700),
                                                                         // curve :Curves.bounceOut,
                                                                         from: 200,
                                                                         child: TextFormField(
                                                                           controller: context
                                                                               .read<
                                                                                   DesignChecklistcontrol>()
                                                                               .mycontroller[28],
                                                                           keyboardType:
                                                                               TextInputType.number,
                                                                           decoration: InputDecoration(
                                                                             isDense: true,
                                                                             filled: true,
                                                                             labelText: "",
                                                                             contentPadding:
                                                                                 EdgeInsets.symmetric(
                                                                                     horizontal: 10,
                                                                                     vertical: 10),
                                                                             fillColor: theme
                                                                                 .colorScheme.secondary
                                                                                 .withOpacity(0.15),
                                                                             border: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             enabledBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             focusedBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             errorBorder: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             focusedErrorBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ),
                                                                   ],
                                                                 ),
                                                               ),
                                                               Container(
                                                                 width: Screens.width(context) * 0.4,
                                                                 child: Column(
                                                                   crossAxisAlignment:
                                                                       CrossAxisAlignment.start,
                                                                   children: [
                                                                     Container(
                                                                       child: Text("Colour and Material :",
                                                                           style: theme.textTheme.bodyMedium!
                                                                               .copyWith(
                                                                                   fontWeight:
                                                                                       FontWeight.w600,
                                                                                   fontSize: 14)),
                                                                     ),
                                                                     SizedBox(
                                                                       height:
                                                                           Screens.padingHeight(context) *
                                                                               0.004,
                                                                     ),
                                                                     Container(
                                                                       child: FadeInRight(
                                                                         duration:
                                                                             Duration(milliseconds: 900),
                                                                         delay: Duration(milliseconds: 700),
                                                                         // curve :Curves.bounceOut,
                                                                         from: 200,
                                                                         child: TextFormField(
                                                                           controller: context
                                                                               .read<
                                                                                   DesignChecklistcontrol>()
                                                                               .mycontroller[29],
                                                                           keyboardType:
                                                                               TextInputType.number,
                                                                           decoration: InputDecoration(
                                                                             isDense: true,
                                                                             filled: true,
                                                                             labelText: "",
                                                                             contentPadding:
                                                                                 EdgeInsets.symmetric(
                                                                                     horizontal: 10,
                                                                                     vertical: 10),
                                                                             fillColor: theme
                                                                                 .colorScheme.secondary
                                                                                 .withOpacity(0.15),
                                                                             border: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             enabledBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             focusedBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                             errorBorder: OutlineInputBorder(
                                                                                 borderRadius:
                                                                                     BorderRadius.circular(
                                                                                         5),
                                                                                 borderSide: BorderSide(
                                                                                     color: theme.colorScheme
                                                                                         .primary)),
                                                                             focusedErrorBorder:
                                                                                 OutlineInputBorder(
                                                                                     borderRadius:
                                                                                         BorderRadius
                                                                                             .circular(5),
                                                                                     borderSide: BorderSide(
                                                                                         color: theme
                                                                                             .colorScheme
                                                                                             .primary)),
                                                                           ),
                                                                         ),
                                                                       ),
                                                                     ),
                                                                   ],
                                                                 ),
                                                               ),
                                                             ],
                                                           )
                                                         ],
                                                       ),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Hardwares :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Container(
                                                       padding: EdgeInsets.symmetric(
                                                           horizontal: Screens.width(context) * 0.02),
                                                       child: Column(
                                                         crossAxisAlignment: CrossAxisAlignment.start,
                                                         children: [
                                                           Container(
                                                             child: Text("Brand :",
                                                                 style: theme.textTheme.bodyMedium!.copyWith(
                                                                     fontWeight: FontWeight.w600,
                                                                     fontSize: 14)),
                                                           ),
                                                           SizedBox(
                                                             height: Screens.padingHeight(context) * 0.004,
                                                           ),
                                                           Container(
                                                             child: FadeInRight(
                                                               duration: Duration(milliseconds: 900),
                                                               delay: Duration(milliseconds: 700),
                                                               // curve :Curves.bounceOut,
                                                               from: 200,
                                                               child: TextFormField(
                                                                 controller: context
                                                                     .read<DesignChecklistcontrol>()
                                                                     .mycontroller[30],
                                           
                                                                 //  keyboardType: TextInputType.number,
                                                                 decoration: InputDecoration(
                                                                   isDense: true,
                                                                   filled: true,
                                                                   labelText: "",
                                                                   contentPadding: EdgeInsets.symmetric(
                                                                       horizontal: 10, vertical: 10),
                                                                   fillColor: theme.colorScheme.secondary
                                                                       .withOpacity(0.15),
                                                                   border: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                   enabledBorder: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                   focusedBorder: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                   errorBorder: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                   focusedErrorBorder: OutlineInputBorder(
                                                                       borderRadius:
                                                                           BorderRadius.circular(5),
                                                                       borderSide: BorderSide(
                                                                           color:
                                                                               theme.colorScheme.primary)),
                                                                 ),
                                                               ),
                                                             ),
                                                           ),
                                                         ],
                                                       ),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Countertop Material :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Container(
                                                       child: FadeInRight(
                                                         duration: Duration(milliseconds: 900),
                                                         delay: Duration(milliseconds: 700),
                                                         // curve :Curves.bounceOut,
                                                         from: 200,
                                                         child: TextFormField(
                                                           controller: context
                                                               .read<DesignChecklistcontrol>()
                                                               .mycontroller[31],
                                           
                                                           minLines: 2,
                                                           maxLines: 5,
                                                           //  keyboardType: TextInputType.number,
                                                           decoration: InputDecoration(
                                                             isDense: true,
                                                             filled: true,
                                                             labelText: "",
                                                             contentPadding: EdgeInsets.symmetric(
                                                                 horizontal: 10, vertical: 10),
                                                             fillColor: theme.colorScheme.secondary
                                                                 .withOpacity(0.15),
                                                             border: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             enabledBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             focusedBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             errorBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                             focusedErrorBorder: OutlineInputBorder(
                                                                 borderRadius: BorderRadius.circular(5),
                                                                 borderSide: BorderSide(
                                                                     color: theme.colorScheme.primary)),
                                                           ),
                                                         ),
                                                       ),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Countertop :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainerscountertop(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Appliances :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainersAppliance(theme)),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                                     Container(
                                                       child: Text("Sink and faucet :",
                                                           style: theme.textTheme.bodyMedium!.copyWith(
                                                               fontWeight: FontWeight.bold, fontSize: 14)),
                                                     ),
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.004,
                                                     ),
                                                     Wrap(
                                                         spacing: 5.0,
                                                         // runSpacing: 10,
                                                         children: listContainerssinkandfaucet(theme)),
                                           
                                                     SizedBox(
                                                       height: Screens.padingHeight(context) * 0.01,
                                                     ),
                                    
                                    
                                                      ],),
                                                   ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                                       
                          ]),
                      ),
                       SizedBox(
                        height: Screens.padingHeight(context) * 0.005,
                      ),
                     
                      Container(
                        height: Screens.padingHeight(context) * 0.05,
                        width: Screens.width(context),
                        child: ElevatedButton(
                          onPressed: () {},
                          child: Text("Submit"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            
            
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> listContainerhobleft(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().hobleft.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedhobleft(context
                  .read<DesignChecklistcontrol>()
                  .hobleft[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value: context.read<DesignChecklistcontrol>().hobleft[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currenthobleft,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedhobleft(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().hobleft[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainershutters(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().shuttersdata.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedshutters(context
                  .read<DesignChecklistcontrol>()
                  .shuttersdata[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value: context
                      .read<DesignChecklistcontrol>()
                      .shuttersdata[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currentshutters,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedshutters(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().shuttersdata[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainerunderRo(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().underrodata.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedunderRo(context
                  .read<DesignChecklistcontrol>()
                  .underrodata[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value:
                      context.read<DesignChecklistcontrol>().underrodata[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currentunderRo,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedunderRo(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().underrodata[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainercrusher(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().crusherdata.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedcrusher(context
                  .read<DesignChecklistcontrol>()
                  .crusherdata[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value:
                      context.read<DesignChecklistcontrol>().crusherdata[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currentcrusher,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedcrusher(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().crusherdata[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainerdrainboard(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().drainboard.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selecteddrainboard(context
                  .read<DesignChecklistcontrol>()
                  .drainboard[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value:
                      context.read<DesignChecklistcontrol>().drainboard[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currentdrainboard,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selecteddrainboard(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().drainboard[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainerhobright(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().hobright.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedhobright(context
                  .read<DesignChecklistcontrol>()
                  .hobright[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value: context.read<DesignChecklistcontrol>().hobright[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currenthobright,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedhobright(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().hobright[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainercabinet2(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().hobcabinet2.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedcabinet2(context
                  .read<DesignChecklistcontrol>()
                  .hobcabinet2[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value:
                      context.read<DesignChecklistcontrol>().hobcabinet2[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currenthobcabinet2,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedcabinet2(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().hobcabinet2[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainercabinet1(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().hobcabinet1.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedcabinet1(context
                  .read<DesignChecklistcontrol>()
                  .hobcabinet1[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value:
                      context.read<DesignChecklistcontrol>().hobcabinet1[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currenthobcabinet1,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedcabinet1(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().hobcabinet1[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainerburner(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().hobburner.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedburner(context
                  .read<DesignChecklistcontrol>()
                  .hobburner[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value:
                      context.read<DesignChecklistcontrol>().hobburner[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currenthobburnur,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedburner(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().hobburner[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainerhobmain(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().hobmain.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label:
              Text('${context.read<DesignChecklistcontrol>().hobmain[index]}'),
          labelStyle: TextStyle(
            color: context.read<DesignChecklistcontrol>().valuehob == index
                ? Colors.white
                : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected: context.read<DesignChecklistcontrol>().valuehob == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedmainhob(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainercivilloft(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().civilloftmenu.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedcivilloft(context
                  .read<DesignChecklistcontrol>()
                  .civilloftmenu[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value: context
                      .read<DesignChecklistcontrol>()
                      .civilloftmenu[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currentcivilloft,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedcivilloft(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().civilloftmenu[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainerloft(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().loftmenu.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedloft(context
                  .read<DesignChecklistcontrol>()
                  .loftmenu[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value: context.read<DesignChecklistcontrol>().loftmenu[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currentloft,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedloft(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().loftmenu[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainermicro(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().microwave.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedmicro(context
                  .read<DesignChecklistcontrol>()
                  .microwave[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value:
                      context.read<DesignChecklistcontrol>().microwave[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currentmirco,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedheight(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().microwave[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainerheight(ThemeData theme) {
    return List.generate(
      context.read<DesignChecklistcontrol>().heighttable.length,
      (int index) {
        return GestureDetector(
          onTap: () {
            setState(() {
              context.read<DesignChecklistcontrol>().selectedheight(context
                  .read<DesignChecklistcontrol>()
                  .heighttable[index]
                  .toString());
            });
          },
          child: Container(
            decoration: BoxDecoration(),
            child: Row(
              mainAxisSize: MainAxisSize.min, // Prevents full width expansion
              children: [
                Radio(
                  value:
                      context.read<DesignChecklistcontrol>().heighttable[index],
                  groupValue:
                      context.read<DesignChecklistcontrol>().currentoption,
                  activeColor: theme.colorScheme.primary,
                  onChanged: (value) {
                    setState(() {
                      context
                          .read<DesignChecklistcontrol>()
                          .selectedheight(value.toString());
                    });
                  },
                ),
                Text(
                  "${context.read<DesignChecklistcontrol>().heighttable[index]}",
                  style: theme.textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainerkitchentype(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().kitchentype.length,
      (int index) {
        return Container(
          // constraints: BoxConstraints(minWidth: Screens.width(context)*0.3),
          // color: Colors.amber,
          child: ChoiceChip(
            padding: EdgeInsets.all(5),
            side: BorderSide(color: theme.colorScheme.primary),
            label: Container(
                constraints:
                    BoxConstraints(minWidth: Screens.width(context) * 0.2),
                child: Text(
                  '${context.read<DesignChecklistcontrol>().kitchentype[index]}',
                  textAlign: TextAlign.center,
                )),
            labelStyle: TextStyle(
              color: context.read<DesignChecklistcontrol>().valuekitchentype ==
                      index
                  ? Colors.white
                  : Colors.black,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            //  backgroundColor:Colors.amber,

            selectedColor: theme.colorScheme.primary.withOpacity(0.9),
            showCheckmark: true,
            checkmarkColor: Colors.white,
            selected: context.read<DesignChecklistcontrol>().valuekitchentype ==
                index,

            onSelected: (bool selected) {
              setState(() {
                context
                    .read<DesignChecklistcontrol>()
                    .selectedkitchentype(selected, index);
              });
            },
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainerskitchen(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().kitchensetup.length,
      (int index) {
        return Container(
          // constraints: BoxConstraints(minWidth: Screens.width(context)*0.3),
          // color: Colors.amber,
          child: ChoiceChip(
            padding: EdgeInsets.all(5),
            side: BorderSide(color: theme.colorScheme.primary),
            label: Container(
                constraints:
                    BoxConstraints(minWidth: Screens.width(context) * 0.2),
                child: Text(
                  '${context.read<DesignChecklistcontrol>().kitchensetup[index]}',
                  textAlign: TextAlign.center,
                )),
            labelStyle: TextStyle(
              color:
                  context.read<DesignChecklistcontrol>().valuekitchen == index
                      ? Colors.white
                      : Colors.black,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            //  backgroundColor:Colors.amber,

            selectedColor: theme.colorScheme.primary.withOpacity(0.9),
            showCheckmark: true,
            checkmarkColor: Colors.white,
            selected:
                context.read<DesignChecklistcontrol>().valuekitchen == index,

            onSelected: (bool selected) {
              setState(() {
                context
                    .read<DesignChecklistcontrol>()
                    .selectedkitchensetup(selected, index);
              });
            },
          ),
        );
      },
    ).toList();
  }

  List<Widget> listContainershoods(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().hooddlisst.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().hooddlisst[index]}'),
          labelStyle: TextStyle(
            color: context.read<DesignChecklistcontrol>().valuehood == index
                ? Colors.white
                : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected: context.read<DesignChecklistcontrol>().valuehood == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedhood(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainersrefrigerator(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().refrigerator.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().refrigerator[index]}'),
          labelStyle: TextStyle(
            color: context.read<DesignChecklistcontrol>().valuerefrigerator ==
                    index
                ? Colors.white
                : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuerefrigerator == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedrefrigerator(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainersmicrochild(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().microwavechild.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().microwavechild[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valuemicrochild == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuemicrochild == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedmicrochild(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainerssinkandfaucet(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().sinkandfaucet.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().sinkandfaucet[index]}'),
          labelStyle: TextStyle(
            color: context.read<DesignChecklistcontrol>().valuesinkandfaucet ==
                    index
                ? Colors.white
                : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected: context.read<DesignChecklistcontrol>().valuesinkandfaucet ==
              index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedsinkandfaucet(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainersAppliance(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().Appliance.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().Appliance[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valueAppliance == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valueAppliance == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedAppliance(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainerscountertop(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().countertop.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().countertop[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valuecountertop == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuecountertop == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedcounterto(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainerslightings(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().lightings.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().lightings[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valuelightings == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuelightings == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedlightings(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainershandletype(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().handletype.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().handletype[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valuehandletype == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuehandletype == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedhandletype(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainersMaterial(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().Material.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label:
              Text('${context.read<DesignChecklistcontrol>().Material[index]}'),
          labelStyle: TextStyle(
            color: context.read<DesignChecklistcontrol>().valueMaterial == index
                ? Colors.white
                : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valueMaterial == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedMaterial(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainersabovesink(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().abovesink.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().abovesink[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valueabovesink == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valueabovesink == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedabovesink(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainerswallcabinet(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().wallcabinet.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().wallcabinet[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valuewallcabinet == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuewallcabinet == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedwallcabinet(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainersstorageunits(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().storageunit.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().storageunit[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valuestorageunit == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuestorageunit == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedstorageunit(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainerscornerunits(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().cornerunits.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().cornerunits[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valuecornerunits == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuecornerunits == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedcornerunits(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainersdishwasher(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().dishwasher.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().dishwasher[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valuedishwasher == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuedishwasher == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selecteddishwasher(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainerstrashcan(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().trashcan.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label:
              Text('${context.read<DesignChecklistcontrol>().trashcan[index]}'),
          labelStyle: TextStyle(
            color: context.read<DesignChecklistcontrol>().valuetrashcan == index
                ? Colors.white
                : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuetrashcan == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedtrashcan(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainersdetergent(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().detergent.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label: Text(
              '${context.read<DesignChecklistcontrol>().detergent[index]}'),
          labelStyle: TextStyle(
            color:
                context.read<DesignChecklistcontrol>().valuedetergent == index
                    ? Colors.white
                    : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected:
              context.read<DesignChecklistcontrol>().valuedetergent == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selecteddetergent(selected, index);
            });
          },
        );
      },
    ).toList();
  }

  List<Widget> listContainerssitearea(
    ThemeData theme,
  ) {
    return List.generate(
      context.read<DesignChecklistcontrol>().areasite.length,
      (int index) {
        return ChoiceChip(
          padding: EdgeInsets.all(5),
          side: BorderSide(color: theme.colorScheme.primary),
          label:
              Text('${context.read<DesignChecklistcontrol>().areasite[index]}'),
          labelStyle: TextStyle(
            color: context.read<DesignChecklistcontrol>().valuechoose == index
                ? Colors.white
                : Colors.black,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
          //  backgroundColor:Colors.amber,

          selectedColor: theme.colorScheme.primary.withOpacity(0.9),
          showCheckmark: true,
          checkmarkColor: Colors.white,
          selected: context.read<DesignChecklistcontrol>().valuechoose == index,

          onSelected: (bool selected) {
            setState(() {
              context
                  .read<DesignChecklistcontrol>()
                  .selectedarea(selected, index);
            });
          },
        );
      },
    ).toList();
  }
}
