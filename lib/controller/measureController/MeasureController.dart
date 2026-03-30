

import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kitser_app/constants/Screens.dart';

class Measurecontroller extends ChangeNotifier{
  bool isloading =false;
  init(){
    cleardata();
    loaddata();
  notifyListeners();
  }
  cleardata(){
    isloading=false;
    dummylist.clear();
    notifyListeners();
  }
  List<dummydata> dummylist=[];
loaddata(){
  isloading=true;
  notifyListeners();
  dummylist =[
    dummydata(
      address: "Customer given Measurement", 
      date: "28-05-2025", 
    updatedby:"Revi",
      id: "11032", 
      name: "Measurement 1", 
   
      ),
      dummydata(
      address: "Customer given Measurement", 
      date: "30-05-2025", 
    updatedby:"Revi",
      id: "11033", 
      name: "Measurement 2", 
     
      ),
      dummydata(
      address: "Customer given Measurement", 
      date: "04-04-2025", 
     updatedby:"Khan",
      id: "11034", 
      name: "Measurement 3", 
    
      ),
      dummydata(
      address: "Customer given Measurement", 
      date: "28-06-2025", 
     updatedby:"Revi",
      id: "11035", 
      name: "Measurement 4", 
     
      ),

  ];
isloading=false;
  notifyListeners();
}
List<TextEditingController> mycontroller =
      List.generate(50, (i) => TextEditingController());
  List<GlobalKey<FormState>> formkey =
      List.generate(20, (i) => GlobalKey<FormState>());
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
                                    "MEASUREMENT",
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

class dummydata{
  String? name;
  String? id;
  String? address;
  String? date;
  String? updatedby;
  dummydata({
    required this.updatedby,
    required this.address,
    required this.date,
    required this.id,
    required this.name,

  });

}