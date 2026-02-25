import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../controllers/contact_controller.dart';
import '../model/contact_model.dart';

class AddEditContactScreen extends StatefulWidget {
  final Contact? contact;

  const AddEditContactScreen({Key? key, this.contact})
      : super(key: key);

  @override
  State<AddEditContactScreen> createState() =>
      _AddEditContactScreenState();
}

class _AddEditContactScreenState
    extends State<AddEditContactScreen> {
  final _formKey = GlobalKey<FormState>();
  final controller = Get.find<ContactController>();

  late TextEditingController nameController;
  late TextEditingController phoneController;
  late TextEditingController emailController;

  bool isFavorite = false;

  File? selectedImage;
  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    nameController =
        TextEditingController(text: widget.contact?.name ?? '');
    phoneController =
        TextEditingController(text: widget.contact?.phone ?? '');
    emailController =
        TextEditingController(text: widget.contact?.email ?? '');
    isFavorite = widget.contact?.isFavorite ?? false;

    if (widget.contact?.imagePath != null &&
        widget.contact!.imagePath!.isNotEmpty) {
      selectedImage = File(widget.contact!.imagePath!);
    }

    super.initState();
  }

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    super.dispose();
  }

  Future<void> pickImage() async {
    final XFile? image =
    await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  void saveContact() {
    if (_formKey.currentState!.validate()) {
      final contact = Contact(
        id: widget.contact?.id,
        name: nameController.text.trim(),
        phone: phoneController.text.trim(),
        email: emailController.text.trim(),
        isFavorite: isFavorite,
        imagePath: selectedImage?.path,
      );

      if (widget.contact == null) {
        controller.add(contact);
      } else {
        controller.updateContact(contact);
      }

      Get.back();
      Get.snackbar(
        "Success",
        "Contact saved successfully",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  InputDecoration _inputDecoration(
      String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: Theme.of(context).colorScheme.primary,
          width: 2,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.contact != null;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Edit Contact" : "Add Contact"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: GestureDetector(
                  key: ValueKey(selectedImage?.path ?? nameController.text),
                  onTap: pickImage,
                  child: CircleAvatar(
                    radius: 45,
                    backgroundColor: theme.colorScheme.primary,
                    backgroundImage:
                    selectedImage != null
                        ? FileImage(selectedImage!)
                        : null,
                    child: selectedImage == null
                        ? Text(
                      nameController.text.isNotEmpty
                          ? nameController.text[0].toUpperCase()
                          : "?",
                      style: const TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    )
                        : null,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [

                        TextFormField(
                          controller: nameController,
                          textCapitalization: TextCapitalization.words,
                          keyboardType: TextInputType.name,
                          maxLength: 50,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(RegExp(r"[a-zA-Z\s]")),
                          ],
                          decoration: _inputDecoration("Full Name", Icons.person)
                              .copyWith(counterText: ""),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return "Enter full name";
                            }
                            if (value.length > 30) {
                              return "Name cannot exceed 30 characters";
                            }
                            if (!RegExp(r"^[a-zA-Z\s]+$").hasMatch(value)) {
                              return "Only alphabets allowed";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        TextFormField(
                          controller: phoneController,
                          keyboardType: TextInputType.number,
                          maxLength: 10,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          decoration: _inputDecoration("Phone Number", Icons.phone)
                              .copyWith(counterText: ""),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Enter phone number";
                            }
                            if (value.length != 10) {
                              return "Phone number must be 10 digits";
                            }
                            if (!RegExp(r"^[0-9]{10}$").hasMatch(value)) {
                              return "Enter valid 10 digit number";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        TextFormField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: _inputDecoration("Email Address", Icons.email),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return null; // optional field
                            }

                            final emailRegex = RegExp(
                              r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+\-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                            );

                            if (!emailRegex.hasMatch(value)) {
                              return "Enter valid email address";
                            }

                            return null;
                          },
                        ),

                        const SizedBox(height: 18),

                        SwitchListTile(
                          value: isFavorite,
                          onChanged: (val) =>
                              setState(
                                      () => isFavorite = val),
                          title: const Text("Mark as Favorite"),
                          contentPadding:
                          EdgeInsets.zero,
                        ),

                        const SizedBox(height: 25),

                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              theme.colorScheme.primary,
                              shape:
                              RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(
                                    15),
                              ),
                              elevation: 4,
                            ),
                            onPressed: saveContact,
                            child: Text(
                              isEdit
                                  ? "Update Contact"
                                  : "Save Contact",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight:
                                FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}