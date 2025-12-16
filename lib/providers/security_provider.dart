
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SecuritySettings {
  final bool biometricEnabled;
  final bool twoFactorEnabled;
  final bool loginNotifications;

  const SecuritySettings({
    required this.biometricEnabled,
    required this.twoFactorEnabled,
    required this.loginNotifications,
  });

  SecuritySettings copyWith({
    bool? biometricEnabled,
    bool? twoFactorEnabled,
    bool? loginNotifications,
  }) {
    return SecuritySettings(
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      twoFactorEnabled: twoFactorEnabled ?? this.twoFactorEnabled,
      loginNotifications: loginNotifications ?? this.loginNotifications,
    );
  }
}

final securitySettingsProvider =
    StateNotifierProvider<SecuritySettingsNotifier, SecuritySettings>((ref) {
  return SecuritySettingsNotifier();
});

class SecuritySettingsNotifier extends StateNotifier<SecuritySettings> {
  SecuritySettingsNotifier()
      : super(const SecuritySettings(
          biometricEnabled: true,
          twoFactorEnabled: false,
          loginNotifications: true,
        ));

  void toggleBiometric(bool value) {
    state = state.copyWith(biometricEnabled: value);
    // TODO: Save to local storage or API
    // _saveToStorage();
  }

  void toggleTwoFactor(bool value) {
    state = state.copyWith(twoFactorEnabled: value);
    // TODO: Save to local storage or API
  }

  void toggleLoginNotifications(bool value) {
    state = state.copyWith(loginNotifications: value);
    // TODO: Save to local storage or API
  }

  
}

// ─────────────────────────────────────────────────────────────
// PASSWORD CHANGE PROVIDER
// ─────────────────────────────────────────────────────────────

final passwordChangeProvider =
    StateNotifierProvider<PasswordChangeNotifier, AsyncValue<void>>((ref) {
  return PasswordChangeNotifier();
});

class PasswordChangeNotifier extends StateNotifier<AsyncValue<void>> {
  PasswordChangeNotifier() : super(const AsyncValue.data(null));

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    state = const AsyncValue.loading();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // TODO: Call your actual API
      // await authService.changePassword(currentPassword, newPassword);
      
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}

// ─────────────────────────────────────────────────────────────
// ACCOUNT DELETION PROVIDER
// ─────────────────────────────────────────────────────────────

final accountDeletionProvider =
    StateNotifierProvider<AccountDeletionNotifier, AsyncValue<void>>((ref) {
  return AccountDeletionNotifier();
});

class AccountDeletionNotifier extends StateNotifier<AsyncValue<void>> {
  AccountDeletionNotifier() : super(const AsyncValue.data(null));

  Future<void> deleteAccount() async {
    state = const AsyncValue.loading();
    
    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // TODO: Call your actual API
      // await authService.deleteAccount();
      
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}
