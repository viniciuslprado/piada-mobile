import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/joke_model.dart';

class FavoritesService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveFavorite(JokeModel joke) async {
    await _firestore.collection('favorites').doc(joke.id).set(joke.toMap());
  }

  Future<void> removeFavorite(String id) async {
    await _firestore.collection('favorites').doc(id).delete();
  }

  Stream<List<JokeModel>> getFavorites() {
    return _firestore.collection('favorites').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return JokeModel.fromMap(doc.data());
      }).toList();
    });
  }
}
