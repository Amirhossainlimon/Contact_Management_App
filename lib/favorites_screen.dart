import 'package:flutter/material.dart';
import 'contact.dart';
import 'database_helper.dart';
import 'contact_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Contact> favoriteContacts = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() => isLoading = true);
    final data = await DatabaseHelper.instance.getFavoriteContacts();
    setState(() {
      favoriteContacts = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorites"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : favoriteContacts.isEmpty
          ? const Center(
        child: Text("No favorite contacts yet", style: TextStyle(fontSize: 18, color: Colors.grey)),
      )
          : ListView.builder(
        itemCount: favoriteContacts.length,
        itemBuilder: (context, index) {
          final contact = favoriteContacts[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.indigo.shade200,
              child: Text(contact.name[0].toUpperCase(), style: const TextStyle(color: Colors.white)),
            ),
            title: Text(contact.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(contact.phone),
            trailing: const Icon(Icons.star, color: Colors.orangeAccent),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ContactDetailsScreen(contact: contact)),
              );
              _loadFavorites();
            },
          );
        },
      ),
    );
  }
}
