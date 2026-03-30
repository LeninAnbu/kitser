import 'dart:developer';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:permission_handler/permission_handler.dart';

class siteinfocontroller extends ChangeNotifier {
  List<TextEditingController> mycontroller =
      List.generate(50, (i) => TextEditingController());
  List<GlobalKey<FormState>> formkey =
      List.generate(20, (i) => GlobalKey<FormState>());
  init(BuildContext context) {
    cleardata();
    determinePosition();
    determinePositionaddress(context);

  }

  cleardata() {
    mycontroller[1].clear();
    mycontroller[2].clear();
    mycontroller[3].clear();
    mycontroller[4].clear();
    mycontroller[5].clear();
    notifyListeners();
  }
   GoogleMapController? mapController;
Future<Position> determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

     serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    Geolocator.openLocationSettings();
    return Future.error('Location services are disabled.');
  }

   permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      return Future.error('Location permission denied.');
    }
  }

  if (permission == LocationPermission.deniedForever) {
    openAppSettings(); // Direct user to app settings
    return Future.error('Location permission denied forever.');
  }

  // Request background location permission
  if (permission == LocationPermission.whileInUse) {
    // var status = await Permission.locationAlways.request();
    // if (status.isDenied || status.isPermanentlyDenied) {
    //   return Future.error('Background location permission denied.');
    // }
  }

  return await Geolocator.getCurrentPosition();
  }
  
String? latitude;
  String? adrress;
  String? langitude;
  bool? addressfetch = false;
   Future<void> determinePositionaddress(BuildContext context) async {
    addressfetch = true;
    notifyListeners();
    bool? serviceEnabled;
    latitude = "";
    adrress = "";
    langitude = "";
    LocationPermission permission;
    Position currentPosition = await determinePosition();
    log("aaa" + currentPosition.latitude.toString());
    latitude = currentPosition.latitude.toString();
    langitude = currentPosition.longitude.toString();
    mycurrentlat =await LatLng(double.parse(latitude.toString()),double.parse(langitude.toString()));
    mycontroller[2].text =latitude.toString();
    mycontroller[3].text =latitude.toString();

    // try {
    //   var lat = double.parse(latitude.toString());
    //   var long = double.parse(langitude.toString());
    //   // await AddressMasterApi.getData(lat.toString(), long.toString())
    //   //     .then((value) {
    //   //   log("value.stcode::" + value.stcode.toString());
    //   //   if (value.stcode! >= 200 && value.stcode! <= 210) {
    //   //     adrress = value.results[1].formattedAddress;

    //   //     log("adress::" + adrress.toString());
    //   //     notifyListeners();
    //   //   } else {
    //   //     print("error:api");
    //   //   }
    //   // });
    //   notifyListeners();
    // } catch (e) {
    //   final snackBar =
    //       SnackBar(backgroundColor: Colors.red, content: Text('$e'));
    //   ScaffoldMessenger.of(context).showSnackBar(snackBar);
    //   // Future.delayed(
    //   //     const Duration(seconds: 2),
    //   //     () => Get.back<dynamic>(),
    //   //   );
    // }
    addressfetch = false;
    notifyListeners();
    notifyListeners();
  }
 bool isloadingmap = false;
  LatLng? mycurrentlat;
  showpopup(BuildContext context) {
    showDialog(
        context: context,
        builder: (_) {
          final theme = Theme.of(context);
          return AlertDialog(
              contentPadding: EdgeInsets.all(0),
              insetPadding: EdgeInsets.all(10),
              backgroundColor: Colors.grey[200],
              content: StatefulBuilder(
                builder: (context, st) {
                  return Container(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: Screens.padingHeight(context) * 0.06,
                          width: Screens.width(context),
                          child: ElevatedButton(
                              onPressed: () {},
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "SITE VISIT FOR SITE PICS",
                                  ),
                                ],
                              )),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                          horizontal: Screens.width(context) * 0.01,
                          vertical: Screens.padingHeight(context) * 0.01,
                        ),
                          child: Card(
                            elevation: 3,
                            child: Container(
                                padding: EdgeInsets.symmetric(
                          horizontal: Screens.width(context) * 0.01,
                          vertical: Screens.padingHeight(context) * 0.01,
                        ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    child: Text("Visit Purpose : ",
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
                                        controller: mycontroller[6],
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
                                        Screens.padingHeight(context) * 0.01,
                                  ),
                                  Container(
                                    child: Text("Schedule At : ",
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
                                        controller: mycontroller[7],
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
                                        Screens.padingHeight(context) * 0.01,
                                  ),
                                  Container(
                                    child: Text("Assigned To : ",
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
                                        controller: mycontroller[9],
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
                                        Screens.padingHeight(context) * 0.01,
                                  ),
                                  Container(
                                    child: Text("Location : ",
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
                                        controller: mycontroller[10],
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
                                        Screens.padingHeight(context) * 0.01,
                                  ),
                                  Container(
                                    child: Text("Information To Colllect : ",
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
                                        controller: mycontroller[11],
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
                                        Screens.padingHeight(context) * 0.01,
                                  ),
                                   Container(
                                    child: Text("Attachments : ",
                                        style: theme.textTheme.bodyMedium!
                                            .copyWith(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14)),
                                  ),
                                  SizedBox(
                                    height:
                                        Screens.padingHeight(context) * 0.004,
                                  ),
                                  FadeInRight(
                                    child: Container(
                                      height: Screens.padingHeight(context)*0.1,
                                      width: Screens.width(context),
                                    
                                      decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      border: Border.all(
                                        color: theme
                                                        .colorScheme.primary
                                    
                                      ),
                                        color:  theme
                                                .colorScheme.secondary
                                                .withOpacity(0.15)
                                      ),
                                      child: Center(
                                        child: Icon(Icons.backup_outlined,size: 30,color: theme.colorScheme.primary,),
                                      ),
                                    ),
                                  ),
                                     SizedBox(
                                    height:
                                        Screens.padingHeight(context) * 0.01,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                       SizedBox(
                                      height:
                                          Screens.padingHeight(context) * 0.01,
                                    ),
                                    Container(
                                      width: Screens.width(context),
                                      height: Screens.padingHeight(context)*0.06,
                                      child: ElevatedButton(
                                          onPressed: () {},
                                          child: Text("Update")),
                                    ),
                      ],
                    ),
                  );
                },
              ));
        });
  }
}
