import 'package:flutter_riverpod/flutter_riverpod.dart';

// State class for forget password
class ForgetPasswordState {
  final String email;
  final bool isVerifying;
  final String? errorMessage;
  final bool isSuccess;

  ForgetPasswordState({
    this.email = '',
    this.isVerifying = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  ForgetPasswordState copyWith({
    String? email,
    bool? isVerifying,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return ForgetPasswordState(
      email: email ?? this.email,
      isVerifying: isVerifying ?? this.isVerifying,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

// StateNotifier for forget password logic
class ForgetPasswordNotifier extends StateNotifier<ForgetPasswordState> {
  ForgetPasswordNotifier() : super(ForgetPasswordState());

  void updateEmail(String email) {
    state = state.copyWith(email: email, errorMessage: null);
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Email is required';
    final regex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(value)) return 'Please enter a valid email';
    return null;
  }

  Future<void> verifyEmail() async {
    final validation = validateEmail(state.email);
    
    if (validation != null) {
      state = state.copyWith(errorMessage: validation);
      return;
    }

    state = state.copyWith(isVerifying: true, errorMessage: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));
      
      // TODO: Replace with actual API call
      // await _authService.sendPasswordResetEmail(state.email);
      
      state = state.copyWith(
        isVerifying: false,
        isSuccess: true,
      );
    } catch (e) {
      state = state.copyWith(
        isVerifying: false,
        errorMessage: 'Failed to send verification email. Please try again.',
      );
    }
  }

  void reset() {
    state = ForgetPasswordState();
  }
}

// Provider for ForgetPasswordNotifier
final forgetPasswordProvider = 
    StateNotifierProvider<ForgetPasswordNotifier, ForgetPasswordState>(
  (ref) => ForgetPasswordNotifier(),
);