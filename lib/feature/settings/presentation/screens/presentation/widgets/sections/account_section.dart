import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/feature/auth/presentation/cubit/auth_cubit.dart';
import '../../../../cubit/settings_cubit.dart';
import '../../../../cubit/settings_states.dart' hide SettingsState;
import '../settings_items.dart';
import '../settings_dialogs.dart';

/// Account section of settings
class AccountSection extends StatelessWidget {
  final VoidCallback onLogoutSuccess;

  const AccountSection({super.key, required this.onLogoutSuccess});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      buildWhen: (prev, curr) =>
          prev.isSyncing != curr.isSyncing ||
          prev.isLoggingOut != curr.isLoggingOut,
      builder: (context, state) {
        return Column(
          children: [
            // Sync Data
            // SettingsNavItem(
            //   icon: Icons.sync,
            //   title: 'Sync Data',
            //   iconColor: Colors.green,
            //   showLoading: state.isSyncing,
            //   onTap: () => _handleSync(context),
            // ),

            // Export Tasks
            // SettingsNavItem(
            //   icon: Icons.download_outlined,
            //   title: 'Export Tasks',
            //   iconColor: Colors.blue,
            //   onTap: () => _handleExport(context),
            // ),

            // Logout
            
          ],
        );
      },
    );
  }

  // Future<void> _handleSync(BuildContext context) async {
  //   final cubit = context.read<SettingsCubit>();
  //   final success = await cubit.syncData();

  //   if (context.mounted) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(success ? 'All data is synced!' : 'Sync failed. Please try again.'),
  //         behavior: SnackBarBehavior.floating,
  //         backgroundColor: success ? Colors.green : Colors.red,
  //       ),
  //     );
  //   }
  // }

  Future<void> _handleExport(BuildContext context) async {
    final cubit = context.read<SettingsCubit>();
    final result = await cubit.exportTasks();

    if (context.mounted) {
      if (result != null) {
        ExportSuccessDialog.show(
          context,
          message: 'Your tasks have been exported successfully.',
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Export failed. Please try again.'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  
}
