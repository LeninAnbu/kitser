
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/constants/constantroutes.dart';
import 'package:kitser_app/controller/DashboardController/DashboardController.dart';
import 'package:kitser_app/controller/projectpagecontroller/projectpagecontroller.dart';
import 'package:provider/provider.dart';

class projectpage extends StatefulWidget {
  const projectpage({super.key});

  @override
  State<projectpage> createState() => _projectpageState();
}

class _projectpageState extends State<projectpage> {
  @override
  void initState(){
     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<projectpagecontroller>().init();
    });
  }
  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    return Scaffold(
       resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   title: Text("PROJECT ENQUIRIES"),
      //   centerTitle: true,
      //   automaticallyImplyLeading :false
      // ),
      body:SafeArea(
        child: Container(
            width: Screens.width(context),
            color: theme.colorScheme.primary,
          child: Column(
            children: [
                  SizedBox(
                    height: Screens.padingHeight(context)*0.03,
                  ),
                  Container(
                     padding: EdgeInsets.symmetric(
                      horizontal: Screens.width(context)*0.02,
                      vertical: Screens.padingHeight(context)*0.01
                    ),
                    child: Column(
                      children: [
                        Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                
                  Container(
                          
                    child:Text("PROJECT DETAILS",
                    style: theme.textTheme.bodyMedium!.copyWith(color: Colors.white,fontSize: 15,fontWeight: FontWeight.w500),
                    )
                        ),
                ],
              ),
                // SizedBox(
                //     height: Screens.padingHeight(context)*0.03,
                //   ),


                      ],
                    ),
                  ),
                 SizedBox(
              height: Screens.padingHeight(context)*0.015,
            ),
            Expanded(
              child: Container(
                width: Screens.width(context),
                padding: EdgeInsets.symmetric(
                  vertical: Screens.padingHeight(context)*0.01
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(30),
                  )
                ),
                child: Column(
                  children: [

                   context.watch<projectpagecontroller>().isloading ==false 
                   && context.watch<projectpagecontroller>().dummylist.isNotEmpty
                   ?
                   Expanded(
                    child: ListView.builder(
                      itemCount: context.watch<projectpagecontroller>().dummylist.length,
                      itemBuilder: (c,ind){
                        return Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: Screens.width(context)*0.02,
                              // vertical: Screens.padingHeight(context)*0.008
                            ),
                            decoration: BoxDecoration(
                              //  border: Border(
                              //   left: BorderSide(
                              //     color: theme.colorScheme.primary,
                              //     width: 5.0
                              //   )
                              // )
                            ),
                          child: Card(
                            elevation: 3,
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: Screens.width(context)*0.02,
                                vertical: Screens.padingHeight(context)*0.02
                              ),
                              decoration: BoxDecoration(
                                color:  theme.colorScheme.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(5),
                                border: Border(
                                  left: BorderSide(
                                    color: theme.colorScheme.primary,
                                    width: 7.0
                                  )
                                )
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        width: Screens.width(context)*0.5,
                                        child: Text(
                                          "${context.watch<projectpagecontroller>().dummylist[ind].name}"
                                          ,style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14)
                                          ),
                                      ),
                                      Container(
                                       
                                        child: Text(
                                          "ID : ${context.watch<projectpagecontroller>().dummylist[ind].id}"
                                          ,style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14)
                                          ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(
                                    height: Screens.padingHeight(context)*0.01,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                       
                                        child: Text(
                                          "${context.watch<projectpagecontroller>().dummylist[ind].address}"
                                          ,style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14)
                                          ),
                                      ),
                                      Container(
                                       
                                        child: Text(
                                          "Date : ${context.watch<projectpagecontroller>().dummylist[ind].date}"
                                          ,style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14)
                                          ),
                                      ),
                            
                            
                                    ],
                                  ),
                                   SizedBox(
                                    height: Screens.padingHeight(context)*0.01,
                                  ),
                                
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                       
                                        child: Text(
                                          "${context.watch<projectpagecontroller>().dummylist[ind].forwhat}"
                                          ,style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: theme.colorScheme.primary,
                                          fontSize: 14)
                                          ),
                                      ),
                                      Container(
                                       
                                        child: Text(
                                          "${context.watch<projectpagecontroller>().dummylist[ind].status}"
                                          ,style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green,
                                          fontSize: 14)
                                          ),
                                      ),
                            
                            
                                    ],
                                  ),
                            
                                ],
                              ),
                            
                            ),
                          ),

                        );
                      }
                      )
                    ):Center(
                      child: CircularProgressIndicator(),
                    )

                  ],
                ),
              ),
              )

            ],
          )
        ),
      ),
   
   
    );
  }
}