import 'dart:math';

import 'package:flutter/material.dart';
import 'package:placementcafe/core/features/uis/AddEducation.dart';
import 'package:placementcafe/core/features/uis/AddEmployment.dart';
import 'package:placementcafe/core/features/uis/AddLanguage.dart';
import 'package:placementcafe/core/features/uis/AddSkills.dart';
import 'package:placementcafe/core/providers/profilePageProvider.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _locationController = TextEditingController();
  final _nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<Profilepageprovider>(context, listen: false);
    provider.fetchProfileData().then((_) {
      _phoneController.text = provider.phoneNumber;
      _emailController.text = provider.email;
      _locationController.text = provider.location;
      _nameController.text = provider.fullName;
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Profilepageprovider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
        backgroundColor: Colors.brown,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.notification_add))
        ],
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        width: 270,
      ),
      backgroundColor: Colors.teal,
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Profile card
            Container(
              padding: const EdgeInsets.all(12.0),
              decoration: BoxDecoration(
                color: Colors.brown.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.brown, width: 1),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.brown, width: 2),
                    ),
                    child: const CircleAvatar(
                      backgroundImage: AssetImage('assets/profile-icon-9.png'),
                      radius: 40,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: provider.isEditing
                        ? TextField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              hintText: 'Enter name here',
                              isDense: true,
                            ),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.brown,
                            ),
                          )
                        : Text(
                            provider.fullName,
                            style: TextStyle(
                              color: Colors.brown,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                  ),
                  IconButton(
                    icon: Icon(provider.isEditing ? Icons.check : Icons.edit),
                    onPressed: () async {
                      if (provider.isEditing) {
                        final newName = _nameController.text.trim();
                        if (newName.isNotEmpty &&
                            newName != provider.fullName) {
                          try {
                            await provider.updateFullNameUser(newName);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text('Name updated successfully')),
                            );
                          } catch (e) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Failed to update name')),
                            );
                          }
                        }
                      }
                      provider.toggleEditing();
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            //////////////////////////// Contact Section////////////////////////

            ////////////////////////////////////////////////////////////////////

            customHeader(
              title: "DETAILS",
              isMainEditing: provider.isEditingContact,
              editIcon: Icons.check,
              addIcon: Icons.edit,
              onTap: () async {
                if (provider.isEditingContact) {
                  // Save the updates to backend
                  final newPhone = _phoneController.text.trim();
                  final newEmail = _emailController.text.trim();
                  final newLocation = _locationController.text.trim();

                  try {
                    await provider.updateProfile(
                      phone: newPhone,
                      email: newEmail,
                      location: newLocation,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Contact updated successfully')),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to update contact: $e')),
                    );
                  }
                }
                provider.toggleContactEdit();
              },
            ),

            contactCard(
              provider: provider,
              phone: provider.phoneNumber,
              email: provider.email,
              location: provider.location,
            ),

            //////////////////////Education Section/////////////////////////////

            ////////////////////////////////////////////////////////////////////

            if (provider.educationList.isNotEmpty) ...[
              customHeader(
                title: "EDUCATION",
                isMainEditing: provider.isEditing,
                onTap: () {
                  if (provider.isEditing) {
                    provider.toggleEducationEdit();
                  } else {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AddEducation(existingEducation: null),
                        ));
                  }
                },
              ),
              ...provider.educationList.map((edu) => customDetailsCard(
                  provider: provider,
                  title: edu['instituteName'] ?? '',
                  subTitle: edu['courseTitle'] ?? '',
                  year: '${(
                      // edu['startMonth']?.toString(),
                      edu['startYear']?.toString())} - ${(
                      // edu['endMonth']?.toString(),
                      edu['endYear']?.toString())}',
                  hasEditIcon: provider.isEditingEducation,
                  onEditTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AddEducation(existingEducation: edu),
                        ));
                  },
                  onDeleteTap: () async {
                    final confirm = await showConfirmDeleteDialog(context);

                    if (confirm == true) {
                      try {
                        await provider.deleteEducation(edu);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Deleted successfully')),
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Failed to delete')),
                        );
                      }
                    }
                  }))
            ],

            /////////////////// Experience Section//////////////////////////////

            ////////////////////////////////////////////////////////////////////

            if (provider.experienceList.isNotEmpty) ...[
              customHeader(
                title: "EXPERIENCE",
                isMainEditing: provider.isEditing,
                onTap: () {
                  if (provider.isEditing) {
                    provider.toggleExperienceEdit();
                  } else {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AddEmployment(existingEmployment: null),
                        ));
                  }
                },
              ),
              ...provider.experienceList.map((exp) => customDetailsCard(
                    provider: provider,
                    title: exp['organizationName'] ?? '',
                    subTitle: exp['designationTitle'] ?? '',
                    year: '${(
                        // exp['startMonth']?.toString(),
                        exp['startYear']?.toString())} - ${(
                        // exp['endMonth']?.toString(),
                        exp['endYear']?.toString())}',
                    hasEditIcon: provider.isEditingExperience,
                    onEditTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AddEmployment(existingEmployment: exp),
                          ));
                    },
                    onDeleteTap: () async {
                      final confirm = await showConfirmDeleteDialog(context);

                      if (confirm == true) {
                        try {
                          await provider.deleteExperience(exp);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Deleted successfully')),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Failed to delete')),
                          );
                        }
                      }
                    },
                  ))
            ],

            //////////////////////Skills Section////////////////////////////////

            ////////////////////////////////////////////////////////////////////

            if (provider.skillsList.isNotEmpty) ...[
              customHeader(
                title: "SKILLS",
                isMainEditing: provider.isEditing,
                onTap: () {
                  if (provider.isEditing) {
                    provider.toggleSkillsEdit();
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AddSkills()),
                    );
                  }
                },
              ),
              Wrap(
                alignment: WrapAlignment.start,
                spacing: 10,
                runSpacing: 10,
                children: provider.skillsList.map((skill) {
                  return InputChip(
                    label: Text(skill['skillName'] ?? ''),
                    onDeleted: provider.isEditingSkills
                        ? () async {
                            final confirm =
                                await showConfirmDeleteDialog(context);
                            if (confirm == true) {
                              try {
                                await provider.deleteSkills(skill);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text('Deleted successfully')),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Failed to delete')),
                                );
                              }
                            }
                          }
                        : null,
                  );
                }).toList(),
              ),
            ],

            ////////////////////////Language Section////////////////////////////

            ////////////////////////////////////////////////////////////////////

            if (provider.languagesList.isNotEmpty) ...[
              customHeader(
                title: "LANGUAGE",
                isMainEditing: provider.isEditing,
                onTap: () {
                  if (provider.isEditing) {
                    provider.toggleLanguagesEdit();
                  } else {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => AddLanguage()));
                  }
                },
              ),
              Wrap(
                alignment: WrapAlignment.start,
                spacing: 10,
                runSpacing: 10,
                children: provider.languagesList.map((lang) {
                  return InputChip(
                    label: Text(lang['language'] ?? ''),
                    onDeleted: provider.isEditingLanguages
                        ? () async {
                            final confirm =
                                await showConfirmDeleteDialog(context);
                            if (confirm == true) {
                              try {
                                await provider.deleteLanguages(lang);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text('Deleted successfully')),
                                );
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Failed to delete')),
                                );
                              }
                            }
                          }
                        : null,
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  ///////////////////////////card for DETAILS///////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////

  Widget contactCard({
    required Profilepageprovider provider,
    required String phone,
    required String email,
    required String location,
  }) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.phone, color: Colors.brown, size: 20),
                SizedBox(width: 10),
                provider.isEditingContact
                    ? Expanded(child: TextField(controller: _phoneController))
                    : Text(phone, style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.email, color: Colors.brown, size: 20),
                SizedBox(width: 10),
                provider.isEditingContact
                    ? Expanded(child: TextField(controller: _emailController))
                    : Text(email, style: TextStyle(fontSize: 16)),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.brown, size: 20),
                SizedBox(width: 10),
                provider.isEditingContact
                    ? Expanded(
                        child: TextField(controller: _locationController))
                    : Text(location, style: TextStyle(fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  //////////////////////card for EDUCATION & EXPERIENCE/////////////////////////

  //////////////////////////////////////////////////////////////////////////////

  Widget customDetailsCard({
    required Profilepageprovider provider,
    String? title,
    String? subTitle,
    String? year,
    bool hasEditIcon = false,
    final VoidCallback? onEditTap,
    final VoidCallback? onDeleteTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title ?? '',
                      style: TextStyle(
                          color: Colors.brown,
                          fontWeight: FontWeight.bold,
                          fontSize: 17)),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(subTitle ?? '',
                            style:
                                TextStyle(color: Colors.brown, fontSize: 15)),
                      ),
                      Text(year ?? '',
                          style: TextStyle(color: Colors.brown, fontSize: 15)),
                    ],
                  ),
                ],
              ),
            ),

            // Only show popup menu when editing

            if (hasEditIcon)
              PopupMenuButton<String>(
                icon: Icon(Icons.more_vert, color: Colors.brown),
                onSelected: (value) {
                  if (value == 'edit' && onEditTap != null) onEditTap();
                  if (value == 'delete' && onDeleteTap != null) onDeleteTap();
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    value: 'edit',
                    child: Text('Edit'),
                  ),
                  PopupMenuItem<String>(
                    value: 'delete',
                    child: Text('Delete'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  ///////////////////////////card for SKILLS////////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////

  Widget skillcard(
      {required String title,
      bool isDeletable = false,
      VoidCallback? onDelete}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(color: Colors.brown),
          ),
          if (isDeletable)
            GestureDetector(
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.only(left: 6.0),
                child: Icon(Icons.close, size: 16, color: Colors.red),
              ),
            ),
        ],
      ),
    );
  }

  ////////////////////////////Custom Header/////////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////

  Widget customHeader({
    required String title,
    double fontSize = 20,
    required bool isMainEditing,
    required VoidCallback onTap,
    IconData editIcon = Icons.edit,
    IconData addIcon = Icons.add,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: fontSize,
            color: Colors.brown,
            fontWeight: FontWeight.bold,
          ),
        ),
        IconButton(
          onPressed: onTap,
          icon: Icon(
            isMainEditing ? editIcon : addIcon,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

  // String formatMonthYear(String? month, String? year) {
  //   if (month == null || year == null) return '';
  //   final monthNames = {
  //     '01': 'January',
  //     '02': 'February',
  //     '03': 'March',
  //     '04': 'April',
  //     '05': 'May',
  //     '06': 'June',
  //     '07': 'July',
  //     '08': 'August',
  //     '09': 'September',
  //     '10': 'October',
  //     '11': 'November',
  //     '12': 'December',
  //   };
  //   final monthName = monthNames[month.padLeft(2, '0')] ?? '';
  //   return ' $year $monthName';
  // }

  //////////////////////////confirmation box////////////////////////////////////

  //////////////////////////////////////////////////////////////////////////////

  Future<bool?> showConfirmDeleteDialog(BuildContext context,
      {String? message}) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Confirm Deletion'),
        content: Text(message ?? 'Are you sure you want to delete this entry?'),
        actions: [
          TextButton(
            child: Text('Cancel'),
            onPressed: () => Navigator.pop(context, false),
          ),
          TextButton(
            child: Text('Delete', style: TextStyle(color: Colors.red)),
            onPressed: () => Navigator.pop(context, true),
          ),
        ],
      ),
    );
  }
}
