
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DesignChecklistcontrol extends ChangeNotifier{
  List<TextEditingController> mycontroller =
      List.generate(50, (i) => TextEditingController());
  List<GlobalKey<FormState>> formkey =
      List.generate(20, (i) => GlobalKey<FormState>());
      String? errorTime='';
        getDate2(BuildContext context) async {
    errorTime = "";

    DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2100));
//  firstDate: DateTime.now().subtract(Duration(days: 1)),
//   lastDate: DateTime(2100),
    if (pickedDate != null) {
      print(pickedDate);
      var datetype = DateFormat('dd-MM-yyyy').format(pickedDate);
      mycontroller[12].text = datetype;
      // mycontroller[44].text = datetype!;
      // print(datetype);
    } else {
      print("Date is not selected");
    }
    notifyListeners();
  }
      getDate(BuildContext context) async {
    errorTime = "";

    DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2100));
//  firstDate: DateTime.now().subtract(Duration(days: 1)),
//   lastDate: DateTime(2100),
    if (pickedDate != null) {
      print(pickedDate);
      var datetype = DateFormat('dd-MM-yyyy').format(pickedDate);
      mycontroller[0].text = datetype;
      // mycontroller[44].text = datetype!;
      // print(datetype);
    } else {
      print("Date is not selected");
    }
    notifyListeners();
  }
   int? valuechoose = null;
   int? valuekitchen = null;
   int? valuehob = null;
   int? valuehood = null;
   int? valuedetergent = null;
   int? valuemicrochild = null;
   int? valuerefrigerator = null;
   int? valuekitchentype = null;
   String? currentoption=null;
   String? currentmirco=null;
   String? currentloft=null;
    String? currenthobburnur=null;
    String? currenthobcabinet1=null;
     String? currenthobcabinet2=null;
     String? currenthobright=null;
     String? currenthobleft=null;
   String? currentcivilloft=null;
   String? currentdrainboard=null;
   
   String? currentcrusher=null;
    String? currentunderRo=null;
     String? currentshutters=null;
   init(){
    clearAll();
    notifyListeners();
   }
   addincrement(){
    pageindex = pageindex+1;
    notifyListeners();
   }
   adddecremnt(){
    pageindex = pageindex-1;
    notifyListeners();
   }
   int pageindex=0;
   clearAll(){
    pageindex=0;
    errorTime='';
    valuedetergent=null;
    currentunderRo='';
    currentshutters='';
valuechoose = null;
valuekitchen=null;
valuekitchentype = null;
currentoption='';
currentcivilloft='';
currenthobleft='';
currenthobburnur='';
currentcrusher='';
currenthobcabinet1='';
currenthobcabinet2='';
currenthobright='';
currentmirco='';
valuehob=null;
valuehood=null;
valuerefrigerator=null;
currentloft='';
currentdrainboard='';
valuemicrochild=null;
 valuetrashcan = null;
 valuedishwasher = null;
 valuecornerunits = null;
 valuestorageunit = null;
valuewallcabinet = null;
 valueabovesink = null;
  valueMaterial = null;
 valuehandletype = null;
valuelightings = null;
 valuecountertop = null;
 valueAppliance = null;
 valuesinkandfaucet = null;
notifyListeners();
   }
   selectedshutters(String index){
    currentshutters =index;
    notifyListeners();
   }
    selectedunderRo(String index){
    currentunderRo =index;
    notifyListeners();
   }
    selectedcrusher(String index){
    currentcrusher =index;
    notifyListeners();
   }
   selecteddrainboard(String index){
    currentdrainboard =index;
    notifyListeners();
   }
    selectedmicro(String index){
    currentmirco =index;
    notifyListeners();
   }
    selectedhobright(String index){
    currenthobright =index;
    notifyListeners();
   }
    selectedhobleft(String index){
    currenthobleft =index;
    notifyListeners();
   }
   selectedburner(String index){
    currenthobburnur =index;
    notifyListeners();
   }
   selectedcabinet1(String index){
    currenthobcabinet1 =index;
    notifyListeners();
   }
   selectedcabinet2(String index){
    currenthobcabinet2 =index;
    notifyListeners();
   }
    selectedheight(String index){
    currentoption =index;
    notifyListeners();
   }
    selectedloft(String index){
    currentloft =index;
    notifyListeners();
   }
    selectedcivilloft(String index){
    currentcivilloft =index;
    notifyListeners();
   }
   List loftmenu=['Yes','No',];
   
   List civilloftmenu=['Yes','No',];
   
List hooddlisst=['Inbuild','Free Standing','Down draft',];
List hobmain=['Inbuild','Free Standing','Cooking range',];
List microwave=['Inbuild','Free Standing',];

List microwavechild=['Rolling shutters','on counter','pocket doors'];

List refrigerator=['Inbuild','Free Standing','Size and depth'];

List hobburner=['Yes','No',];
List hobcabinet1=['Yes','No',];
List hobcabinet2=['Yes','No',];
List hobright=['Yes','No',];

List crusherdata=['Yes','No',];
List underrodata=['Yes','No',];
List shuttersdata=['Yes','No',];
List drainboard=['Left','Right',];
List hobleft=['Yes','No',];
List<String> heighttable=['Counter Top','Wall Cabinets',"Loft","Island","Brunch Table"];
List kitchentype=['Island','Brunch Table',];
List kitchensetup=['Self','Helper',];
List detergent=['Swing out','Under counter sliding pullout bin',];
List areasite=['Individual house','Community villa','Apartment'];
List trashcan=['Swing out','Under counter sliding pullout bin',"Drawer bin"];
List dishwasher=['Fully integrated','Semi Integrated',"Free Standing"];
List cornerunits=['Basic shelves','Magic pullouts',"Lemans conrner"];
List storageunit=['all units with shutters and pullout','Pantry units',"Pocket doors","Rolling shutters"];
List wallcabinet=['With pulldown mechanism','Basic shelves',"Display units for crockery",];
List abovesink=['PDR unit','RO unit',];
List Material=['Laminate','Veneer',"Acrylic","PU finish","Glass shutters","Lacquered glass"];

List handletype=['Knobs','Handles','Profile handle','Dritta handle','Finger groove','PTO'];

List lightings=['Task lights','Aesthectic lights',];

List countertop=['Client scope','Kitser scope',];
List Appliance=['Client scope','Kitser scope',];
List sinkandfaucet=['Client scope','Kitser scope',];
int? valuetrashcan = null;
int? valuedishwasher = null;
int? valuecornerunits = null;
int? valuestorageunit = null;
int? valuewallcabinet = null;
int? valueabovesink = null;
int? valueMaterial = null;
int? valuehandletype = null;
int? valuelightings = null;
int? valuecountertop = null;
int? valueAppliance = null;
int? valuesinkandfaucet = null;
selectedsinkandfaucet(bool selected,int index){
    valuesinkandfaucet =selected ? index : null;
    notifyListeners();
   }
selectedAppliance(bool selected,int index){
    valueAppliance =selected ? index : null;
    notifyListeners();
   }
selectedcounterto(bool selected,int index){
    valuecountertop =selected ? index : null;
    notifyListeners();
   }
selectedMaterial(bool selected,int index){
    valueMaterial =selected ? index : null;
    notifyListeners();
   }
selectedhandletype(bool selected,int index){
    valuehandletype =selected ? index : null;
    notifyListeners();
   }
selectedlightings(bool selected,int index){
    valuelightings =selected ? index : null;
    notifyListeners();
   }
selectedtrashcan(bool selected,int index){
    valuetrashcan =selected ? index : null;
    notifyListeners();
   }
   selecteddishwasher(bool selected,int index){
    valuedishwasher =selected ? index : null;
    notifyListeners();
   }
   selectedcornerunits(bool selected,int index){
    valuecornerunits =selected ? index : null;
    notifyListeners();
   }
   selectedstorageunit(bool selected,int index){
    valuestorageunit =selected ? index : null;
    notifyListeners();
   }
   selectedwallcabinet(bool selected,int index){
    valuewallcabinet =selected ? index : null;
    notifyListeners();
   }
   selectedabovesink(bool selected,int index){
    valueabovesink =selected ? index : null;
    notifyListeners();
   }
selecteddetergent(bool selected,int index){
    valuedetergent =selected ? index : null;
    notifyListeners();
   }
selectedrefrigerator(bool selected,int index){
    valuerefrigerator =selected ? index : null;
    notifyListeners();
   }
selectedmicrochild(bool selected,int index){
    valuemicrochild =selected ? index : null;
    notifyListeners();
   }
   selectedhood(bool selected,int index){
    valuehood =selected ? index : null;
    notifyListeners();
   }
   selectedkitchentype(bool selected,int index){
    valuekitchentype =selected ? index : null;
    notifyListeners();
   }
   selectedmainhob(bool selected,int index){
    valuehob =selected ? index : null;
    notifyListeners();
   }
   selectedkitchensetup(bool selected,int index){
    valuekitchen =selected ? index : null;
    notifyListeners();
   }
   selectedarea(bool selected,int index){
    valuechoose =selected ? index : null;
    notifyListeners();
   }
}
