import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/feature/tasks/presentation/cubit/add_task_form_cubit.dart';
import 'package:todo/feature/tasks/presentation/screens/addtask/description_section.dart';


/// Description input section with focus-aware mic button
class DescriptionInputSection extends StatefulWidget {
  final TextEditingController controller;
  final void Function(bool isListening) onMicTap;

  const DescriptionInputSection({
    super.key,
    required this.controller,
    required this.onMicTap,
  });

  @override
  State<DescriptionInputSection> createState() => _DescriptionInputSectionState();
}

class _DescriptionInputSectionState extends State<DescriptionInputSection> {
  final _focusNode = FocusNode();
  bool _hasFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (_hasFocus != _focusNode.hasFocus) {
      setState(() {
        _hasFocus = _focusNode.hasFocus;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AddTaskFormCubit, AddTaskFormState, bool>(
      selector: (state) => state.listeningField == 'description',
      builder: (context, isListening) {
        return DescriptionSection(
          controller: widget.controller,
          focusNode: _focusNode,
          isListening: isListening,
          showMic: _hasFocus,
          onMicTap: () => widget.onMicTap(isListening),
        );
      },
    );
  }
}