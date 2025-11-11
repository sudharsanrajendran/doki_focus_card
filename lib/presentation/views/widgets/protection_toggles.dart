import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/AppColors.dart';
import '../../../core/utils/Constants/Const_Strings.dart';
import '../../viewmodel/focus_viewmodel.dart';

class ProtectionToggles extends StatelessWidget {
  const ProtectionToggles({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<FocusViewModel>(context);

    return Column(
      children: [
        SwitchListTile(
          secondary: Icon(
            vm.state.muteChats ? Icons.volume_off : Icons.volume_up,
            color: AppColors.primary,
          ),
          title: Text(ConstString.MuteChat),
          value: vm.state.muteChats,
          onChanged: vm.toggleMute,
        ),

        SwitchListTile(
          secondary: Icon(
            Icons.remove_circle,
            color:  AppColors.primary,

          ),
          title: Text(ConstString.autodecline),
          value: vm.state.autoDecline,
          onChanged: vm.toggleAutoDecline,
        ),
      ],
    );
  }
}
