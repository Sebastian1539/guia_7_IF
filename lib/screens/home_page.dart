import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/guide.dart';
import '../models/user.dart';
import 'guide_detail_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  final User? currentUser;
  const HomePage({super.key, this.currentUser});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final db = DatabaseHelper();
  List<Guide> guides = [];

  @override
  void initState() {
    super.initState();
    _loadGuides();
  }

  Future _loadGuides() async {
    final data = await db.getAllGuides();
    setState(() => guides = data);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guías de Emergencia'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage(user: widget.currentUser)));
            },
          )
        ],
      ),
      body: guides.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: guides.length,
              itemBuilder: (context, i) {
                final g = guides[i];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.asset(
                      g.imagePath.isNotEmpty ? g.imagePath : 'assets/images/logo.png',
                      width: 50,
                      height: 50,
                    ),
                    title: Text(g.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      g.content.length > 60 ? '${g.content.substring(0, 60)}...' : g.content,
                    ),
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GuideDetailPage(guide: g))),
                  ),
                );
              },
            ),
    );
  }
}
