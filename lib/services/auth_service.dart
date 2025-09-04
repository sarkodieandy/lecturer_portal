import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart';

class AuthService extends ChangeNotifier {
  final SupabaseClient _supabase = Supabase.instance.client;
  User? _currentUser;
  String? _userRole;
  bool _isLoading = false;

  User? get currentUser => _currentUser;
  String? get userRole => _userRole;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  AuthService() {
    _initializeAuth();
  }

  void _initializeAuth() {
    _currentUser = _supabase.auth.currentUser;
    _supabase.auth.onAuthStateChange.listen((data) {
      _currentUser = data.session?.user;
      if (_currentUser != null) {
        _loadUserRole();
      } else {
        _userRole = null;
      }
      notifyListeners();
    });
  }

  Future<void> _loadUserRole() async {
    if (_currentUser == null) return;

    try {
      final response = await _supabase
          .from('instructors')
          .select('role')
          .eq('email', _currentUser!.email!)
          .single();

      _userRole = response['role'] as String?;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Error loading user role: $e');
      }
      // Default to instructor role if not found
      _userRole = 'instructor';
    }
  }

  Future<AuthResponse> signInWithEmail(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        await _loadUserRole();
      }

      return response;
    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<AuthResponse> signUpWithEmail(
    String email,
    String password, {
    required String name,
    required String rank,
    required String unit,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
      );

      if (response.user != null) {
        // Create instructor profile
        await _supabase.from('instructors').insert({
          'id': response.user!.id,
          'email': email,
          'name': name,
          'rank': rank,
          'unit': unit,
          'role': 'instructor',
          'created_at': DateTime.now().toIso8601String(),
        });

        _userRole = 'instructor';
      }

      return response;
    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();

    try {
      await _supabase.auth.signOut();
      _currentUser = null;
      _userRole = null;
    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> resetPassword(String email) async {
    await _supabase.auth.resetPasswordForEmail(email);
  }

  Future<void> updatePassword(String newPassword) async {
    if (_currentUser == null) throw Exception('No user logged in');

    await _supabase.auth.updateUser(UserAttributes(password: newPassword));
  }
}
