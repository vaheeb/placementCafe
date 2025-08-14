import 'package:flutter/material.dart';
import 'package:placementcafe/core/providers/registerorganizationprovider.dart';
import 'package:placementcafe/core/widgets/CustomHeader.dart';
import 'package:placementcafe/core/widgets/CustomTextField.dart';
import 'package:provider/provider.dart';
import 'package:placementcafe/core/widgets/CustomDropDown.dart';

class RegisterOrganization extends StatefulWidget {
  const RegisterOrganization({super.key});

  @override
  State<RegisterOrganization> createState() => _RegisterOrganization();
}

class _RegisterOrganization extends State<RegisterOrganization> {
  final _formkey = GlobalKey<FormState>();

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
            child: Consumer<Registerorganizationprovider>(
              builder: (context, provider, child) {
                return Form(
                  key: _formkey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomHeader(title: "Let's get you registered"),

                      // Use .map for consistent spacing and layout
                      ...[
                        CustomTextField(
                          label: "Name",
                          controller: provider.namecontroller,
                          validator: provider.validateName,
                        ),
                        CustomTextField(
                          label: "Email",
                          controller: provider.emailcontroller,
                          validator: provider.validateEmail,
                        ),
                        CustomTextField(
                          label: "Website",
                          controller: provider.websitecontroller,
                          validator: provider.validateWebsite,
                        ),
                        CustomDropdown(
                          label: 'Organization',
                          value: provider.Organization,
                          items: Organisation,
                          validator: provider.validateOrganization,
                          onChanged: (val) => provider.setOrgansation(val),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (_formkey.currentState!.validate()) {
                              provider.registerProvider(context);
                            }
                          },
                          child: const Text("SUBMIT"),
                        ),
                      ].map((widget) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: widget,
                          )),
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
