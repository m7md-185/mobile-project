// =================== NoteDetailsView ===================
import 'package:flutter/material.dart';
import 'package:personal_notes_app/Feature/Home/models/note.dart';

class NoteDetailsView extends StatelessWidget {
  final Note note;
  const NoteDetailsView({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Note Details"),
        backgroundColor: const Color(0xff8884FF),
      ),
      backgroundColor: const Color(0xffD7BCE8),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              note.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              note.content,
              style: const TextStyle(
                fontSize: 20,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
