
import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_navigation/src/routes/default_transitions.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/constants/colors.dart';
import 'package:kitser_app/controller/InitialController/initialController.dart';
import 'package:kitser_app/controller/loginController.dart/loginController.dart';
import 'package:kitser_app/widgets/custom_transition.dart';
import 'package:provider/provider.dart';

class LoginPagecheck extends StatefulWidget {
  const LoginPagecheck({super.key});

  @override
  State<LoginPagecheck> createState() => _LoginPagecheckState();
}

class _LoginPagecheckState extends State<LoginPagecheck> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<LoginCOntroller>().check(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: theme.colorScheme.background,
      body: SafeArea(
        child: Container(
          height: Screens.fullHeight(context),
          padding: EdgeInsets.symmetric(
            horizontal: Screens.width(context) * 0.02,
            vertical: Screens.padingHeight(context) * 0.02,
          ),
          color: theme.colorScheme.secondary.withOpacity(0.2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: () {
                  context.read<InitialController>().togglebutton();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: Screens.width(context) * 0.02),
                      // alignment: Alignment.c,
                      child: context.watch<InitialController>().themeData ==
                              lightmode
                          ? Icon(
                              Icons.light_mode,
                              color: theme.colorScheme.primary,
                            )
                          : Icon(
                              Icons.dark_mode,
                              color: Colors.white,
                            ),
                    ),
                  ],
                ),
              ),
              Container(
                height: Screens.padingHeight(context) * 0.30,
                child: Image.asset(
                  "Asset/kitsersplashwith.png",
                  color:
                      context.read<InitialController>().themeData == lightmode
                          ? null
                          : theme.colorScheme.secondary,
                ),
              ),
              SizedBox(
                height: Screens.padingHeight(context) * 0.02,
              ),
              Expanded(
                child: Column(
                  children: [
                    Form(
                      key: context.read<LoginCOntroller>().formkey,
                      child: Column(
                        children: [
                          Padding(
                            padding:  EdgeInsets.symmetric(
                               horizontal: Screens.width(context)*0.02,
                            ),
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: Screens.width(context)*0.02,
                                vertical: Screens.padingHeight(context)*0.05
                                
                              ),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.primary.withOpacity(0.9),
                                borderRadius: BorderRadius.circular(5)
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                
                                  Visibility(
                              visible: context
                                  .read<LoginCOntroller>()
                                  .geterroMsgVisble,
                              child: Container(
                                alignment: Alignment.center,
                                width: Screens.width(context),
                                child: Column(
                                  children: [
                                    Text(
                                      context.read<LoginCOntroller>().errorMsh,
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(color: Colors.red),
                                      maxLines: 4,
                                    ),
                                    SizedBox(
                                      height: Screens.bodyheight(context) * 0.02,
                                    )
                                  ],
                                ),
                              ),
                            ),
                            FadeInRight(
                              duration: Duration(milliseconds: 900),
                              delay: Duration(milliseconds: 700),
                              // curve :Curves.bounceOut,
                              from: 200,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: Screens.width(context) * 0.04),
                                child: TextFormField(
                                  controller: context
                                      .read<LoginCOntroller>()
                                      .mycontroller[3],
                                  validator: (value) {
                                    if (value!.isEmpty) {
                                      return 'Enter the Customer Id';
                                    } else {
                                      return null;
                                    }
                                  },
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    labelText: "Customer ID",
                                    filled: true,
                                    labelStyle: TextStyle(color: Colors.black,fontSize: 13),
                                    fillColor: Colors.white,
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ) ,
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ),
                                    prefixIcon: Icon(Icons.mail),
                                    prefixIconConstraints: BoxConstraints(
                                        maxHeight: 20,
                                        // maxWidth: 40,
                                        minWidth: 30),
                                    suffixIconConstraints: BoxConstraints(
                                        maxHeight: 20,
                                        // maxWidth: 40,
                                        minWidth: 30),
                                    enabled: true,
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 10),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.01,
                            ),
                            FadeInRight(
                              duration: Duration(milliseconds: 900),
                              delay: Duration(milliseconds: 700),
                              // curve :Curves.bounceOut,
                              from: 200,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: Screens.width(context) * 0.04),
                                child: TextFormField(
                                  controller: context
                                      .read<LoginCOntroller>()
                                      .mycontroller[0],
                                  validator: (data) {
                                    if (data!.isEmpty) {
                                      return "Required*";
                                    }
                                    // else if (!data.contains("@")) {
                                    //   return "Enter Valid Email*";
                                    // }
                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    border: UnderlineInputBorder(),
                                    labelText: "Username",
                                    filled: true,
                                    labelStyle: TextStyle(color: Colors.black,fontSize: 13),
                                    fillColor: Colors.white,
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ) ,
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ),
                                    prefixIcon: Icon(Icons.person_rounded),
                                    prefixIconConstraints: BoxConstraints(
                                        maxHeight: 20,
                                        // maxWidth: 40,
                                        minWidth: 30),
                                    suffixIconConstraints: BoxConstraints(
                                        maxHeight: 20,
                                        // maxWidth: 40,
                                        minWidth: 30),
                                    enabled: true,
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 2),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: Screens.padingHeight(context) * 0.01,
                            ),
                            FadeInRight(
                              duration: Duration(milliseconds: 900),
                              delay: Duration(milliseconds: 700),
                              // curve :Curves.bounceOut,
                              from: 200,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: Screens.width(context) * 0.04),
                                child: TextFormField(
                                  controller: context
                                      .read<LoginCOntroller>()
                                      .mycontroller[1],
                                  validator: (data) {
                                    if (data!.isEmpty) {
                                      return "Required*";
                                    }
                                    return null;
                                  },
                                  obscureText: context
                                      .read<LoginCOntroller>()
                                      .passwordvisible,
                                  decoration: InputDecoration(
                                    border: OutlineInputBorder(),
                                    labelText: "Password",
                                    isDense: true,
                                    filled: true,
                                    labelStyle: TextStyle(color: Colors.black,fontSize: 13),
                                    fillColor: Colors.white,
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ) ,
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.white
                                      )
                                    ),
                                    // filled: true,
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 12, horizontal: 10),
                                    prefixIcon: Icon(
                                      Icons.lock,
                                      size: 20,
                                    ),
                                    prefixIconConstraints: BoxConstraints(
                                        maxHeight: 20,
                                        // maxWidth: 40,
                                        minWidth: 30),
                                    suffixIconConstraints: BoxConstraints(
                                        maxHeight: 20,
                                        // maxWidth: 40,
                                        minWidth: 30),
                                    suffixIcon: IconButton(
                                      onPressed: () {
                                        context
                                            .read<LoginCOntroller>()
                                            .onchangedpass();
                                      },
                                      icon: context
                                              .watch<LoginCOntroller>()
                                              .passwordvisible
                                          ? Icon(Icons.visibility_off,
                                              color: Colors.grey)
                                          : Icon(Icons.visibility,
                                              color: Colors.grey),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                                                    SizedBox(
                                                  height: Screens.padingHeight(context) * 0.02,
                                                ),
                                                FadeInRight(
                                                  duration: Duration(milliseconds: 900),
                                                  delay: Duration(milliseconds: 700),
                                                  // curve :Curves.bounceOut,
                                                  from: 200,
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                            Container(
                              height: Screens.padingHeight(context) * 0.06,
                              width: Screens.width(context) * 0.8,
                              // alignment: Alignment.center,
                              child: ElevatedButton(
                                  onPressed:
                                      context.watch<LoginCOntroller>().isLoading ==
                                              true
                                          ? () {}
                                          : () {
                                              context
                                                  .read<LoginCOntroller>()
                                                  .validateLogin(context, theme);
                                            },
                                  child: context.watch<LoginCOntroller>().isLoading ==
                                          true
                                      ? CircularProgressIndicator(
                                          color: Colors.white,
                                        )
                                      : Text("Login",
                                          style: theme.textTheme.bodyMedium!
                                              .copyWith(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w600))),
                            ),
                                                    ],
                                                  ),
                                                ),
                                                SizedBox(
                                                  height: Screens.padingHeight(context) * 0.02,
                                                ),
                                                Container(
                                                  padding: EdgeInsets.symmetric(
                            horizontal: Screens.width(context) * 0.02),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment.center,
                                                    children: [
                            // InkWell(
                            //   onTap: ()async{
                            //     showDialog(
                            //                       context: context,
                            //                       barrierDismissible: true,
                            //                       builder:
                            //                           (BuildContext context) {
                            //                         return AlertDialog(
                            //                             shape: RoundedRectangleBorder(
                            //                                 borderRadius:
                            //                                     BorderRadius.all(
                            //                                         Radius
                            //                                             .circular(
                            //                                                 4))),
                            //                             contentPadding:
                            //                                 EdgeInsets.all(0),
                            //                             insetPadding:
                            //                                 EdgeInsets.all(Screens
                            //                                         .bodyheight(
                            //                                             context) *
                            //                                     0.02),
                            //                             content: settings(
                            //                                 context, ));
                            //                       });
                            
                            //   },
                            //   child: Container(
                            //                       //color: Colors.amber,
                            //                       width:
                            //                           Screens.width(context) * 0.1,
                            //                       child: Icon(
                            //                         Icons.settings,
                            //                         color: theme.colorScheme.primary,
                            //                       )),
                            // ),
                            Container(
                              child: Text("Forgot Password",
                                  style: theme.textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w600, fontSize: 14,color: Colors.white)),
                            ),
                            
                                ],
                              ),
                            ),
                                                    ],
                                                  ),
                                                ),
                          ),
                    
                          
                    
                          // Container(
                          //   child: Text("Login with OTP",
                          //       style: theme.textTheme.bodyMedium!.copyWith(
                          //           fontWeight: FontWeight.normal,
                          //           fontSize: 13)),
                          // ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                child: Column(
                  children: [
                    SizedBox(
                      height: Screens.padingHeight(context) * 0.1,
                    ),
                    Container(
                      child: Text(
                        "KITSER PROJECT",
                        style: theme.textTheme.bodyMedium!.copyWith(
                            fontWeight: FontWeight.bold, fontSize: 17),
                      ),
                    ),
                    SizedBox(
                      height: Screens.padingHeight(context) * 0.01,
                    ),
                    Container(
                      child: Text("Powered by SellerKit",
                          style: theme.textTheme.bodyMedium!.copyWith(
                              fontWeight: FontWeight.normal, fontSize: 13)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  settings(
    BuildContext context,
  ) {
    final theme = Theme.of(context);
    return StatefulBuilder(builder: (context, st) {
      return Container(
        padding: EdgeInsets.only(
            top: Screens.padingHeight(context) * 0.01,
            left: Screens.width(context) * 0.03,
            right: Screens.width(context) * 0.03,
            bottom: Screens.padingHeight(context) * 0.01),
        width: Screens.width(context) * 1.1,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: Screens.width(context),
                height: Screens.padingHeight(context) * 0.05,
                color: theme.colorScheme.primary,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: EdgeInsets.only(
                          left: Screens.padingHeight(context) * 0.02,
                          right: Screens.padingHeight(context) * 0.02),
                      // color: Colors.red,
                      width: Screens.width(context) * 0.7,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Configure",
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: Colors.white),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.close,
                          size: Screens.padingHeight(context) * 0.025,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: Screens.bodyheight(context) * 0.01,
              ),
              Form(
                key: context.read<LoginCOntroller>().formkey2,
                child: Column(
                  children: [
                    Container(
                      alignment: Alignment.centerRight,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: Colors.grey.withOpacity(0.001),
                      ),
                      child: TextFormField(
                        autofocus: true,
                        controller:
                            context.read<LoginCOntroller>().mycontroller[3],
                        cursorColor: Colors.grey,
                        //keyboardType: TextInputType.number,
                        onChanged: (v) {},
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Enter the Customer Id';
                          } else {
                            return null;
                          }
                        },
                        decoration: InputDecoration(
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(color: Colors.red),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(color: Colors.red),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(5),
                            borderSide: BorderSide(color: Colors.grey),
                          ),
                          hintText: 'Customer ID',
                          hintStyle: theme.textTheme.bodyMedium
                              ?.copyWith(color: Colors.grey),
                          filled: false,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 10,
                            horizontal: 25,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: Screens.padingHeight(context) * 0.01,
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: context.read<LoginCOntroller>().progrestext == true
                    ? null
                    : () {
                        st(() {
                          context
                              .read<LoginCOntroller>()
                              .settingvalidate(context);
                        });
                      },
                child: Container(
                  alignment: Alignment.center,
                  height: Screens.padingHeight(context) * 0.045,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                  ),
                  child: Center(
                    child: Container(
                      alignment: Alignment.center,
                      child: context.read<LoginCOntroller>().progrestext == true
                          ? CircularProgressIndicator(
                              color: Colors.white,
                            )
                          : Text(
                              "Ok",
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium
                                  ?.copyWith(color: Colors.white),
                            ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      );
    });
  }
}
