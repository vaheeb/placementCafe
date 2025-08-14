//add education page

import 'package:flutter/material.dart';
import 'package:placementcafe/core/providers/addeducationprovider.dart';
import 'package:placementcafe/core/widgets/CustomDropDown.dart';
import 'package:placementcafe/core/widgets/CustomHeader.dart';
import 'package:placementcafe/core/widgets/CustomTextField.dart';
import 'package:provider/provider.dart';

class AddEducation extends StatefulWidget {
  final Map<String, dynamic>? existingEducation;

  const AddEducation({required this.existingEducation});

  @override
  State<AddEducation> createState() => _AddEducationState();
}

class _AddEducationState extends State<AddEducation> {
  final _formkey = GlobalKey<FormState>();
  @override
  void initState() {
    super.initState();

    final provider = Provider.of<AddEducationProvider>(context, listen: false);
    provider.specializationcontroller.text =
        widget.existingEducation?['specialization'] ?? '';
    provider.educationcontroller.text =
        widget.existingEducation?['instituteName'] ?? '';
    provider.coursecontroller.text =
        widget.existingEducation?['courseTitle'] ?? '';
    provider.startyearcontroller.text =
        widget.existingEducation?['startYear']?.toString() ?? '';
    provider.endyearcontroller.text =
        widget.existingEducation?['endYear']?.toString() ?? '';
    provider.markcontroller.text = widget.existingEducation?['Mark'] ?? '';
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
            child: Consumer<AddEducationProvider>(
              builder: (context, provider, child) {
                return Form(
                  key: _formkey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ...[
                        CustomHeader(title: "Add Education"),
                        CustomDropdown(
                          label: "Education",
                          value: provider.Education,
                          items: Education,
                          validator: provider.validateEducation,
                          onChanged: (val) => provider.setEducation(val),
                        ),
                        CustomTextField(
                          label: "University/Institute",
                          controller: provider.educationcontroller,
                          validator: provider.validateUniversityOrInstitute,
                        ),
                        CustomTextField(
                          label: "Course",
                          controller: provider.coursecontroller,
                          validator: provider.validateCourse,
                        ),
                        CustomTextField(
                          label: "Specialization",
                          controller: provider.specializationcontroller,
                          validator: provider.validateSpecialization,
                        ),
                        CustomDropdown(
                          label: "Course Type",
                          value: provider.CourseType,
                          items: CourseType,
                          validator: provider.validateCourseType,
                          onChanged: (val) => provider.setCourseType(val),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: CustomTextField(
                                label: "Start Year(YYYY)",
                                controller: provider.startyearcontroller,
                                validator: provider.validateStartYear,
                              ),
                              //),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: CustomTextField(
                                label: "End Year(YYYY)",
                                controller: provider.endyearcontroller,
                                validator: provider.validateEndYear,
                              ),
                            ),
                          ],
                        ),
                        CustomTextField(
                          label: "Mark",
                          controller: provider.markcontroller,
                          validator: provider.validateMark,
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
                                    provider.educationProvider(context);
                                  }
                                },
                                child: const Text("SUBMIT"),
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
              },
            ),
          ),
        ),
      ),
    );
  }
}
