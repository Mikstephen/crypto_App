// lib/providers/signup_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupState {
  final String? emailError;
  final String? passwordError;
  final bool isPasswordVisible;
  final bool isLoading;

  SignupState({
    this.emailError,
    this.passwordError,
    this.isPasswordVisible = false,
    this.isLoading = false,
  });

  SignupState copyWith({
    String? emailError,
    String? passwordError,
    bool? isPasswordVisible,
    bool? isLoading,
    bool clearEmailError = false,
    bool clearPasswordError = false,
  }) {
    return SignupState(
      emailError: clearEmailError ? null : (emailError ?? this.emailError),
      passwordError: clearPasswordError ? null : (passwordError ?? this.passwordError),
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class SignupNotifier extends StateNotifier<SignupState> {
  SignupNotifier() : super(SignupState());

  void clearEmailError() {
    state = state.copyWith(clearEmailError: true);
  }

  void clearPasswordError() {
    state = state.copyWith(clearPasswordError: true);
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isPasswordVisible: !state.isPasswordVisible);
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(value)) return 'Please enter a valid email';
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'Min 6 characters';
    if (!value.contains(RegExp(r'[A-Z]'))) return 'Must include uppercase';
    if (!value.contains(RegExp(r'[a-z]'))) return 'Must include lowercase';
    if (!value.contains(RegExp(r'[0-9]'))) return 'Must include number';
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]')))
      return 'Must include special character';
    return null;
  }

  bool validate(String email, String password) {
    final emailError = _validateEmail(email);
    final passwordError = _validatePassword(password);

    state = state.copyWith(
      emailError: emailError,
      passwordError: passwordError,
    );

    return emailError == null && passwordError == null;
  }

  // Optional: Add signup logic here
  Future<bool> signup(String email, String password) async {
    state = state.copyWith(isLoading: true);
    
    try {
      // Add your signup API call here
      await Future.delayed(const Duration(seconds: 10)); // Simulated API call
      
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        emailError: 'Signup failed. Please try again.',
      );
      return false;
    }
  }
}

final signupProvider = StateNotifierProvider.autoDispose<SignupNotifier, SignupState>((ref) {
  return SignupNotifier();
});