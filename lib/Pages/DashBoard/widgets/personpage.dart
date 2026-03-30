
import 'package:flutter/material.dart';
import 'package:kitser_app/constants/Screens.dart';

class personpage extends StatefulWidget {
  const personpage({super.key});

  @override
  State<personpage> createState() => _personpageState();
}

class _personpageState extends State<personpage> {
  @override
  Widget build(BuildContext context) {
      final theme=Theme.of(context);
    return SafeArea(
      child: Container(
        padding: EdgeInsets.only(
          left: Screens.width(context)*0.02,
          right: Screens.width(context)*0.02,
          top:Screens.padingHeight(context)*0.02
        ),
        width: Screens.width(context),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: Screens.padingHeight(context)*0.01,
              ),
              Container(
                child: Text("My Profile",
                style: theme.textTheme.bodyText1!.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                ),
                )),
                 SizedBox(
                height: Screens.padingHeight(context)*0.02,
              ),
              Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(10))
                ),
                child: ListTile(
                  leading:  CircleAvatar(
                    radius: 37,
                   backgroundImage:AssetImage("Asset/kitsersplash.png",)
                  
                  ),
                   title:  Text(
                    'Kitser',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  subtitle: Text("Kitser@gmail.com"),
                ),
                
              ),
              SizedBox(
                height: Screens.padingHeight(context)*0.01,
              ),
              Container(
                alignment: Alignment.topLeft,
                child: Text("Account",style: theme.textTheme.bodyText1!.copyWith(
                  color: Colors.grey,
                  fontSize: 16
                ),),
              ),
              SizedBox(
                height: Screens.padingHeight(context)*0.01,
              ),
                 Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
            ),
                ),
                child: ListTile(
                  leading: Icon(Icons.person,color: Colors.black,),
                   title:  Text(
                    'Profile',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  
                ),
                
              ),
          
          
               SizedBox(
                height: Screens.padingHeight(context)*0.002,
              ),
                 Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          // borderRadius: BorderRadius.only(
          //   bottomLeft: Radius.circular(10),
          //   bottomRight: Radius.circular(10),
          //   ),
                ),
                child: ListTile(
                  leading: Icon(Icons.calendar_month,color: Colors.black,),
                   title:  Text(
                    'Availability',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  
                ),
                
              ),
               SizedBox(
                height: Screens.padingHeight(context)*0.002,
              ),
                 Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          // bor
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
            ),
                ),
                child: ListTile(
                  leading: Icon(Icons.wallet_rounded,color: Colors.black,),
                   title:  Text(
                    'Billings & Earnings',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  
                ),
                
              ),
                 SizedBox(
                height: Screens.padingHeight(context)*0.01,
              ),
              Container(
                alignment: Alignment.topLeft,
                child: Text("Settings & Preferences",style: theme.textTheme.bodyText1!.copyWith(
                  color: Colors.grey,
                  fontSize: 16
                ),),
              ),
           SizedBox(
                height: Screens.padingHeight(context)*0.01,
              ),
                 Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
            ),
                ),
                child: ListTile(
                  leading: Icon(Icons.notifications,color: Colors.black,),
                   title:  Text(
                    'Notifications',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  
                ),
                
              ),
                 SizedBox(
                height: Screens.padingHeight(context)*0.002,
              ),
                 Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          // borderRadius: BorderRadius.only(
          //   bottomLeft: Radius.circular(10),
          //   bottomRight: Radius.circular(10),
          //   ),
                ),
                child: ListTile(
                  leading: Icon(Icons.language,color: Colors.black,),
                   title:  Text(
                    'Language',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  
                ),
                
              ),
              SizedBox(
                height: Screens.padingHeight(context)*0.002,
              ),
               Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          // borderRadius: BorderRadius.only(
          //   bottomLeft: Radius.circular(10),
          //   bottomRight: Radius.circular(10),
          //   ),
                ),
                child: ListTile(
                  leading: Icon(Icons.security,color: Colors.black,),
                   title:  Text(
                    'Security',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  
                ),
                
              ),
          
               SizedBox(
                height: Screens.padingHeight(context)*0.002,
              ),
                 Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          // bor
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(10),
            bottomRight: Radius.circular(10),
            ),
                ),
                child: ListTile(
                  leading: Icon(Icons.dark_mode_outlined,color: Colors.black,),
                   title:  Text(
                    'Dark Mode',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  
                ),
                
              ),


               SizedBox(
                height: Screens.padingHeight(context)*0.01,
              ),
              Container(
                alignment: Alignment.topLeft,
                child: Text("Support",style: theme.textTheme.bodyText1!.copyWith(
                  color: Colors.grey,
                  fontSize: 16
                ),),
              ),

              SizedBox(
                height: Screens.padingHeight(context)*0.01,
              ),
                 Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
            Radius.circular(10),
            ),
                ),
                child: ListTile(
                  leading: Icon(Icons.help_outline,color: Colors.black,),
                   title:  Text(
                    'Help center',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  
                ),
                
              ),
               SizedBox(
                height: Screens.padingHeight(context)*0.01,
              ),
                 Container(
                // height: 50,
                
                decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
            Radius.circular(10),
            ),
                ),
                child: ListTile(
                  leading: Icon(Icons.report_gmailerrorred,color: Colors.black,),
                   title:  Text(
                    'Report a bug',
                   
                  ),
                  titleTextStyle: theme.textTheme.bodyText1!.copyWith(
                    fontWeight: FontWeight.bold
                  ),
                  trailing: Icon(Icons.chevron_right_outlined,color: Colors.black,),
                  
                ),
                
              ),
              SizedBox(
                height: Screens.padingHeight(context)*0.01,
              ),
          ],),
        )
      ),
    );
  }
}