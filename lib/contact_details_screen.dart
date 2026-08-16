import 'package:flutter/material.dart';
import 'contact.dart';
import 'database_helper.dart';
import 'add_edit_contact_screen.dart';

class ContactDetailsScreen extends StatefulWidget {
  final Contact contact;
  const ContactDetailsScreen({super.key, required this.contact});

  @override
  State<ContactDetailsScreen> createState() => _ContactDetailsScreenState();
}

class _ContactDetailsScreenState extends State<ContactDetailsScreen> {
  late Contact currentContact;

  @override
  void initState() {
    super.initState();
    currentContact = widget.contact;
  }

  Future<void> _toggleFavorite() async {
    final updated = Contact(
      id: currentContact.id,
      name: currentContact.name,
      phone: currentContact.phone,
      email: currentContact.email,
      address: currentContact.address,
      isFavorite: !currentContact.isFavorite,
    );
    await DatabaseHelper.instance.updateContact(updated);
    setState(() {
      currentContact = updated;
    });
  }

  Future<void> _showDeleteDialog(BuildContext context) async {
    return showDialog(
      context: context,
      builder: (ctx) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(color: Colors.red.shade50, shape: BoxShape.circle),
                child: const Icon(Icons.delete, color: Colors.red, size: 40),
              ),
              const SizedBox(height: 15),
              const Text("Delete Contact", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text("Are you sure you want to delete ${currentContact.name}?", textAlign: TextAlign.center, style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: OutlinedButton(onPressed: () => Navigator.pop(ctx), child: const Text("Cancel"))),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                      onPressed: () async {
                        await DatabaseHelper.instance.deleteContact(currentContact.id!);
                        Navigator.pop(ctx); // Close dialog
                        Navigator.pop(context); // Close details screen
                      },
                      child: const Text("Delete"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Details"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(currentContact.isFavorite ? Icons.star : Icons.star_border, color: currentContact.isFavorite ? Colors.orangeAccent : Colors.white),
            onPressed: _toggleFavorite,
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddEditContactScreen(contact: currentContact),
                ),
              );
              final contacts = await DatabaseHelper.instance.getAllContacts();
              final updated = contacts.firstWhere((c) => c.id == currentContact.id, orElse: () => currentContact);
              setState(() {
                currentContact = updated;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => _showDeleteDialog(context),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          CircleAvatar(
            radius: 50,
            backgroundColor: Colors.indigo,
            child: Text(
              currentContact.name.isNotEmpty ? currentContact.name[0].toUpperCase() : '?',
              style: const TextStyle(fontSize: 36, color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            currentContact.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          ListTile(
            leading: const Icon(Icons.phone, color: Colors.indigo),
            title: Text(currentContact.phone),
            subtitle: const Text("Mobile"),
          ),
          if (currentContact.email.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.email, color: Colors.indigo),
              title: Text(currentContact.email),
              subtitle: const Text("Email"),
            ),
          if (currentContact.address.isNotEmpty)
            ListTile(
              leading: const Icon(Icons.location_on, color: Colors.indigo),
              title: Text(currentContact.address),
              subtitle: const Text("Address"),
            ),
        ],
      ),
    );
  }
}
