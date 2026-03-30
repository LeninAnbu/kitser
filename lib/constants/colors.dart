

import 'package:flutter/material.dart';
import 'package:kitser_app/constants/customTheme.dart';

const kprimarylightccolor=Color(0xff425B74);

const ksecondary=Color(0xffddfcf5);

const kthird=Color(0xff00a6a8);
const kfourth=Color(0xff091f74);
const kfifth=Color(0xffF7BA8D);
const ksixth=Color(0xffFDE9CE);


ThemeData lightmode =ThemeData(
  brightness: Brightness.light,
  useMaterial3: false,
  colorScheme: ColorScheme.light(
    background: Colors.white,
    primary: Color(0xff425B74),
    secondary: Color(0xffB1B1B1),
    
  ),
  extensions: <ThemeExtension<dynamic>>[
    CustomTheme(
      customColor1: Color(0xffF7BA8D), 
      customColor2: Color(0xffFCEED3),
    ),
  ]
);

ThemeData darkmode =ThemeData(
  brightness: Brightness.dark,
  useMaterial3: false,
  colorScheme: ColorScheme.dark(
    background: Color(0xff425B74),
    primary:Color(0xffB1B1B1) ,
    secondary: Colors.white,
    
  ),
  extensions: <ThemeExtension<dynamic>>[
    CustomTheme(
      customColor1: Color(0xffF7BA8D), 
      customColor2: Color(0xffFCEED3),
    ),
  ]
);



//old theme

// ThemeData lightmode =ThemeData(
//   brightness: Brightness.light,
//   useMaterial3: false,
//   colorScheme: ColorScheme.light(
//     background: Colors.white,
//     primary: Color(0xff425B74),
//     secondary: Color(0xffB1B1B1),
    
//   )
// );

// ThemeData darkmode =ThemeData(
//   brightness: Brightness.dark,
//   useMaterial3: false,
//   colorScheme: ColorScheme.dark(
//     background: Color(0xff425B74),
//     primary:Color(0xffB1B1B1) ,
//     secondary: Colors.white,
    
//   )
// );