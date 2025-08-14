import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:placementcafe/core/widgets/CustomDropdown.dart';
import 'package:placementcafe/core/widgets/CustomHeader.dart';
import 'package:placementcafe/core/widgets/CustomTextField.dart';
import 'package:placementcafe/core/widgets/CustomTextArea.dart';
import 'package:placementcafe/core/providers/addprojectprovider.dart';

class AddProject extends StatelessWidget {
  const AddProject({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AddProjectProvider>(context);
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: screenWidth < 400 ? screenWidth * 0.9 : 350,
            ),
            child: Form(
              key: provider.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomHeader(title: "ADD PROJECT"),
                  ...[
                    // PROJECT NAME

                    CustomTextField(
                        label: "Project name",
                        controller: provider.projectName,
                        validator: provider.validateProjectName),

                    //client name
                    CustomTextField(
                        label: "Client name",
                        controller: provider.clientName,
                        validator: provider.validateClientName),

                    Text(
                      "Project Status",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile<String>(
                            title: Text("Finished",
                                style: TextStyle(color: Colors.white)),
                            value: 'Finished',
                            groupValue: provider.projectStatus,
                            onChanged: (value) {
                              provider.setProjectStatus(value!);
                            },
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<String>(
                            title: Text("In Progress",
                                style: TextStyle(color: Colors.white)),
                            value: 'In Progress',
                            groupValue: provider.projectStatus,
                            onChanged: (value) {
                              provider.setProjectStatus(value!);
                            },
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          // START DATE

                          child: CustomTextField(
                              label: "Start (YYYY)",
                              controller: provider.start,
                              validator: provider.validatestart),
                        ),
                        Expanded(
                          // END DATE

                          child: CustomTextField(
                            label: "End (YYYY)",
                            controller: provider.end,
                            validator: provider.validateend,
                          ),
                        ),
                      ],
                    ),

                    // DESCRIPTION

                    CustomTextArea(
                      label: "Description",
                      controller: provider.description,
                    ),

                    //TEAM SIZE

                    CustomDropdown(
                      label: "Team Size",
                      value: provider.teamSize,
                      items: provider.teamSizeOptions,
                      validator: provider.validateteamSizeOptions,
                      onChanged: (value) {
                        provider.setTeamSize(value!);
                      },
                    ),

                    //ROLE

                    CustomTextField(
                      label: "Role",
                      controller: provider.Role,
                      validator: provider.validateRole,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            'Cancel',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            if (provider.formKey.currentState!.validate()) {
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (_) => Center(
                                  child: CircularProgressIndicator(),
                                ),
                              );

                              final success = await provider.submitProject();

                              Navigator.pop(context);

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(success
                                      ? 'Project Submitted Successfully!'
                                      : 'Submission Failed!'),
                                  backgroundColor:
                                      success ? Colors.green : Colors.red,
                                ),
                              );

                              if (success) {
                                Navigator.pop(context);
                              }
                            }
                          },
                          child: Text('Save'),
                        ),
                      ],
                    ),
                  ].map((widget) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: widget,
                      ))
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
