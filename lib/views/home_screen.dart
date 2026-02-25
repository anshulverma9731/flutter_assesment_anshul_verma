import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import '../controllers/contact_controller.dart';
import '../controllers/theme_controller.dart';
import 'add_edit_contact_screen.dart';
import 'contact_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({Key? key}) : super(key: key);

  final ContactController controller = Get.find<ContactController>();
  final TextEditingController searchController = TextEditingController();
  final ThemeController themeController = Get.find<ThemeController>();

  Color avatarColor(String name) {
    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.red,
    ];
    return colors[name.length % colors.length];
  }

  Future<void> callContact(String phone) async {
    final Uri uri = Uri(scheme: 'tel', path: phone);
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      Get.snackbar(
        "Error",
        "Could not open dialer",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<bool> confirmDelete(contact) async {
    return await Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text("Delete Contact"),
        content: Text(
            "Are you sure you want to delete ${contact.name}?"),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Obx(() {
      final contacts = controller.filteredContacts;

      return Scaffold(
        backgroundColor: theme.brightness == Brightness.light
            ? const Color(0xFFF5F6FA)
            : theme.colorScheme.background,
        appBar: AppBar(
          elevation: 0,
          title: const Text(
            "Contacts",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              icon: Icon(
                theme.brightness == Brightness.dark
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
              onPressed: themeController.toggleTheme,
            )
          ],
        ),


        body: Column(
          children: [

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: theme.brightness == Brightness.light
                      ? Colors.white
                      : theme.colorScheme.surface,
                  border: theme.brightness == Brightness.light
                      ? Border.all(color: Colors.grey.shade200)
                      : null,
                  boxShadow: [
                    BoxShadow(
                      color: theme.brightness == Brightness.light
                          ? Colors.black.withOpacity(0.06)
                          : Colors.black.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    )
                  ],
                ),
                child:TextField(
                  controller: searchController,
                  onChanged: (v) => controller.searchQuery.value = v,
                  decoration: InputDecoration(
                    hintText: "Search contacts...",
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: Obx(() =>
                    controller.searchQuery.value.isNotEmpty
                        ? IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () {
                        searchController.clear();
                        controller.searchQuery.value = "";
                        FocusScope.of(context).unfocus();
                      },
                    )
                        : const SizedBox()),
                    border: InputBorder.none,
                    contentPadding:
                    const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),

            Expanded(
              child: contacts.isEmpty
                  ? _emptyState()
                  : AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: ListView.builder(
                  key: ValueKey(contacts.length),
                  padding:
                  const EdgeInsets.only(top: 8, bottom: 80),
                  itemCount: contacts.length,
                  itemBuilder: (_, i) {
                    final c = contacts[i];

                    return Dismissible(
                      key: Key(c.id.toString()),
                      background: _swipeBackground(
                        icon: Icons.edit,
                        color: Colors.green,
                        alignment: Alignment.centerLeft,
                      ),
                      secondaryBackground: _swipeBackground(
                        icon: Icons.delete,
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                      ),
                      confirmDismiss: (direction) async {
                        if (direction ==
                            DismissDirection.endToStart) {
                          return await confirmDelete(c);
                        } else {
                          Get.to(() =>
                              AddEditContactScreen(contact: c));
                          return false;
                        }
                      },
                      onDismissed: (direction) {
                        if (direction ==
                            DismissDirection.endToStart) {
                          controller.deleteContact(c.id!);

                          Get.snackbar(
                            "Deleted",
                            "${c.name} removed",
                            snackPosition:
                            SnackPosition.BOTTOM,
                            backgroundColor: Colors.red,
                            colorText: Colors.white,
                            mainButton: TextButton(
                              onPressed: () {
                                controller.add(c);
                                Get.back();
                              },
                              child: const Text(
                                "UNDO",
                                style: TextStyle(
                                    color: Colors.white),
                              ),
                            ),
                          );
                        }
                      },
                      child: _contactTile(context, c),
                    );
                  },
                ),
              ),
            ),
          ],
        ),

        floatingActionButton: FloatingActionButton(
          elevation: 4,
          onPressed: () =>
              Get.to(() => AddEditContactScreen()),
          child: const Icon(Icons.add),
        ),

        bottomNavigationBar: Obx(
              () => BottomNavigationBar(
            currentIndex: controller.selectedIndex.value,
            onTap: (i) =>
            controller.selectedIndex.value = i,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.contacts),
                label: "Contacts",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.star),
                label: "Favorites",
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _contactTile(BuildContext context, contact) {
    final theme = Theme.of(context);

    return Padding(
      padding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () =>
            Get.to(() => ContactDetailScreen(contact: contact)),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),

            color: theme.brightness == Brightness.light
                ? Colors.white
                : theme.colorScheme.surface,

            border: theme.brightness == Brightness.light
                ? Border.all(
              color: Colors.grey.shade200,
              width: 1,
            )
                : null,

            boxShadow: [
              BoxShadow(
                color: theme.brightness ==
                    Brightness.light
                    ? Colors.black.withOpacity(0.06)
                    : Colors.black.withOpacity(0.25),
                blurRadius: 12,
                offset: const Offset(0, 6),
              )
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Hero(
                  tag: "contact_${contact.id}",
                  child: CircleAvatar(
                    radius: 26,
                    backgroundColor:
                    avatarColor(contact.name),
                    backgroundImage:
                    (contact.imagePath != null &&
                        contact.imagePath!
                            .isNotEmpty &&
                        File(contact.imagePath!)
                            .existsSync())
                        ? FileImage(
                        File(contact.imagePath!))
                        : null,
                    child: (contact.imagePath == null ||
                        contact.imagePath!
                            .isEmpty ||
                        !File(contact.imagePath!)
                            .existsSync())
                        ? Text(
                      contact.name.isNotEmpty
                          ? contact.name[0]
                          .toUpperCase()
                          : "?",
                      style: const TextStyle(
                        fontWeight:
                        FontWeight.bold,
                        color: Colors.white,
                      ),
                    )
                        : null,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        contact.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        contact.phone,
                        style: theme
                            .textTheme.bodySmall
                            ?.copyWith(
                            color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.call,
                      color:
                      theme.colorScheme.primary),
                  onPressed: () =>
                      callContact(contact.phone),
                ),
                AnimatedSwitcher(
                  duration:
                  const Duration(milliseconds: 250),
                  transitionBuilder:
                      (child, animation) =>
                      ScaleTransition(
                          scale: animation,
                          child: child),
                  child: IconButton(
                    key:
                    ValueKey(contact.isFavorite),
                    icon: Icon(
                      contact.isFavorite
                          ? Icons.star_rounded
                          : Icons
                          .star_border_rounded,
                      color: contact.isFavorite
                          ? Colors.amber
                          : Colors.grey,
                    ),
                    onPressed: () =>
                        controller
                            .toggleFavorite(
                            contact),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _swipeBackground({
    required IconData icon,
    required Color color,
    required Alignment alignment,
  }) {
    return Container(
      alignment: alignment,
      padding:
      const EdgeInsets.symmetric(horizontal: 20),
      margin: const EdgeInsets.symmetric(
          vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: color,
        borderRadius:
        BorderRadius.circular(22),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }

  Widget _emptyState() {
    return const Center(
      child: Column(
        mainAxisAlignment:
        MainAxisAlignment.center,
        children: [
          Icon(Icons.contacts,
              size: 80, color: Colors.grey),
          SizedBox(height: 12),
          Text(
            "No Contacts Yet",
            style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 6),
          Text(
            "Tap + to add a new contact",
            style:
            TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}