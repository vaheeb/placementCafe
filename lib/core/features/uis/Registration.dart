import 'package:flutter/material.dart';
import 'package:placementcafe/core/providers/registrationprovider.dart';
import 'package:placementcafe/core/widgets/CustomTextField.dart';
import 'package:placementcafe/core/widgets/CustomHeader.dart';
import 'package:provider/provider.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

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
            child: Consumer<Registrationprovider>(
              builder: (context, provider, child) {
                return Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ...[
                        CustomHeader(title: "Registration"),
                        CustomTextField(
                          label: "First Name",
                          controller: provider.firstNameController,
                          validator: provider.validateFirstName,
                        ),
                        CustomTextField(
                          label: "Last Name",
                          controller: provider.lastNameController,
                        ),
                        CustomTextField(
                          label: "Email",
                          controller: provider.emailController,
                          validator: provider.validateEmail,
                        ),
                        CustomTextField(
                          label: "Phone Number",
                          controller: provider.phoneController,
                          validator: provider.validatePhone,
                        ),
                        CustomTextField(
                          label: "Password",
                          controller: provider.passwordController,
                          obscureText: true,
                          validator: provider.validatePassword,
                        ),
                        CustomTextField(
                          label: "Confirm Password",
                          controller: provider.confirmPasswordController,
                          obscureText: true,
                          validator: provider.validateConfirmPassword,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              provider.registerUser(context);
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
