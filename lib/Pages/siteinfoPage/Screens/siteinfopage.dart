import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/controller/SiteinfoController/SitevisitController.dart';
import 'package:provider/provider.dart';

class siteinfopage extends StatefulWidget {
  const siteinfopage({super.key});

  @override
  State<siteinfopage> createState() => _siteinfopageState();
}

class _siteinfopageState extends State<siteinfopage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<siteinfocontroller>().init(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
                        "SITE INFO DETAILS",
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
            Expanded(
              child: Container(
                width: Screens.width(context),
                padding: EdgeInsets.symmetric(
                    vertical: Screens.padingHeight(context) * 0.01),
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
                      padding: EdgeInsets.symmetric(
                          vertical: Screens.padingHeight(context) * 0.001,
                          horizontal: Screens.width(context) * 0.02),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                                controller: context
                                    .read<siteinfocontroller>()
                                    .mycontroller[1],
                                maxLines: 5,
                                minLines: 3,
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
                            child: Text("Site Location (LAT | LONG) : ",
                                style: theme.textTheme.bodyMedium!.copyWith(
                                    fontWeight: FontWeight.bold, fontSize: 14)),
                          ),
                          SizedBox(
                            height: Screens.padingHeight(context) * 0.004,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: Screens.width(context) * 0.35,
                                child: FadeInRight(
                                  duration: Duration(milliseconds: 900),
                                  delay: Duration(milliseconds: 700),
                                  // curve :Curves.bounceOut,
                                  from: 200,
                                  child: TextFormField(
                                    controller: context
                                        .read<siteinfocontroller>()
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
                              Container(
                                width: Screens.width(context) * 0.35,
                                child: FadeInRight(
                                  duration: Duration(milliseconds: 900),
                                  delay: Duration(milliseconds: 700),
                                  // curve :Curves.bounceOut,
                                  from: 200,
                                  child: TextFormField(
                                    controller: context
                                        .read<siteinfocontroller>()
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
                           context.watch<siteinfocontroller>().mycurrentlat ==null?Center(
                            child: CircularProgressIndicator(),
                           ):   Container(
                                width: Screens.width(context) * 0.20,
                                height: Screens.padingHeight(context)*0.08,
                                child: GoogleMap(
                                  zoomGesturesEnabled :false,
                                            zoomControlsEnabled:false,
                                            initialCameraPosition: CameraPosition(
                                              target: context.read<siteinfocontroller>().mycurrentlat!,
                                              zoom: 14,
                                              ),
                                              markers: {
                                                Marker(markerId: MarkerId("Mark"),
                                                position: context.read<siteinfocontroller>().mycurrentlat!,
                                      
                                                )
                                              },
                                           ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: Screens.padingHeight(context) * 0.01,
                          ),
                          Container(
                            child: Text("Site Dimension : ",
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
                                    .read<siteinfocontroller>()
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
                            child: Text("Kitchen Dimension : ",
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
                                    .read<siteinfocontroller>()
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

                        ],
                      ),
                    )),
                 Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: Screens.width(context)*0.02
                  ),
                  child: Column(
                    children: [
 Row(
  mainAxisAlignment: MainAxisAlignment.center,
   children: [
     InkWell(
      onTap: (){
        setState(() {
        context
                                    .read<siteinfocontroller>()
                                    .  showpopup(context);
        });
      },
       child: Container(
                        child: Text("SCHEDULE VISIT FOR SITE PICS CAPTURE",
                         style: theme.textTheme.bodyMedium!.copyWith(
                          color: theme.colorScheme.primary,
                                          fontWeight: FontWeight.bold, fontSize: 14)
                        ),
       
                       ),
     ),
   ],
 ),
                 SizedBox(
                  height: Screens.padingHeight(context)*0.02,
                 ),
                 Container(
                  width: Screens.width(context),
                  child: ElevatedButton(
                    onPressed: (){

                    }, child: Text("Update")
                    ),
                 ),
                    ],
                  ),
                 ),
                
                  ],
                ),
              ),
            )
          ],
        ),
      )),
    );
  }
}
