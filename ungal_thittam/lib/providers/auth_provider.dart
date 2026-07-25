import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/local_storage_service.dart';
import '../services/firebase_auth_service.dart';

enum AuthStatus { loading, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  final LocalStorageService _storage = LocalStorageService();
  final FirebaseAuthService _firebaseAuth = FirebaseAuthService();

  AuthStatus _status = AuthStatus.loading;
  String? _email;
  String? _displayName;
  String? _errorMessage;
  bool _isLoading = false;

  AuthStatus get status => _status;
  String? get email => _email;
  String? get displayName => _displayName;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  AuthProvider() {
    _init();
  }

  Future<void> _init() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user != null) {
        _email = user.email;
        _displayName = user.displayName;
        await _storage.setLoggedIn(user.email ?? 'firebase_user');
        _status = AuthStatus.authenticated;
      } else {
        final loggedIn = await _storage.isLoggedIn();
        _email = await _storage.getEmail();
        _status = loggedIn ? AuthStatus.authenticated : AuthStatus.unauthenticated;
      }
    } catch (_) {
      final loggedIn = await _storage.isLoggedIn();
      _email = await _storage.getEmail();
      _status = loggedIn ? AuthStatus.authenticated : AuthStatus.unauthenticated;
    }
    notifyListeners();
  }

  // ── Register ──────────────────────────────────────────────────────────────

  Future<bool> registerWithEmail(String email, String password, String name) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final credential = await _firebaseAuth.registerWithEmail(
        email: email,
        password: password,
        name: name,
      );

      final user = credential.user;
      _email = user?.email ?? email;
      _displayName = name;

      await _storage.registerUser(email, password, name);
      await _storage.setLoggedIn(_email!);

      _status = AuthStatus.authenticated;
      _setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      _errorMessage = _parseAuthException(e);

      // If network fail or offline, attempt local registration fallback
      if (e.code == 'network-request-failed' || e.code == 'unavailable') {
        final exists = await _storage.userExists(email);
        if (exists) {
          _errorMessage = 'This email is already registered locally. Please sign in.';
          _setLoading(false);
          return false;
        }
        await _storage.registerUser(email, password, name);
        await _storage.setLoggedIn(email);
        _email = email;
        _displayName = name;
        _status = AuthStatus.authenticated;
        _errorMessage = null;
        _setLoading(false);
        return true;
      }

      _setLoading(false);
      return false;
    } catch (e) {
      // Fallback local register if Firebase auth is unconfigured/offline
      final exists = await _storage.userExists(email);
      if (exists) {
        _errorMessage = 'This email is already registered. Please sign in.';
        _setLoading(false);
        return false;
      }
      await _storage.registerUser(email, password, name);
      await _storage.setLoggedIn(email);
      _email = email;
      _displayName = name;
      _status = AuthStatus.authenticated;
      _setLoading(false);
      return true;
    }
  }

  // ── Sign In with Email ─────────────────────────────────────────────────────

  Future<bool> signInWithEmail(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final credential = await _firebaseAuth.signInWithEmail(
        email: email,
        password: password,
      );

      final user = credential.user;
      _email = user?.email ?? email;
      _displayName = user?.displayName;

      await _storage.setLoggedIn(_email!);

      _status = AuthStatus.authenticated;
      _setLoading(false);
      return true;
    } on FirebaseAuthException catch (e) {
      // Fallback to local storage if user was registered locally or offline
      final validLocal = await _storage.validateLogin(email, password);
      if (validLocal) {
        await _storage.setLoggedIn(email);
        _email = email;
        _status = AuthStatus.authenticated;
        _errorMessage = null;
        _setLoading(false);
        return true;
      }

      _errorMessage = _parseAuthException(e);
      _setLoading(false);
      return false;
    } catch (e) {
      final validLocal = await _storage.validateLogin(email, password);
      if (validLocal) {
        await _storage.setLoggedIn(email);
        _email = email;
        _status = AuthStatus.authenticated;
        _errorMessage = null;
        _setLoading(false);
        return true;
      }
      _errorMessage = 'Login failed. Please check your credentials and try again.';
      _setLoading(false);
      return false;
    }
  }

  // ── Sign In with Google ───────────────────────────────────────────────────

  Future<bool> signInWithGoogle() async {
    _setLoading(true);
    _errorMessage = null;

    try {
      final credential = await _firebaseAuth.signInWithGoogle();
      if (credential == null) {
        _setLoading(false);
        return false; // Canceled by user
      }

      final user = credential.user;
      if (user != null) {
        _email = user.email;
        _displayName = user.displayName;
        if (_email != null) {
          await _storage.registerUser(_email!, '', _displayName ?? 'Google User');
          await _storage.setLoggedIn(_email!);
        }
        _status = AuthStatus.authenticated;
        _setLoading(false);
        return true;
      }

      _errorMessage = 'Google sign-in failed. Please try again.';
      _setLoading(false);
      return false;
    } on FirebaseAuthException catch (e) {
      _errorMessage = _parseAuthException(e);
      _setLoading(false);
      return false;
    } catch (e) {
      _errorMessage = 'Google Sign-In is not configured for this device: ${e.toString()}';
      _setLoading(false);
      return false;
    }
  }

  // ── Sign Out ──────────────────────────────────────────────────────────────

  Future<void> signOut() async {
    await _firebaseAuth.signOut();
    await _storage.logout();
    _email = null;
    _displayName = null;
    _status = AuthStatus.unauthenticated;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  String _parseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found with this email. Please register first.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password. Please try again.';
      case 'email-already-in-use':
        return 'This email is already registered. Please sign in.';
      case 'weak-password':
        return 'Password is too weak. Please use at least 6 characters.';
      case 'invalid-email':
        return 'Please enter a valid email address.';
      case 'user-disabled':
        return 'This user account has been disabled.';
      case 'operation-not-allowed':
        return 'Google or Email Sign-In is not enabled in Firebase Console.';
      default:
        return e.message ?? 'Authentication error occurred (${e.code}).';
    }
  }
}
