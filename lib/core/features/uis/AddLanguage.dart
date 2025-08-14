import 'package:flutter/material.dart';
import 'package:placementcafe/core/providers/addlanguageprovider.dart';
import 'package:placementcafe/core/widgets/CustomDropdown.dart';
import 'package:placementcafe/core/widgets/CustomTextField.dart';
import 'package:placementcafe/core/widgets/CustomeHeader.dart';
import 'package:provider/provider.dart';

class AddLanguage extends StatefulWidget {
  const AddLanguage({super.key});

  @override
  State<AddLanguage> createState() => _AddLanguageState();
}

class _AddLanguageState extends State<AddLanguage> {
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    Provider.of<Addlanguageprovider>(context, listen: false)
        .disposeControllers();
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
            child: Consumer<Addlanguageprovider>(
              builder: (context, provider, child) {
                return Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const CustomHeader(title: "Add Language"),
                      ...provider.languageList.asMap().entries.map((entry) {
                        int index = entry.key;
                        var lang = entry.value;
                        return Column(
                          children: [
                            ...[
                              CustomTextField(
                                label: "Language",
                                controller: lang.languageController,
                                validator: (val) => lang.validateLanguage(),
                              ),
                              CustomDropdown(
                                label: "Proficiency",
                                value: lang.proficiency,
                                items: Proficiency,
                                validator: (val) => lang.validateProficiency(),
                                onChanged: (val) =>
                                    provider.updateProficiency(index, val!),
                              ),
                              const SizedBox(height: 8),
                            ].map(
                              (widget) => Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8.0),
                                child: widget,
                              ),
                            ),
                          ],
                        );
                      }),
                      Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: Padding(
                              padding:
                                  EdgeInsets.only(right: screenWidth * 0.05),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  minimumSize: Size(screenWidth * 0.35, 36),
                                ),
                                onPressed: () {
                                  if (_formKey.currentState!.validate()) {
                                    provider.addLanguageField();
                                  }
                                },
                                child: const Text("ADD LANGUAGE"),
                              ),
                            ),
                          ),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                minimumSize: Size(screenWidth * 0.3, 36),
                              ),
                              onPressed: () {
                                if (_formKey.currentState!.validate() &&
                                    provider.validateAll()) {
                                  provider.languageProvider(context);
                                }
                              },
                              child: const Text("SAVE"),
                            ),
                          ),
                        ],
                      ),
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
