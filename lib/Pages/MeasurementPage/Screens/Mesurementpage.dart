

import 'package:flutter/material.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/controller/measureController/MeasureController.dart';
import 'package:provider/provider.dart';

class measurementpage extends StatefulWidget {
  const measurementpage({super.key});

  @override
  State<measurementpage> createState() => _measurementpageState();
}

class _measurementpageState extends State<measurementpage> {
   @override
  void initState(){
    super.initState();
     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<Measurecontroller>().init();
    });
  }
  @override
  Widget build(BuildContext context) {
    final theme =Theme.of(context);
    return Scaffold(
       resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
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
                          
                    child:Text("MEASUREMENTS",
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
                    context.watch<Measurecontroller>().isloading ==false 
                   && context.watch<Measurecontroller>().dummylist.isNotEmpty
                   ?Expanded(
                    child: ListView.builder(
                       itemCount: context.watch<Measurecontroller>().dummylist.length,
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
                                          "${context.watch<Measurecontroller>().dummylist[ind].name}"
                                          ,style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14)
                                          ),
                                      ),
                                      Container(
                                       
                                        child: Text(
                                          "Updated On : ${context.watch<Measurecontroller>().dummylist[ind].date}"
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
                                          "${context.watch<Measurecontroller>().dummylist[ind].address}"
                                          ,style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14)
                                          ),
                                      ),
                                      Container(
                                       
                                        child: Text(
                                          "Updated By : ${context.watch<Measurecontroller>().dummylist[ind].updatedby}"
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
                                          "View Measurement File"
                                          ,style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                          color: theme.colorScheme.primary,
                                          fontSize: 14)
                                          ),
                                      ),
                                      Container(
                                       
                                        child: Image.asset(
                                          "Asset/pdf.png",
                                          width: Screens.width(context)*0.1,
                                        )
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
                    )
                   :Center(
                      child: CircularProgressIndicator(),
                    ),
                   
 Padding(
   padding:  EdgeInsets.only(bottom: Screens.padingHeight(context)*0.01),
   child: InkWell(
    onTap: (){
      setState(() {
        context.read<Measurecontroller>().showpopup(context);
      });
    },
     child: Container(
                          // color: Colors.amber,
                          child: Text("SCHEDULE VISIT FOR SITE MEASUREMENT",
                          style: theme.textTheme.bodyMedium!.copyWith(
                            color: theme.colorScheme.primary,
                            fontSize: 15,
                            fontWeight: FontWeight.bold
                          ),
                          )),
   ),
 )
                  ],
                ),
              )
              ),

              ],
            ),
        ),
      ),
    );
  }
}