import 'package:flutter_riverpod/flutter_riverpod.dart';

/// State class for update password feature
class UpdatePasswordState {
  final String newPassword;
  final String confirmPassword;
  final bool isVerifying;
  final bool isPasswordVisible;
  final bool isConfirmPasswordVisible;
  final String? errorMessage;
  final bool isSuccess;

  const UpdatePasswordState({
    this.newPassword = '',
    this.confirmPassword = '',
    this.isVerifying = false,
    this.isPasswordVisible = false,
    this.isConfirmPasswordVisible = false,
    this.errorMessage,
    this.isSuccess = false,
  });

  UpdatePasswordState copyWith({
    String? newPassword,
    String? confirmPassword,
    bool? isVerifying,
    bool? isPasswordVisible,
    bool? isConfirmPasswordVisible,
    String? errorMessage,
    bool? isSuccess,
    bool clearError = false,
  }) {
    return UpdatePasswordState(
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      isVerifying: isVerifying ?? this.isVerifying,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isConfirmPasswordVisible: isConfirmPasswordVisible ?? this.isConfirmPasswordVisible,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}

/// StateNotifier for update password logic
class UpdatePasswordNotifier extends StateNotifier<UpdatePasswordState> {
  UpdatePasswordNotifier() : super(const UpdatePasswordState());

  void updateNewPassword(String newPassword) {
    state = state.copyWith(
      newPassword: newPassword,
      clearError: true, // Clear error when user types
    );
  }

  void updateConfirmPassword(String confirmPassword) {
    state = state.copyWith(
      confirmPassword: confirmPassword,
      clearError: true, // Clear error when user types
    );
  }

  void togglePasswordVisibility() {
    state = state.copyWith(
      isPasswordVisible: !state.isPasswordVisible,
    );
  }

  void toggleConfirmPasswordVisibility() {
    state = state.copyWith(
      isConfirmPasswordVisible: !state.isConfirmPasswordVisible,
    );
  }

  void clearPasswordError() {
    state = state.copyWith(clearError: true);
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters';
    }
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must include an uppercase letter';
    }
    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password must include a lowercase letter';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must include a number';
    }
    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must include a special character';
    }
    return null;
  }

  Future<void> verifyPasswords() async {
    // Validate new password
    final newPasswordError = _validatePassword(state.newPassword);
    if (newPasswordError != null) {
      state = state.copyWith(errorMessage: newPasswordError);
      return;
    }

    // Validate confirm password is not empty
    if (state.confirmPassword.isEmpty) {
      state = state.copyWith(errorMessage: 'Please confirm your password');
      return;
    }

    // Check if passwords match
    if (state.newPassword != state.confirmPassword) {
      state = state.copyWith(errorMessage: 'Passwords do not match');
      return;
    }

    // Start verification
    state = state.copyWith(isVerifying: true, clearError: true);

    try {
      // Simulate API call - Replace with actual API call
      await Future.delayed(const Duration(seconds: 2));

      state = state.copyWith(
        isVerifying: false,
        isSuccess: true,
      );
    } catch (e) {
      state = state.copyWith(
        isVerifying: false,
        errorMessage: 'An error occurred. Please try again.',
      );
    }
  }

  void reset() {
    state = const UpdatePasswordState();
  }
}

/// Provider for update password state
final updatePasswordProvider =
    StateNotifierProvider<UpdatePasswordNotifier, UpdatePasswordState>(
  (ref) => UpdatePasswordNotifier(),
);