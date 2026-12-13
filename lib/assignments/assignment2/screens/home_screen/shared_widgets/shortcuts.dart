import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/managers/strings_manager.dart';
import 'package:flutter_assignment1/assignments/assignment2/core/widgets/title_text_widget.dart';

class Shortcuts extends StatelessWidget {
  const Shortcuts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [TitleTextWidget(text: StringsManager.shortcuts)]);
  }
}
