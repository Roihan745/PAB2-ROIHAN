import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:notes/models/note.dart';

class NoteService {
  final CollectionReference _notesCollection =
      FirebaseFirestore.instance.collection('notes');

  /// Mengambil semua notes sebagai stream (realtime)
  Stream<List<Note>> getNotes() {
    return _notesCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Note.fromFirestore(doc)).toList();
    });
  }

  /// Menambahkan note baru ke Firestore
  Future<void> addNote(Note note) async {
    await _notesCollection.add(note.toFirestore());
    
  }

  /// Mengupdate note yang sudah ada
  Future<void> updateNote(Note note) async {
    await _notesCollection.doc(note.id).update(note.toFirestore());
  }

  /// Menghapus note berdasarkan id
  Future<void> deleteNote(String id) async {
    await _notesCollection.doc(id).delete();
  }
}
