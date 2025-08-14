import 'package:flutter/material.dart';
import 'package:placementcafe/core/widgets/CustomHeader.dart';
import 'package:placementcafe/core/widgets/CustomTextField.dart';
import 'package:placementcafe/core/widgets/CustomDropdown.dart';
import 'package:provider/provider.dart';
import 'package:placementcafe/core/providers/updateprovider.dart';
import 'package:placementcafe/core/widgets/CustomTextArea.dart';

class ProfileUpdate extends StatefulWidget {
  const ProfileUpdate({super.key});

  @override
  State<ProfileUpdate> createState() => _ProfileUpdateState();
}

class _ProfileUpdateState extends State<ProfileUpdate> {
  final TextEditingController industryController = TextEditingController();
  final TextEditingController taglineController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  final List<String> orgSize = [
    "Select a Size",
    '0-1 employee',
    '2-10 employees',
    '11-50 employees',
    '51-200 employees',
    '200-500 employees',
    '500+ employees'
  ];

  final List<String> orgType = [
    "Select a Type",
    'Public company',
    'Private Company',
    'Self-employed',
    'Government Agency',
    'Sole Proprietorship',
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final spacing = screenWidth * 0.03;
    final provider = Provider.of<UpdateProvider>(context);

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: screenWidth < 400 ? screenWidth * 0.9 : 350,
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomHeader(title: "UPDATE PROFILE"),
                    ...[
                      CustomTextField(
                        label: "Industry",
                        controller: industryController,
                        validator: provider.validateindustry,
                      ),
                      CustomDropdown(
                        label: "Organisation Size",
                        value: provider.orgSize,
                        items: orgSize,
                        validator: provider.validatesize,
                        onChanged: (val) => provider.setOrgSize(val),
                      ),
                      CustomDropdown(
                        label: "Organisation Type",
                        value: provider.orgtype,
                        items: orgType,
                        validator: provider.validatetype,
                        onChanged: (val) => provider.setOrgType(val),
                      ),
                      CustomTextArea(
                        label: "Description",
                        controller: taglineController,
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blueAccent,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            await provider
                                .submitOrgDetails(industryController.text);
                          }
                        },
                        child: const Text("SUBMIT",
                            style: TextStyle(color: Colors.white)),
                      ),
                    ]
                        .map((widget) => Padding(
                              padding:
                                  EdgeInsets.symmetric(vertical: spacing / 2),
                              child: widget,
                            ))
                        .toList(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
