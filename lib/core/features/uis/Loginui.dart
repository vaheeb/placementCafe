import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:placementcafe/core/widgets/CustomHeader.dart';
import 'package:placementcafe/core/widgets/CustomTextField.dart';
import 'package:placementcafe/core/providers/loginprovider.dart';

class Loginui extends StatelessWidget {
  const Loginui({super.key});

  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LoginProvider>(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final spacing = screenWidth * 0.03;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: screenWidth < 400 ? screenWidth * 0.9 : 350,
            ),
            child: Form(
              key: loginProvider.formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Custom header title.

                  CustomHeader(title: "LOGIN"),

                  // Custom textfield 1 "EMAIL".

                  CustomTextField(
                    label: "Email",
                    controller: loginProvider.emailController,
                    validator: loginProvider.validateEmail,
                  ),

                  // Custom textfield 2 "PASSWORD".

                  CustomTextField(
                    label: "Password",
                    controller: loginProvider.passwordController,
                    obscureText: true,
                    validator: loginProvider.validatePassword,
                  ),

                  //Button for "forgot password".

                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      elevation: 0,
                    ),
                    child: const Text(
                      "Forgot Password?",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),

                  //Button for "submitting the form".

                  ElevatedButton(
                    onPressed: () async {
                      if (loginProvider.formKey.currentState!.validate()) {
                        await loginProvider.loginUser(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                    ),
                    child: Text("Submit"),
                  ),

                  //Button for "signing in with google".

                  FloatingActionButton.extended(
                    onPressed: () {},
                    backgroundColor: const Color.fromARGB(0, 255, 255, 255),
                    elevation: 0,
                    icon: Image.asset(
                      'assets/google4.png',
                      height: 20,
                    ),
                    label: const Text(
                      "Continue with Google",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ]
                    .map((widget) => Padding(
                          padding: EdgeInsets.symmetric(vertical: spacing / 2),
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
