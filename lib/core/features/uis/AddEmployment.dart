import 'package:flutter/material.dart';
import 'package:placementcafe/core/providers/addemploymentprovider.dart';
import 'package:placementcafe/core/widgets/CustomDropDown.dart';
import 'package:placementcafe/core/widgets/CustomTextArea.dart';

import 'package:placementcafe/core/widgets/CustomTextField.dart';
import 'package:placementcafe/core/widgets/CustomeHeader.dart';
import 'package:provider/provider.dart';

class AddEmployment extends StatefulWidget {
  final Map<String, dynamic>? existingEmployment;

  const AddEmployment({required this.existingEmployment});

  @override
  State<AddEmployment> createState() => _AddEmploymentState();
}

class _AddEmploymentState extends State<AddEmployment> {
  final _formkey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    final provider = Provider.of<AddEmploymentProvider>(context, listen: false);
    provider.orgnamecontroller.text =
        widget.existingEmployment?['organizationName'] ?? '';
    provider.designationcontroller.text =
        widget.existingEmployment?['designationTitle'] ?? '';
    provider.startmonthcontroller.text =
        widget.existingEmployment?['startMonth']?.toString() ?? '';
    provider.endmonthcontroller.text =
        widget.existingEmployment?['endMonth']?.toString() ?? '';
    provider.startyearcontroller.text =
        widget.existingEmployment?['startYear']?.toString() ?? '';
    provider.endyearcontroller.text =
        widget.existingEmployment?['endYear']?.toString() ?? '';
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: screenWidth < 350 ? screenWidth * 0.9 : 300,
            ),
            child: Consumer<AddEmploymentProvider>(
                builder: (context, provider, child) {
              return Form(
                key: _formkey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ...[
                      CustomHeader(title: "Add Employment"),
                      CustomTextField(
                          label: "Org Name",
                          controller: provider.orgnamecontroller,
                          validator: provider.validateOrgName),
                      CustomTextField(
                          label: "Designation",
                          controller: provider.designationcontroller,
                          validator: provider.validateDesignation),
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              label: "Start Year(YYYY)",
                              controller: provider.startyearcontroller,
                              validator: provider.validateStartYear,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: CustomTextField(
                                label: "Month(MM)",
                                controller: provider.startmonthcontroller,
                                validator: provider.validateStartMonth),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                                label: "End Year(YYYY)",
                                controller: provider.endyearcontroller,
                                validator: provider.validateEndYear),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: CustomTextField(
                                label: "Month(MM)",
                                controller: provider.endmonthcontroller,
                                validator: provider.validateEndMonth),
                          ),
                        ],
                      ),
                      CustomDropdown(
                        label: "Work Type",
                        value: provider.WorkType,
                        items: WorkType,
                        validator: provider.validateWorkType,
                        onChanged: (Val) => provider.setWorkType(Val),
                      ),
                      CustomDropdown(
                        label: "Work Mode",
                        value: provider.WorkMode,
                        items: WorkMode,
                        validator: provider.validatWorkMode,
                        onChanged: (Val) => provider.setWorkMode(Val),
                      ),
                      CustomTextArea(
                        label: "Job Description",
                        controller: provider.jobdescriptioncontroller,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding:
                                  EdgeInsets.only(right: screenWidth * 0.05),
                              child: TextButton(
                                onPressed: () {
                                  provider.clearFields();
                                },
                                style: TextButton.styleFrom(
                                  textStyle: TextStyle(fontSize: 13),
                                ),
                                child: const Text("CANCEL"),
                              ),
                            ),
                          ),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formkey.currentState!.validate()) {
                                  provider.employmentProvider(context);
                                }
                              },
                              child: const Text("SAVE"),
                            ),
                          ),
                        ],
                      ),
                    ].map((widget) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: widget,
                        ))
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
