// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../../cubit/settings_cubit.dart';
// import '../settings_items.dart';
// import '../settings_pickers.dart';

// /// Notifications section of settings
// class NotificationsSection extends StatelessWidget {
//   const NotificationsSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SettingsCubit, SettingsState>(
//       buildWhen: (prev, curr) =>
//           prev.notificationsEnabled != curr.notificationsEnabled ||
//           prev.soundEnabled != curr.soundEnabled ||
//           prev.reminderTime != curr.reminderTime,
//       builder: (context, state) {
//         final cubit = context.read<SettingsCubit>();

//         return Column(
//           children: [
//             // Push Notifications
//             SettingsToggleItem(
//               icon: Icons.notifications_outlined,
//               title: 'Push Notifications',
//               subtitle: 'Receive task reminders',
//               value: state.notificationsEnabled,
//               onChanged: cubit.toggleNotifications,
//             ),

//             // Sound
//             SettingsToggleItem(
//               icon: Icons.volume_up_outlined,
//               title: 'Sound',
//               subtitle: 'Play sound for notifications',
//               value: state.soundEnabled,
//               onChanged: cubit.toggleSound,
//               iconColor: Colors.orange,
//             ),

//             // Default Reminder
//             SettingsNavItem(
//               icon: Icons.access_time,
//               title: 'Default Reminder',
//               value: state.reminderTime,
//               iconColor: Colors.green,
//               onTap: () => ReminderTimePicker.show(
//                 context,
//                 currentValue: state.reminderTime,
//                 onSelected: cubit.setReminderTime,
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
