
import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/controller/Engginfocontroller/Engginfocontroller.dart';
import 'package:provider/provider.dart';

class Engginfopage extends StatefulWidget {
  const Engginfopage({super.key});

  @override
  State<Engginfopage> createState() => _EngginfopageState();
}

class _EngginfopageState extends State<Engginfopage> {
   @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<Engginfocontroller>().init();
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
              height: Screens.padingHeight(context) * 0.03,
            ),
            Container(
              padding: EdgeInsets.symmetric(
                  horizontal: Screens.width(context) * 0.02,
                  vertical: Screens.padingHeight(context) * 0.01),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                          child: Text(
                        "ENGG INFO DETAILS",
                        style: theme.textTheme.bodyMedium!.copyWith(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w500),
                      )),
                    ],
                  ),
                  SizedBox(
                    height: Screens.padingHeight(context) * 0.03,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: Screens.width(context) * 0.02,
                        vertical: Screens.padingHeight(context) * 0.02),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                            color: theme.colorScheme.primary.withOpacity(0.2))),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              child: Text("Mr.Sinivasan",
                                  style: theme.textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14)),
                            ),
                            Container(
                              child: Text("ID : 1103",
                                  style: theme.textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14)),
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
                              child: Text("Parson Apartments",
                                  style: theme.textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14)),
                            ),
                            Container(
                              child: Text("Dt : 28-Nov-2025",
                                  style: theme.textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14)),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: Screens.padingHeight(context) * 0.015,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: Screens.width(context) * 0.02,
                        vertical: Screens.padingHeight(context) * 0.01),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                            color: theme.colorScheme.primary.withOpacity(0.2))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          child: Text("For Kitchen Table Top & Modular Setup",
                              style: theme.textTheme.bodyMedium!.copyWith(
                                  fontWeight: FontWeight.w500, fontSize: 14)),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: Screens.padingHeight(context) * 0.01,
            ),
            Expanded(child: 
            Container(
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
                   crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                         padding: EdgeInsets.symmetric(
                            vertical: Screens.padingHeight(context) * 0.001,
                            horizontal: Screens.width(context) * 0.02),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                             Container(
                                child: Text("Engg Name : ",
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
                                        .read<Engginfocontroller>()
                                        .mycontroller[0],
                                    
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
                                child: Text("Engg Company Name : ",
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
                                        .read<Engginfocontroller>()
                                        .mycontroller[1],
                                  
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
                                child: Text("Engg Contact : ",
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
                                        .read<Engginfocontroller>()
                                        .mycontroller[2],
                                    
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
                                child: Text("Architect Name : ",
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
                                        .read<Engginfocontroller>()
                                        .mycontroller[3],
                                 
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
                                child: Text("Architect Company Name : ",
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
                                        .read<Engginfocontroller>()
                                        .mycontroller[4],
                                   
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
                                child: Text("Architect Contact : ",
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
                                        .read<Engginfocontroller>()
                                        .mycontroller[5],
                                  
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
                                child: Text("Electrician Contact : ",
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
                                        .read<Engginfocontroller>()
                                        .mycontroller[6],
                                  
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
                                child: Text("Plumber Contact : ",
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
                                        .read<Engginfocontroller>()
                                        .mycontroller[7],
                                    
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
                                child: Text("Interior Engg : ",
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
                                        .read<Engginfocontroller>()
                                        .mycontroller[8],
                                   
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
                          ],),
                        ),
                      ),
                    ),
                    Padding(
                       padding: EdgeInsets.symmetric(
                    horizontal: Screens.width(context)*0.02
                  ),
                      child: Container(
                        width: Screens.width(context),
                        height: Screens.padingHeight(context)*0.05,
                        child: ElevatedButton(
                          onPressed: (){
                      
                          }, child: Text("Update")
                          ),
                      ),
                    )

                ],),

            )
            )
              ],
            ),
        ),
      ),

    );
  }
}