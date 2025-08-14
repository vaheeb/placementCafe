import 'package:flutter/material.dart';
import 'package:placementcafe/core/widgets/CustomDropdown.dart';
import 'package:placementcafe/core/widgets/CustomHeader.dart';
import 'package:placementcafe/core/widgets/CustomTextField.dart';
import 'package:placementcafe/core/widgets/CustomTextArea.dart';
import 'package:provider/provider.dart';
import 'package:placementcafe/core/providers/jobpostprovider.dart';

class Jobpost extends StatefulWidget {
  const Jobpost({super.key});

  @override
  State<Jobpost> createState() => _JobpostState();
}

class _JobpostState extends State<Jobpost> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController jobtitlecontroller = TextEditingController();
  final TextEditingController companyname = TextEditingController();
  final TextEditingController location = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController description = TextEditingController();
  final TextEditingController min = TextEditingController();
  final TextEditingController max = TextEditingController();

  final List<String> postType = [
    "Select a PostType",
    "Full time",
    "Part time",
    "Internship",
    "Contract",
    "Other",
  ];

  final List<String> postMode = [
    "Select a Post Mode",
    "On Site",
    "Remote",
    "Hybrid",
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final provider = Provider.of<Jobpostprovider>(context);

    final List<Widget> formFields = [
      CustomHeader(title: "JOBPOST"),
      CustomTextField(
        label: "job title",
        controller: jobtitlecontroller,
        validator: (value) => provider.validateCharacters(value ?? ""),
      ),
      CustomDropdown(
        label: "type",
        value: provider.postType,
        items: postType,
        validator: provider.validateposttype,
        onChanged: (value) => provider.setpostType(value),
      ),
      CustomDropdown(
        label: "mode",
        value: provider.postMode,
        items: postMode,
        validator: provider.validatepostMode,
        onChanged: (value) => provider.setpostMode(value),
      ),
      CustomTextField(
        label: "company name",
        controller: companyname,
        validator: (value) => provider.validateCompanyName(value ?? ""),
      ),
      CustomTextField(
        label: "location",
        controller: location,
        validator: (value) => provider.validateLocation(value ?? ""),
      ),
      Row(
        children: [
          Expanded(
            child: CustomTextField(
              label: "min",
              controller: min,
              validator: (value) => provider.validateMin(value ?? ""),
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: CustomTextField(
              label: "max",
              controller: max,
              validator: (value) => provider.validateMax(value ?? ""),
            ),
          ),
        ],
      ),
      CustomTextField(
        label: "email",
        controller: email,
        validator: (value) => provider.validateEmail(value ?? ""),
      ),
      CustomTextArea(
        label: "description",
        controller: description,
      ),
      ElevatedButton(
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            bool success = await provider.submitJobPost(
              title: jobtitlecontroller.text.trim(),
              companyName: companyname.text.trim(),
              location: location.text.trim(),
              email: email.text.trim(),
              minSalary: min.text.trim(),
              maxSalary: max.text.trim(),
            );

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  success
                      ? "Job post submitted successfully!"
                      : "Failed to submit job post.",
                ),
                backgroundColor: success ? Colors.green : Colors.red,
              ),
            );

            if (success) {
              _formKey.currentState!.reset();
              provider.setpostType("Select a PostType");
              provider.setpostMode("Select a Post Mode");
              jobtitlecontroller.clear();
              companyname.clear();
              location.clear();
              email.clear();
              description.clear();
              min.clear();
              max.clear();
            }
          }
        },
        child: Text("Submit"),
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: screenWidth < 400 ? screenWidth * 0.9 : 350,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: formFields
                    .map((widget) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: widget,
                        ))
                    .toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
