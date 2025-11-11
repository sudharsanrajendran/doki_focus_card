import 'package:doki_ai_task/core/utils/Constants/Const_Strings.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodel/focus_viewmodel.dart';


class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<FocusViewModel>(context);

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: vm.startSession,
            child: Text(ConstString.StartNow),
          )
         ,
        ),
        const SizedBox(width: 10),
        Expanded(
            child: OutlinedButton(
              onPressed: (){},
              child: Text(ConstString.Schedule),
            )

        ),
      ],
    );
  }
}
