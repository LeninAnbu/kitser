

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/controller/cusinfoController/cusinfocontroller.dart';
import 'package:provider/provider.dart';

class cusinfopage extends StatefulWidget {
  const cusinfopage({super.key});

  @override
  State<cusinfopage> createState() => _cusinfopageState();
}

class _cusinfopageState extends State<cusinfopage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<cusinfocontroller>()
                                              .init();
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
            child: Column(children: [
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
                          
                    child:Text("CUSTOMER INFO",
                    style: theme.textTheme.bodyMedium!.copyWith(color: Colors.white,fontSize: 15,fontWeight: FontWeight.w500),
                    )
                        ),
                ],
              ),
                SizedBox(
                    height: Screens.padingHeight(context)*0.03,
                  ),


            Container(
              padding: EdgeInsets.symmetric(
                          horizontal: Screens.width(context)*0.02,
                          vertical: Screens.padingHeight(context)*0.02
                        ),
                        
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
        
                        ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        
                        child: Text("Mr.Sinivasan", style: theme.textTheme.bodyMedium!.copyWith(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14)),
                      ),
                      Container(
                        child: Text("ID : 1103", style: theme.textTheme.bodyMedium!.copyWith(
                                         fontWeight: FontWeight.w500,
                                        fontSize: 14)),
                      )
                    ],
                  ),
                  SizedBox(
                    height: Screens.padingHeight(context)*0.01,
                  ),
                  Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        child: Text("Parson Apartments", style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                        fontSize: 14)),
                      ),
                      Container(
                        child: Text("Dt : 28-Nov-2025", style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                        fontSize: 14)),
                      )
                    ],
                  )
                ],
              ),
            ),
           
            SizedBox(
              height: Screens.padingHeight(context)*0.015,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                          horizontal: Screens.width(context)*0.02,
                          vertical: Screens.padingHeight(context)*0.01
                        ),
                        
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
        
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              child: Text("For Kitchen Table Top & Modular Setup",style: theme.textTheme.bodyMedium!.copyWith(
                                          fontWeight: FontWeight.w500,
                                        fontSize: 14)),
                            )
                          ],
                        ),
        
            ),
        
            

                      ],
                    ),
                  ),
             SizedBox(
              height: Screens.padingHeight(context)*0.01,
            ),
            Expanded(
              child: Container(
                 padding: EdgeInsets.symmetric(
                  vertical: Screens.padingHeight(context)*0.01,
                  horizontal: Screens.width(context)*0.02
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(30),
                    // topLeft: Radius.circular(30),
                  ),
                     ),
                       child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                                            
                              children: [
                                 SizedBox(
                                                    height: Screens.padingHeight(context) * 0.01,
                                                  ),
                                                  Container(
                                                    child: Text("Mobile No : ",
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
                                  .read<cusinfocontroller>()
                                  .mycontroller[1],
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                fillColor:
                                    theme.colorScheme.secondary.withOpacity(0.15),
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
                                                    child: Text("Customer Name : ",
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
                                  .read<cusinfocontroller>()
                                  .mycontroller[2],
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                fillColor:
                                    theme.colorScheme.secondary.withOpacity(0.15),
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
                                                    child: Text("Home Name : ",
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
                                  .read<cusinfocontroller>()
                                  .mycontroller[3],
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                fillColor:
                                    theme.colorScheme.secondary.withOpacity(0.15),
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
                                                    child: Text("Address : ",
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
                              minLines: 3,
                              maxLines: 5,
                              controller: context
                                  .read<cusinfocontroller>()
                                  .mycontroller[4],
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                fillColor:
                                    theme.colorScheme.secondary.withOpacity(0.15),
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
                                                    child: Text("Requirement For : ",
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
                                  .read<cusinfocontroller>()
                                  .mycontroller[5],
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                fillColor:
                                    theme.colorScheme.secondary.withOpacity(0.15),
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
                                                    child: Text("Enquiry Source : ",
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
                                  .read<cusinfocontroller>()
                                  .mycontroller[6],
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                fillColor:
                                    theme.colorScheme.secondary.withOpacity(0.15),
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
                                                    child: Text("Enquiry Source : ",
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
                                  .read<cusinfocontroller>()
                                  .mycontroller[7],
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                fillColor:
                                    theme.colorScheme.secondary.withOpacity(0.15),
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
                                                    child: Text("Referred By : ",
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
                                  .read<cusinfocontroller>()
                                  .mycontroller[8],
                              decoration: InputDecoration(
                                isDense: true,
                                filled: true,
                                contentPadding: EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                fillColor:
                                    theme.colorScheme.secondary.withOpacity(0.15),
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
                        height: Screens.padingHeight(context)*0.01,
                      ),   ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: Screens.padingHeight(context)*0.01,
                      ),
                      Container(
                        height: Screens.padingHeight(context)*0.06,
                        width: Screens.width(context),
                       
                        child: ElevatedButton(
                          onPressed: (){}, 
                          child: Text("Submit"
                          )
                          ),
                      ),
                     
                    ],
                  ),
             
              
              ),
            )
            ],),
            
        ),
      ),
    );
  }
}