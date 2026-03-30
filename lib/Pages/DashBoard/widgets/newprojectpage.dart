import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/controller/DashboardController/DashboardController.dart';
import 'package:kitser_app/controller/projectpagecontroller/newprojectController.dart';
import 'package:provider/provider.dart';

class Newprojectpage extends StatefulWidget {
  const Newprojectpage({super.key});

  @override
  State<Newprojectpage> createState() => _NewprojectpageState();
}

class _NewprojectpageState extends State<Newprojectpage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<newprojectcontroller>()
                                              .init();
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
           context.read<DashBoardController>().index=1;
      });
      
   
      return Future.value(true);
    } else {
      return Future.value(true);
    }
  }
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didpop){
        if(didpop) return;
      setState((){
//  onbackpress();
 
      });
       
      },
      child: Scaffold(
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
                            "NEW PROJECT ENQUIRY",
                            style: theme.textTheme.bodyMedium!.copyWith(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w500),
                          )),
                        ],
                      ),
                      // SizedBox(
                      //     height: Screens.padingHeight(context)*0.03,
                      //   ),
                    ],
                  ),
                ),
                SizedBox(
                  height: Screens.padingHeight(context) * 0.015,
                ),
                Expanded(
                    child: Container(
                  width: Screens.width(context),
                  padding: EdgeInsets.symmetric(
                      vertical: Screens.padingHeight(context) * 0.01,
                      horizontal: Screens.width(context) * 0.02),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(30),
                      )),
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
                                  .read<newprojectcontroller>()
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
                                  .read<newprojectcontroller>()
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
                                  .read<newprojectcontroller>()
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
                                  .read<newprojectcontroller>()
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
                                  .read<newprojectcontroller>()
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
                                  .read<newprojectcontroller>()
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
                                  .read<newprojectcontroller>()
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
                                  .read<newprojectcontroller>()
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
                      ),
                              ],
                            ),
                          ),
                        ),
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
             
                )
                )
          
         
                      
              ],
            ),
          ),
        ),
      ),
    );
  }
}
