import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo/core/di/service_locator.dart';
import 'package:todo/core/resources/color_manager.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_cubit.dart';
import 'package:todo/feature/auth/presentation/screens/login_screen.dart';
import 'package:todo/feature/on_boarding/on_boarding_screen.dart';
import 'package:todo/feature/settings/presentation/cubit/settings_cubit.dart';
import 'package:todo/feature/settings/presentation/screens/presentation/widgets/sections/account_section.dart';
import 'package:todo/feature/settings/presentation/screens/presentation/widgets/sections/general_section.dart';
import 'package:todo/feature/settings/presentation/screens/presentation/widgets/sections/notifications_section.dart';
import 'package:todo/feature/settings/presentation/screens/presentation/widgets/sections/support_section.dart';
import 'package:todo/feature/settings/presentation/screens/presentation/widgets/settings_dialogs.dart';
import 'package:todo/feature/settings/presentation/screens/presentation/widgets/settings_items.dart';
import 'package:todo/feature/settings/presentation/screens/presentation/widgets/settings_profile_header.dart';

import '../../../../domain/repositories/settings_repository.dart';



/// Settings Screen - Clean, minimal design
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Note: In production, inject repository via dependency injection
    // Example with GetIt:
    create: (_) => SettingsCubit(repository: getIt<SettingsRepository>())..loadSettings();
    
    return BlocProvider(
      create: (_) => SettingsCubit(
        repository: context.read(), // Get from parent provider
      )..loadSettings(),
      child: const _SettingsContent(),
    );
  }
}

class _SettingsContent extends StatelessWidget {
  const _SettingsContent();

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;

    return SingleChildScrollView(
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [        
            const _SettingsHeader(),
        
            SizedBox(height: 8.h),
        
            // Profile Header
            SettingsProfileHeader(
              userName: _getUserName(user),
              userEmail: user?.email,
              avatarUrl: user?.userMetadata?['avatar_url'],
              onEditProfile: () => _showEditProfileInfo(context),
            ),
        
            // const SettingsSectionHeader(title: 'Notifications'),
            // const NotificationsSection(),
        
            // // General Section
            // const SettingsSectionHeader(title: 'General'),
            // const GeneralSection(),
        
            // // Support Section
            // const SettingsSectionHeader(title: 'Support'),
        
            // Account Section
            // const SettingsSectionHeader(title: 'Account'),
            // AccountSection(
            //   onLogoutSuccess: () => _navigateToLogin(context),
            // ),
          // SettingsActionItem(
          //     icon: Icons.logout,
          //     title: 'Logout',
          //     isDestructive: true,
          //     showLoading: state.isLoggingOut,
          //     onTap: () => _handleLogout(context),
          //   ),
          //   SizedBox(height: 40.h),
        
            // App Version
            const _AppVersion(),
        
            // SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  String _getUserName(User? user) {
    return user?.userMetadata?['name'] ??
        user?.userMetadata?['full_name'] ??
        user?.email?.split('@').first ??
        'User';
  }

  void _showEditProfileInfo(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Edit profile coming soon!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _navigateToLogin(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) =>  OnBoardingScreen()),
      (route) => false,
    );
  }
}
Future<void> _handleLogout(BuildContext context) async {
    final confirmed = await LogoutDialog.show(context);
    
    if (confirmed == true && context.mounted) {
      final cubit = context.read<AuthCubit>();
      await cubit.logout();
      
      if (context.mounted) {
        // onLogoutSuccess();
      }
    }
  }
// ============================================
// SMALL WIDGETS
// ============================================

class _SettingsHeader extends StatelessWidget {
  const _SettingsHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Text(
        'Settings',
        style: TextStyle(
          fontSize: 28.sp,
          fontWeight: FontWeight.bold,
          color: ColorManager.textTitle,
        ),
      ),
    );
  }
}

class _AppVersion extends StatelessWidget {
  const _AppVersion();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Version 0.0.0',
        style: TextStyle(
          fontSize: 12.sp,
          color: ColorManager.grayCool800.withOpacity(0.5),
        ),
      ),
    );
  }
}
