import 'package:cloud_firestore/cloud_firestore.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Store user data in Firestore
  Future<void> storeUserData({
    required String userId,
    required String name,
    required String age,
    required String gender,
    required String email,
  }) async {
    try {
      await _firestore.collection('users').doc(userId).set({
        'name': name,
        'age': age,
        'gender': gender,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception("Failed to store user data: $e");
    }
  }

  // Fetch user data (optional method for future use)
  Future<DocumentSnapshot> getUserData(String userId) async {
    try {
      return await _firestore.collection('users').doc(userId).get();
    } catch (e) {
      throw Exception("Failed to fetch user data: $e");
    }
  }

  Future<String> getUserName(String userId) async {
    try {
      final userDoc = await _firestore.collection('users').doc(userId).get();
      if (userDoc.exists) {
        return userDoc['name'] ?? 'User';
      } else {
        return 'User';
      }
    } catch (e) {
      throw Exception('Failed to fetch user name: $e');
    }
  }
}
