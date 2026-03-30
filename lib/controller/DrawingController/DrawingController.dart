
import 'package:flutter/cupertino.dart';

class Drawingcontroller extends ChangeNotifier{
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
      address: "Customer given drawing", 
      date: "28-05-2025", 
    updatedby:"Revi",
      id: "11032", 
      name: "Drawing 1", 
   
      ),
      dummydata(
      address: "Customer given drawing", 
      date: "30-05-2025", 
    updatedby:"Revi",
      id: "11033", 
      name: "Drawing 2", 
     
      ),
      dummydata(
      address: "Customer given drawing", 
      date: "04-04-2025", 
     updatedby:"Khan",
      id: "11034", 
      name: "Drawing 3", 
    
      ),
      dummydata(
      address: "Customer given drawing", 
      date: "28-06-2025", 
     updatedby:"Revi",
      id: "11035", 
      name: "Drawing 4", 
     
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
  String? updatedby;
  dummydata({
    required this.updatedby,
    required this.address,
    required this.date,
    required this.id,
    required this.name,

  });

}