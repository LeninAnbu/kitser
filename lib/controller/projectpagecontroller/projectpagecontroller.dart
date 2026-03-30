

import 'package:flutter/cupertino.dart';

class projectpagecontroller extends ChangeNotifier{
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
      address: "Parson Apartment", 
      date: "28-05-2025", 
      forwhat: "For Kitchen Table Top", 
      id: "11032", 
      name: "Mr.Sindhu", 
      status: "Approval Pending"
      ),
      dummydata(
      address: "layout Apartment", 
      date: "30-05-2025", 
      forwhat: "For Kitchen Table Top", 
      id: "11033", 
      name: "Mr.seenivaasan", 
      status: "Approval Pending"
      ),
      dummydata(
      address: "buson apartment", 
      date: "04-04-2025", 
      forwhat: "For Kitchen Table Top", 
      id: "11034", 
      name: "Mr.kanna", 
      status: "Approval Pending"
      ),
      dummydata(
      address: "Parson Apartment", 
      date: "28-06-2025", 
      forwhat: "For Kitchen Table Top", 
      id: "11035", 
      name: "Mr.Mani", 
      status: "Approval Pending"
      ),

  ];
isloading=false;
  notifyListeners();
}

}
class dummydata{
  String? name;
  String? id;
  String? address;
  String? date;
  String? forwhat;
  String? status;
  dummydata({
    required this.address,
    required this.date,
    required this.forwhat,
    required this.id,
    required this.name,
    required this.status

  });

}