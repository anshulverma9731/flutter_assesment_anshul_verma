import 'package:flutterassignment/model/contact_model.dart';
import 'package:get/get.dart';
import '../services/db_service.dart';

class ContactController extends GetxController {
  final DBService db = DBService();

  var contacts = <Contact>[].obs;
  var searchQuery = ''.obs;
  var selectedIndex = 0.obs;

  @override
  void onInit() {
    loadContacts();
    super.onInit();
  }

  void loadContacts() async {
    contacts.value = await db.fetch();
  }

  void add(Contact c) async {
    await db.insert(c);
    loadContacts();
  }

  void updateContact(Contact c) async {
    await db.update(c);
    loadContacts();
  }

  void deleteContact(int id) async {
    await db.delete(id);
    loadContacts();
  }

  void toggleFavorite(Contact c) async {
    c.isFavorite = !c.isFavorite;
    await db.update(c);
    loadContacts();
  }

  List<Contact> get filteredContacts {
    final list = selectedIndex.value == 0
        ? contacts
        : contacts.where((c) => c.isFavorite).toList();

    if (searchQuery.value.isEmpty) return list;

    return list
        .where((c) =>
    c.name.toLowerCase().contains(
        searchQuery.value.toLowerCase()) ||
        c.phone.contains(searchQuery.value))
        .toList();
  }
}