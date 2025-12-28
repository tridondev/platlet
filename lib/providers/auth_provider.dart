import 'package:flutter/foundation.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _currentUser;
  final Set<String> _favoritePropertyIds = {};

  // Getters
  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  Set<String> get favoritePropertyIds => _favoritePropertyIds;

  // Initialize with a demo user (for testing without Firebase)
  AuthProvider() {
    _initializeDemoUser();
  }

  void _initializeDemoUser() {
    _currentUser = UserModel(
      id: 'demo_user_1',
      name: 'Demo User',
      email: 'demo@platlet.com',
      phone: '08012345678',
      createdAt: DateTime.now(),
      favoritePropertyIds: [],
    );
    notifyListeners();
  }

  // Check if property is favorited
  bool isFavorite(String propertyId) {
    return _favoritePropertyIds.contains(propertyId);
  }

  // Toggle favorite status
  void toggleFavorite(String propertyId) {
    if (_favoritePropertyIds.contains(propertyId)) {
      _favoritePropertyIds.remove(propertyId);
    } else {
      _favoritePropertyIds.add(propertyId);
    }
    notifyListeners();
  }

  // Add to favorites
  void addToFavorites(String propertyId) {
    _favoritePropertyIds.add(propertyId);
    notifyListeners();
  }

  // Remove from favorites
  void removeFromFavorites(String propertyId) {
    _favoritePropertyIds.remove(propertyId);
    notifyListeners();
  }

  // Clear all favorites
  void clearFavorites() {
    _favoritePropertyIds.clear();
    notifyListeners();
  }

  // Update user profile
  void updateProfile({
    String? name,
    String? phone,
    String? profileImage,
  }) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        name: name ?? _currentUser!.name,
        phone: phone ?? _currentUser!.phone,
        profileImage: profileImage ?? _currentUser!.profileImage,
      );
      notifyListeners();
    }
  }

  // Login (placeholder for future Firebase integration)
  Future<bool> login(String email, String password) async {
    // Simulate login delay
    await Future.delayed(const Duration(seconds: 1));

    _currentUser = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: 'User',
      email: email,
      createdAt: DateTime.now(),
    );
    notifyListeners();
    return true;
  }

  // Register (placeholder for future Firebase integration)
  Future<bool> register(String name, String email, String password) async {
    // Simulate registration delay
    await Future.delayed(const Duration(seconds: 1));

    _currentUser = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      createdAt: DateTime.now(),
    );
    notifyListeners();
    return true;
  }

  // Logout
  void logout() {
    _currentUser = null;
    _favoritePropertyIds.clear();
    notifyListeners();
  }
}