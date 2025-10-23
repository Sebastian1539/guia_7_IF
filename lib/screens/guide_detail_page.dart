import 'package:flutter/material.dart';
import '../models/guide.dart';

class GuideDetailPage extends StatelessWidget {
  final Guide guide;
  const GuideDetailPage({super.key, required this.guide});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(guide.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                guide.imagePath.isNotEmpty ? guide.imagePath : 'assets/images/logo.png',
                height: 200,
              ),
            ),
            const SizedBox(height: 20),
            Text(guide.title, style: Theme.of(context).textTheme.headlineSmall),
            const Divider(),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  guide.content,
                  style: const TextStyle(fontSize: 16, height: 1.4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
