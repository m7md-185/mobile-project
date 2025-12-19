import 'package:flutter/material.dart';
import 'package:personal_notes_app/Feature/Home/data/data_base_helper.dart';
import 'package:personal_notes_app/Feature/Home/models/note.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final db = DataBaseHelper();
  List<Note> notes = [];

  @override
  void initState() {
    super.initState();
    _loadNote();
  }

  _loadNote() async {
    final data = await db.getNotes();
    setState(() {
      notes = data;
    });
  }

  _addNote() async {
    final newNote = await Navigator.push<Note?>(
      context,
      MaterialPageRoute(builder: (_) => const AddNoteView()),
    );

    if (newNote != null) {
      await db.insertNote(newNote);
      _loadNote();
    }
  }

  _openNote(Note note) async {
    final updatedNote = await Navigator.push<Note?>(
      context,
      MaterialPageRoute(builder: (_) => NoteDetailsView(note: note)),
    );

    if (updatedNote == null) {
      if (note.id != null) {
        await db.deleteNote(note.id!);
        _loadNote();
      }
    } else {
      await db.updataNote(updatedNote);
      _loadNote();
    }
  }

  _toggleFavorite(Note note) async {
    note.isFavorite = !note.isFavorite;
    await db.updataNote(note);
    _loadNote();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: _addNote,
        backgroundColor: const Color(0xff8884FF),
        foregroundColor: const Color(0xff33363F),
        child: const Icon(Icons.add, size: 36),
      ),
      backgroundColor: const Color(0xffD7BCE8),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 26),
            const CustomTextHi(),
            const CustomAppBar(),
            const SizedBox(height: 12),
            const SearchField(),
            const TextAllNotesAndIcon(),
            Expanded(
              child: notes.isEmpty
                  ? const Center(
                      child: Text(
                        "No notes found",
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 35,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  : ListView.builder(
                      itemCount: notes.length,
                      itemBuilder: (context, index) {
                        final note = notes[index];
                        return GestureDetector(
                          onTap: () => _openNote(note),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 16),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xffFDE2FF),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        note.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            fontFamily: 'Poppins',
                                            fontSize: 24,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        note.content,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 20,
                                          color: Colors.black.withOpacity(0.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    IconButton(
                                      onPressed: () => _toggleFavorite(note),
                                      icon: Icon(
                                        note.isFavorite
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        size: 32,
                                        color: Colors.black,
                                      ),
                                    ),
                                    IconButton(
                                      onPressed: () async {
                                        if (note.id != null) {
                                          await db.deleteNote(note.id!);
                                          _loadNote();
                                        }
                                      },
                                      icon: const Icon(Icons.delete, size: 32),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class AddNoteView extends StatefulWidget {
  const AddNoteView({super.key});

  @override
  State<AddNoteView> createState() => _AddNoteViewState();
}

class _AddNoteViewState extends State<AddNoteView> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  Note? getNote() {
    if (titleController.text.trim().isEmpty &&
        contentController.text.trim().isEmpty) {
      return null;
    }
    return Note(
      title: titleController.text.isEmpty ? "Untitled" : titleController.text,
      content: contentController.text,
      isFavorite: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, getNote());
        return false;
      },
      child: Scaffold(
        backgroundColor: const Color(0xffD7BCE8),
        appBar: AppBar(
          title: const Text(
            "Add Note",
            style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 28,
                fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xffD7BCE8),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                controller: titleController,
                maxLines: 1,
                decoration: const InputDecoration(
                  hintText: "Title",
                  filled: true,
                  fillColor: Color(0xffFDE2FF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(16)),
                    borderSide: BorderSide.none,
                  ),
                ),
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Poppins',
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TextField(
                  controller: contentController,
                  maxLines: null,
                  decoration: const InputDecoration(
                    hintText: "Content",
                    filled: true,
                    fillColor: Color(0xffFDE2FF),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  style: const TextStyle(
                    fontSize: 20,
                    fontFamily: 'Poppins',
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

class NoteDetailsView extends StatefulWidget {
  final Note note;
  const NoteDetailsView({super.key, required this.note});

  @override
  State<NoteDetailsView> createState() => _NoteDetailsViewState();
}

class _NoteDetailsViewState extends State<NoteDetailsView> {
  late TextEditingController titleController;
  late TextEditingController contentController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.note.title);
    contentController = TextEditingController(text: widget.note.content);
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  Note? getUpdatedNote() {
    if (titleController.text.trim().isEmpty &&
        contentController.text.trim().isEmpty) {
      return null;
    }
    return Note(
      id: widget.note.id,
      title: titleController.text,
      content: contentController.text,
      isFavorite: widget.note.isFavorite,
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, getUpdatedNote());
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            "Note Details",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: 'Poppins',
                fontSize: 28),
          ),
          backgroundColor: const Color(0xffD7BCE8),
        ),
        backgroundColor: const Color(0xffD7BCE8),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: titleController,
                maxLines: 1,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: "Title",
                  hintStyle: TextStyle(fontSize: 28),
                ),
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: TextField(
                  controller: contentController,
                  maxLines: null,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    hintText: "Content",
                  ),
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 20,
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

class TextAllNotesAndIcon extends StatelessWidget {
  const TextAllNotesAndIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Text(
          'All Notes',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 30,
            color: Color(0xff5C5C5C),
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(width: 6),
        Icon(Icons.arrow_drop_down, color: Color(0xff5C5C5C)),
      ],
    );
  }
}

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: TextField(
        decoration: InputDecoration(
          filled: true,
          fillColor: const Color(0xffFDE2FF),
          hintText: 'Search note',
          hintStyle: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
          enabledBorder:
              OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
          focusedBorder:
              OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }
}

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Good Morning',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 30,
            fontWeight: FontWeight.w600,
          ),
        ),
        Icon(Icons.dashboard_customize_outlined, size: 30)
      ],
    );
  }
}

class CustomTextHi extends StatelessWidget {
  const CustomTextHi({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Hi, youssef',
      style: TextStyle(
        fontFamily: 'Poppins',
        fontSize: 15,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
