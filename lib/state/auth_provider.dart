import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({required this.authService}) {
    _subscription = authService.onAuthStateChanged.listen((event) {
      user = event;
      notifyListeners();
    });
  }

  final AuthService authService;
  StreamSubscription<User?>? _subscription;

  User? user;
  bool isBusy = false;
  String? error;

  bool get isLoggedIn => user != null;

  Future<void> signIn(String email, String password) async {
    await _runWithLoader(() async {
      error = null;
      await authService.signIn(email, password);
    });
  }

  Future<void> register(String email, String password) async {
    await _runWithLoader(() async {
      error = null;
      await authService.register(email, password);
    });
  }

  Future<void> signOut() async {
    await authService.signOut();
  }

  Future<void> _runWithLoader(Future<void> Function() action) async {
    isBusy = true;
    notifyListeners();
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      error = e.message;
    } catch (e) {
      error = e.toString();
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
