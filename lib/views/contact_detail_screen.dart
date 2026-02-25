import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutterassignment/model/contact_model.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/contact_controller.dart';
import 'add_edit_contact_screen.dart';

class ContactDetailScreen extends StatelessWidget {
  final Contact contact;

  ContactDetailScreen({Key? key, required this.contact})
      : super(key: key);

  final ContactController controller = Get.find<ContactController>();

  Future<void> callContact(String phone) async {
    final Uri uri = Uri(scheme: 'tel', path: phone);

    try {
      if (!await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      )) {
        Get.snackbar(
          "Error",
          "Could not open dialer",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Call failed",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void confirmDelete() {
    Get.defaultDialog(
      title: "Delete Contact",
      middleText: "Are you sure you want to delete this contact?",
      textConfirm: "Delete",
      textCancel: "Cancel",
      confirmTextColor: Colors.white,
      onConfirm: () {
        controller.deleteContact(contact.id!);
        Get.back();
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          contact.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            onPressed: () =>
                Get.to(() => AddEditContactScreen(contact: contact)),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: confirmDelete,
          ),
        ],
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.call),
                label: const Text("Call"),
                onPressed: () => callContact(contact.phone),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.message),
                label: const Text("Message"),
                onPressed: () {
                  final smsUri =
                  Uri(scheme: 'sms', path: contact.phone);
                  launchUrl(smsUri);
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Obx(() {
          final updatedContact = controller.contacts
              .firstWhere((c) => c.id == contact.id);

          return Column(
            children: [

              Hero(
                tag: "contact_${updatedContact.id}",
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        theme.colorScheme.primary,
                        theme.colorScheme.primary.withOpacity(0.6),
                      ],
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 55,
                    backgroundColor:
                    theme.colorScheme.surfaceVariant,
                    backgroundImage:
                    (updatedContact.imagePath != null &&
                        updatedContact
                            .imagePath!.isNotEmpty)
                        ? FileImage(
                        File(updatedContact.imagePath!))
                        : null,
                    child: (updatedContact.imagePath == null ||
                        updatedContact.imagePath!.isEmpty)
                        ? Text(
                      updatedContact.name.isNotEmpty
                          ? updatedContact.name[0]
                          .toUpperCase()
                          : "?",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color:
                        theme.colorScheme.primary,
                      ),
                    )
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) =>
                    ScaleTransition(
                        scale: animation, child: child),
                child: IconButton(
                  key: ValueKey(updatedContact.isFavorite),
                  icon: Icon(
                    updatedContact.isFavorite
                        ? Icons.star
                        : Icons.star_border,
                    color: updatedContact.isFavorite
                        ? Colors.amber
                        : Colors.grey,
                    size: 32,
                  ),
                  onPressed: () =>
                      controller.toggleFavorite(
                          updatedContact),
                ),
              ),

              const SizedBox(height: 30),

              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(20),
                ),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(
                      vertical: 10),
                  child: Column(
                    children: [

                      ListTile(
                        leading: Container(
                          padding:
                          const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: theme
                                .colorScheme.primary
                                .withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.phone,
                            color: theme
                                .colorScheme.primary,
                          ),
                        ),
                        title: const Text(
                          "Phone",
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey),
                        ),
                        subtitle: Text(
                          updatedContact.phone,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight:
                            FontWeight.w600,
                          ),
                        ),
                        trailing: IconButton(
                          icon: Icon(
                            Icons.call,
                            color: theme
                                .colorScheme.primary,
                          ),
                          onPressed: () =>
                              callContact(
                                  updatedContact.phone),
                        ),
                      ),

                      const Divider(),

                      ListTile(
                        leading: Container(
                          padding:
                          const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: theme
                                .colorScheme.primary
                                .withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.email_outlined,
                            color: theme
                                .colorScheme.primary,
                          ),
                        ),
                        title: const Text(
                          "Email",
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey),
                        ),
                        subtitle: Text(
                          updatedContact
                              .email.isNotEmpty
                              ? updatedContact.email
                              : "Not Provided",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight:
                            FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}