import 'package:flutter/material.dart';
import 'package:placementcafe/core/features/uis/CompanyProfile.dart';
import 'package:placementcafe/core/features/uis/JobProfile.dart';
import 'package:placementcafe/core/features/uis/ProfilePage.dart';
import 'package:placementcafe/core/features/uis/Registration.dart';
import 'package:placementcafe/core/features/uis/Screen2.dart';
import 'package:placementcafe/core/providers/profilePageProvider.dart';
import 'package:placementcafe/core/providers/screen2provider.dart';
import 'package:placementcafe/core/providers/registrationprovider.dart';
import 'package:placementcafe/core/features/uis/RegisterOrganization.dart';
import 'package:placementcafe/core/providers/registerorganizationprovider.dart';
import 'package:placementcafe/core/features/uis/AddEducation.dart';
import 'package:placementcafe/core/providers/addeducationprovider.dart';
import 'package:placementcafe/core/features/uis/AddSkills.dart';

import 'package:placementcafe/core/providers/addskillsprovider.dart';
import 'package:placementcafe/core/features/uis/loginui.dart';
import 'package:placementcafe/core/providers/loginprovider.dart';
import 'package:placementcafe/core/features/uis/profileupdate.dart';
import 'package:placementcafe/core/providers/updateprovider.dart';
import 'package:placementcafe/core/features/uis/jobpost.dart';
import 'package:placementcafe/core/providers/jobpostprovider.dart';
import 'package:placementcafe/core/features/uis/addproject.dart';
import 'package:placementcafe/core/providers/addprojectprovider.dart';
import 'package:provider/provider.dart';
import 'package:placementcafe/core/providers/addemploymentprovider.dart';
import 'package:placementcafe/core/providers/addlanguageprovider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => Registrationprovider()),
      ChangeNotifierProvider(
          create: (context) => Registerorganizationprovider()),
      ChangeNotifierProvider(create: (context) => AddEducationProvider()),
      ChangeNotifierProvider(create: (context) => Addskillsprovider()),
      ChangeNotifierProvider(create: (context) => LoginProvider()),
      ChangeNotifierProvider(create: (context) => UpdateProvider()),
      ChangeNotifierProvider(create: (context) => Jobpostprovider()),
      ChangeNotifierProvider(create: (context) => AddProjectProvider()),
      ChangeNotifierProvider(create: (context) => Screen2provider()),
      ChangeNotifierProvider(create: (context) => Profilepageprovider()),
      ChangeNotifierProvider(create: (context) => AddEmploymentProvider()),
      ChangeNotifierProvider(create: (context) => Addlanguageprovider()),
    ],
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Screen2(),
      debugShowCheckedModeBanner: false,
    );
  }
}
