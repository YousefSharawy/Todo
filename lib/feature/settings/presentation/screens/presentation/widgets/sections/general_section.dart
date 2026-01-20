// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../../../../cubit/settings_cubit.dart';
// import '../settings_items.dart';
// import '../settings_pickers.dart';

// /// General section of settings
// class GeneralSection extends StatelessWidget {
//   const GeneralSection({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<SettingsCubit, SettingsState>(
//       buildWhen: (prev, curr) =>
//           prev.startOfWeek != curr.startOfWeek ||
//           prev.autoDeleteCompleted != curr.autoDeleteCompleted,
//       builder: (context, state) {
//         final cubit = context.read<SettingsCubit>();

//         return Column(
//           children: [
//             // Start of Week
//             SettingsNavItem(
//               icon: Icons.calendar_today_outlined,
//               title: 'Start of Week',
//               value: state.startOfWeek,
//               iconColor: Colors.teal,
//               onTap: () => StartOfWeekPicker.show(
//                 context,
//                 currentValue: state.startOfWeek,
//                 onSelected: cubit.setStartOfWeek,
//               ),
//             ),

//             // Auto-delete Completed
//             SettingsNavItem(
//               icon: Icons.auto_delete_outlined,
//               title: 'Auto-delete Completed',
//               value: state.autoDeleteCompleted,
//               iconColor: Colors.amber,
//               onTap: () => AutoDeletePicker.show(
//                 context,
//                 currentValue: state.autoDeleteCompleted,
//                 onSelected: cubit.setAutoDeleteCompleted,
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }
