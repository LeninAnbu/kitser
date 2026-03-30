import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:kitser_app/constants/Screens.dart';
import 'package:kitser_app/constants/colors.dart';
import 'package:kitser_app/constants/constantroutes.dart';

class homepage22 extends StatefulWidget {
  const homepage22({super.key});

  @override
  State<homepage22> createState() => _homepage22State();
}

class _homepage22State extends State<homepage22> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        // appBar: AppBar(
        //   title: Text("PROJECT DETAILS"),
        //   centerTitle: true,
        //   automaticallyImplyLeading :false
        // ),
        body: SafeArea(
          child: Container(
            width: Screens.width(context),
            // padding: EdgeInsets.only(
            //   top: Screens.padingHeight(context)*0.01,,
            //   left: Screens.width(context)*0.02
            //   horizontal: ,
            // ),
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
                            "PROJECT DETAILS",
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
                                color: theme.colorScheme.primary
                                    .withOpacity(0.2))),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  child: Text("Mr.Sinivasan",
                                      style: theme.textTheme.bodyMedium!
                                          .copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14)),
                                ),
                                Container(
                                  child: Text("ID : 1103",
                                      style: theme.textTheme.bodyMedium!
                                          .copyWith(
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
                                      style: theme.textTheme.bodyMedium!
                                          .copyWith(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 14)),
                                ),
                                Container(
                                  child: Text("Dt : 28-Nov-2025",
                                      style: theme.textTheme.bodyMedium!
                                          .copyWith(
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
                                color: theme.colorScheme.primary
                                    .withOpacity(0.2))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              child: Text(
                                  "For Kitchen Table Top & Modular Setup",
                                  style: theme.textTheme.bodyMedium!.copyWith(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14)),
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
                    padding: EdgeInsets.symmetric(
                        vertical: Screens.padingHeight(context) * 0.01,
                        horizontal: Screens.width(context) * 0.02),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(30),
                          // topLeft: Radius.circular(30),
                        )),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(),
                          IntrinsicHeight(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              // crossAxisAlignment: ,
                              children: [
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      Get.toNamed(ConstantRoutes.cusinfopage);
                                    });
                                  },
                                  child: Container(
                                    // color:  Colors.amber,
                                    width: Screens.width(context) * 0.20,
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  Screens.width(context) * 0.02,
                                              vertical: Screens.padingHeight(
                                                      context) *
                                                  0.01),
                                          decoration: BoxDecoration(
                                            // color: Colors.amber,
                                            //  color:  theme.colorScheme.primary.withOpacity(0.05),
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                          ),
                                          child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      Screens.width(context) *
                                                          0.02,
                                                  vertical:
                                                      Screens.padingHeight(
                                                              context) *
                                                          0.01),
                                              decoration: BoxDecoration(
                                                color: theme.colorScheme.primary
                                                    .withOpacity(0.06),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                // border: Border.all(color: theme.colorScheme.primary)
                                              ),
                                              child: Image.asset(
                                                "Asset/support.png",
                                                width: Screens.width(context) *
                                                    0.10,
                                                color: kfourth,
                                              )
                                              //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                              ),
                                        ),
                                        // SizedBox(
                                        //   height: Screens.padingHeight(context)*0.01,
                                        // ),
                                        Container(
                                          child: Text("CUST.INFO",
                                              textAlign: TextAlign.center,
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 13,
                                                      color: theme.colorScheme
                                                          .primary)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    Get.toNamed(
                                        ConstantRoutes.designchecklist2);
                                  },
                                  child: Container(
                                    // color: Colors.amber,
                                    width: Screens.width(context) * 0.20,
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  Screens.width(context) * 0.02,
                                              vertical: Screens.padingHeight(
                                                      context) *
                                                  0.01),
                                          decoration: BoxDecoration(
                                            //  color: theme.colorScheme.primary.withOpacity(0.13),
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                          ),
                                          child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      Screens.width(context) *
                                                          0.02,
                                                  vertical:
                                                      Screens.padingHeight(
                                                              context) *
                                                          0.01),
                                              decoration: BoxDecoration(
                                                //  color: ksecondary,
                                                color: theme.colorScheme.primary
                                                    .withOpacity(0.06),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                // border: Border.all(color: theme.colorScheme.primary)
                                              ),
                                              child: Image.asset(
                                                "Asset/document.png",
                                                width: Screens.width(context) *
                                                    0.10,
                                                color: kfourth,
                                              )
                                              //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                              ),
                                        ),
                                        // SizedBox(
                                        //   height: Screens.padingHeight(context)*0.01,
                                        // ),
                                        Container(
                                          child: Text("DESIGN CHECKLIST",
                                              textAlign: TextAlign.center,
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 13,
                                                      color: theme.colorScheme
                                                          .primary)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: (){
                                    setState(() {
                                            Get.toNamed(ConstantRoutes.siteinfopage);
                                          });
                                  },
                                  child: Container(
                                    width: Screens.width(context) * 0.2,
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  Screens.width(context) * 0.02,
                                              vertical:
                                                  Screens.padingHeight(context) *
                                                      0.01),
                                          decoration: BoxDecoration(
                                            //  color: theme.colorScheme.primary.withOpacity(0.13),
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                          ),
                                          child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      Screens.width(context) *
                                                          0.02,
                                                  vertical: Screens.padingHeight(
                                                          context) *
                                                      0.01),
                                              decoration: BoxDecoration(
                                                color: theme.colorScheme.primary
                                                    .withOpacity(0.06),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                // border: Border.all(color: theme.colorScheme.primary)
                                              ),
                                              child: Image.asset(
                                                "Asset/construction-method (1).png",
                                                width:
                                                    Screens.width(context) * 0.10,
                                                color: kfourth,
                                              )
                                              //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                              ),
                                        ),
                                        // SizedBox(
                                        //   height: Screens.padingHeight(context)*0.01,
                                        // ),
                                        Container(
                                          child: Text("SITE.INFO",
                                              textAlign: TextAlign.center,
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 13,
                                                      color: theme
                                                          .colorScheme.primary)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: (){
                                    setState(() {
                                      Get.toNamed(ConstantRoutes.engginfo);
                                    });
                                  },
                                  child: Container(
                                    width: Screens.width(context) * 0.2,
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  Screens.width(context) * 0.02,
                                              vertical:
                                                  Screens.padingHeight(context) *
                                                      0.01),
                                          decoration: BoxDecoration(
                                            //  color: theme.colorScheme.primary.withOpacity(0.13),
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                          ),
                                          child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      Screens.width(context) *
                                                          0.02,
                                                  vertical: Screens.padingHeight(
                                                          context) *
                                                      0.01),
                                              decoration: BoxDecoration(
                                                //  color:ksecondary,
                                                color: theme.colorScheme.primary
                                                    .withOpacity(0.06),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                // border: Border.all(color: theme.colorScheme.primary)
                                              ),
                                              child: Image.asset(
                                                "Asset/engineer.png",
                                                width:
                                                    Screens.width(context) * 0.10,
                                                color: kfourth,
                                              )
                                              //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                              ),
                                        ),
                                        // SizedBox(
                                        //   height: Screens.padingHeight(context)*0.01,
                                        // ),
                                        Container(
                                          child: Text("ENGG.INFO",
                                              textAlign: TextAlign.center,
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 13,
                                                      color: theme
                                                          .colorScheme.primary)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //2nd Row
                          SizedBox(
                            height: Screens.padingHeight(context) * 0.01,
                          ),
                          IntrinsicHeight(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                InkWell(
                                  onTap: (){
                                    setState(() {
                                      Get.toNamed(ConstantRoutes.measurement);
                                    });
                                  },
                                  child: Container(
                                    width: Screens.width(context) * 0.21,
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  Screens.width(context) * 0.02,
                                              vertical:
                                                  Screens.padingHeight(context) *
                                                      0.01),
                                          decoration: BoxDecoration(
                                            //  color: theme.colorScheme.primary.withOpacity(0.13),
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                          ),
                                          child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      Screens.width(context) *
                                                          0.02,
                                                  vertical: Screens.padingHeight(
                                                          context) *
                                                      0.01),
                                              decoration: BoxDecoration(
                                                //  color: ksecondary,
                                                color: theme.colorScheme.primary
                                                    .withOpacity(0.06),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                // border: Border.all(color: theme.colorScheme.primary)
                                              ),
                                              child: Image.asset(
                                                "Asset/project-management.png",
                                                width:
                                                    Screens.width(context) * 0.10,
                                                color: kfourth,
                                              )
                                              //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                              ),
                                        ),
                                        // SizedBox(
                                        //   height: Screens.padingHeight(context)*0.01,
                                        // ),
                                        Container(
                                          child: Text("SITE.MEASURE",
                                              textAlign: TextAlign.center,
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 13,
                                                      color: theme
                                                          .colorScheme.primary)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                InkWell(
                                  onTap: (){
                                    setState(() {
                                      Get.toNamed(ConstantRoutes.drawingpage);
                                    });
                                  },
                                  child: Container(
                                    width: Screens.width(context) * 0.2,
                                    child: Column(
                                      children: [
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  Screens.width(context) * 0.02,
                                              vertical:
                                                  Screens.padingHeight(context) *
                                                      0.01),
                                          decoration: BoxDecoration(
                                            //  color: theme.colorScheme.primary.withOpacity(0.13),
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                          ),
                                          child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      Screens.width(context) *
                                                          0.02,
                                                  vertical: Screens.padingHeight(
                                                          context) *
                                                      0.01),
                                              decoration: BoxDecoration(
                                                //  color: ksecondary,
                                                color: theme.colorScheme.primary
                                                    .withOpacity(0.06),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                // border: Border.all(color: theme.colorScheme.primary)
                                              ),
                                              child: Image.asset(
                                                "Asset/construction.png",
                                                width:
                                                    Screens.width(context) * 0.1,
                                                color: kfourth,
                                              )
                                              //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                              ),
                                        ),
                                        // SizedBox(
                                        //   height: Screens.padingHeight(context)*0.01,
                                        // ),
                                        Container(
                                          child: Text("DRAWINGS",
                                              textAlign: TextAlign.center,
                                              style: theme.textTheme.bodyMedium!
                                                  .copyWith(
                                                      fontWeight: FontWeight.bold,
                                                      fontSize: 13,
                                                      color: theme
                                                          .colorScheme.primary)),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  width: Screens.width(context) * 0.2,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.01),
                                        decoration: BoxDecoration(
                                          //  color: theme.colorScheme.primary.withOpacity(0.13),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                        ),
                                        child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.02,
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary
                                                  .withOpacity(0.06),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              // border: Border.all(color: theme.colorScheme.primary)
                                            ),
                                            child: Image.asset(
                                              "Asset/bill.png",
                                              width:
                                                  Screens.width(context) * 0.1,
                                              color: kfourth,
                                            )
                                            //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                            ),
                                      ),
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context)*0.01,
                                      // ),
                                      Container(
                                        child: Text("BOM",
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: theme
                                                        .colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: Screens.width(context) * 0.2,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.01),
                                        decoration: BoxDecoration(
                                          //  color: theme.colorScheme.primary.withOpacity(0.13),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                        ),
                                        child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.02,
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary
                                                  .withOpacity(0.06),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              // border: Border.all(color: theme.colorScheme.primary)
                                            ),
                                            child: Image.asset(
                                              "Asset/shopping-list.png",
                                              width:
                                                  Screens.width(context) * 0.1,
                                              color: kfourth,
                                            )
                                            //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                            ),
                                      ),
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context)*0.01,
                                      // ),
                                      Container(
                                        child: Text("QUOTES & ORDER",
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: theme
                                                        .colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: Screens.padingHeight(context) * 0.01,
                          ),
                          IntrinsicHeight(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: Screens.width(context) * 0.2,
                                  child: Column(
                                    children: [
                                      InkWell(
                                        onTap: (){
                                          
                                        },
                                        child: Container(
                                          padding: EdgeInsets.symmetric(
                                              horizontal:
                                                  Screens.width(context) * 0.02,
                                              vertical:
                                                  Screens.padingHeight(context) *
                                                      0.01),
                                          decoration: BoxDecoration(
                                            //  color: ksecondary,
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                          ),
                                          child: Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal:
                                                      Screens.width(context) *
                                                          0.02,
                                                  vertical: Screens.padingHeight(
                                                          context) *
                                                      0.01),
                                              decoration: BoxDecoration(
                                                color: theme.colorScheme.primary
                                                    .withOpacity(0.06),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                // border: Border.all(color: theme.colorScheme.primary)
                                              ),
                                              child: Image.asset(
                                                "Asset/visit.png",
                                                width:
                                                    Screens.width(context) * 0.1,
                                                color: kfourth,
                                              )
                                              //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                              ),
                                        ),
                                      ),
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context)*0.01,
                                      // ),
                                      Container(
                                        child: Text("VISIT STATUS",
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: theme
                                                        .colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: Screens.width(context) * 0.2,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.01),
                                        decoration: BoxDecoration(
                                          //  color: theme.colorScheme.primary.withOpacity(0.13),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                        ),
                                        child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.02,
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary
                                                  .withOpacity(0.06),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              // border: Border.all(color: theme.colorScheme.primary)
                                            ),
                                            child: Image.asset(
                                              "Asset/manual.png",
                                              width:
                                                  Screens.width(context) * 0.1,
                                              color: kfourth,
                                            )
                                            //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                            ),
                                      ),
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context)*0.01,
                                      // ),
                                      Container(
                                        child: Text("EPG",
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: theme
                                                        .colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: Screens.width(context) * 0.2,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.01),
                                        decoration: BoxDecoration(
                                          //  color: theme.colorScheme.primary.withOpacity(0.13),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                        ),
                                        child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.02,
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary
                                                  .withOpacity(0.06),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              // border: Border.all(color: theme.colorScheme.primary)
                                            ),
                                            child: Image.asset(
                                              "Asset/activity.png",
                                              width:
                                                  Screens.width(context) * 0.1,
                                              color: kfourth,
                                            )
                                            //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                            ),
                                      ),
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context)*0.01,
                                      // ),
                                      Container(
                                        child: Text("ACTIVITIES",
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: theme
                                                        .colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  width: Screens.width(context) * 0.2,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.01),
                                        decoration: BoxDecoration(
                                          //  color: theme.colorScheme.primary.withOpacity(0.13),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                        ),
                                        child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.02,
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary
                                                  .withOpacity(0.06),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              // border: Border.all(color: theme.colorScheme.primary)
                                            ),
                                            child: Image.asset(
                                              "Asset/value-chain.png",
                                              width:
                                                  Screens.width(context) * 0.1,
                                              color: kfourth,
                                            )
                                            //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                            ),
                                      ),
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context)*0.01,
                                      // ),
                                      Container(
                                        child: Text("SUPPLY & TRACK",
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: theme
                                                        .colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Row(
                          //    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //   children: [

                          //   ],
                          // ),
                          // SizedBox(
                          //   height: Screens.padingHeight(context)*0.01,

                          // ),
                          IntrinsicHeight(
                            child: Row(
                              //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: Screens.width(context) * 0.2,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.01),
                                        decoration: BoxDecoration(
                                          //  color: theme.colorScheme.primary.withOpacity(0.13),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                        ),
                                        child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.02,
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary
                                                  .withOpacity(0.06),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              // border: Border.all(color: theme.colorScheme.primary)
                                            ),
                                            child: Image.asset(
                                              "Asset/download-file.png",
                                              width:
                                                  Screens.width(context) * 0.1,
                                              color: kfourth,
                                            )
                                            //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                            ),
                                      ),
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context)*0.01,
                                      // ),
                                      Container(
                                        child: Text("INSTALLING",
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: theme
                                                        .colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: Screens.width(context) * 0.05,
                                ),
                                Container(
                                  width: Screens.width(context) * 0.2,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.01),
                                        decoration: BoxDecoration(
                                          //  color: theme.colorScheme.primary.withOpacity(0.13),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                        ),
                                        child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.02,
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary
                                                  .withOpacity(0.06),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              // border: Border.all(color: theme.colorScheme.primary)
                                            ),
                                            child: Image.asset(
                                              "Asset/handover.png",
                                              width:
                                                  Screens.width(context) * 0.1,
                                              color: kfourth,
                                            )
                                            //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                            ),
                                      ),
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context)*0.01,
                                      // ),
                                      Container(
                                        child: Text("HANDOVER CHECKLIST",
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: theme
                                                        .colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: Screens.width(context) * 0.05,
                                ),
                                Container(
                                  width: Screens.width(context) * 0.2,
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal:
                                                Screens.width(context) * 0.02,
                                            vertical:
                                                Screens.padingHeight(context) *
                                                    0.01),
                                        decoration: BoxDecoration(
                                          //  color: theme.colorScheme.primary.withOpacity(0.13),
                                          borderRadius:
                                              BorderRadius.circular(5),
                                          // border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2))
                                        ),
                                        child: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal:
                                                    Screens.width(context) *
                                                        0.02,
                                                vertical: Screens.padingHeight(
                                                        context) *
                                                    0.01),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary
                                                  .withOpacity(0.06),
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              // border: Border.all(color: theme.colorScheme.primary)
                                            ),
                                            child: Image.asset(
                                              "Asset/tiles.png",
                                              width:
                                                  Screens.width(context) * 0.1,
                                              color: kfourth,
                                            )
                                            //  Icon(Icons.person,size: 30,color:theme.colorScheme.primary ,),
                                            ),
                                      ),
                                      // SizedBox(
                                      //   height: Screens.padingHeight(context)*0.01,
                                      // ),
                                      Container(
                                        child: Text("TILES & STONE",
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium!
                                                .copyWith(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 13,
                                                    color: theme
                                                        .colorScheme.primary)),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ));
  }
}
