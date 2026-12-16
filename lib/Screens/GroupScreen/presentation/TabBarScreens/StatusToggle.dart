import 'package:flutter/material.dart';
import '../../../../Core/Style/coloursExtention.dart';
import 'ToggleOption.dart';

class StatusToggle<T> extends StatelessWidget {
  const StatusToggle({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final T value;
  final List<ToggleOption<T>> options;
  final ValueChanged<T> onChanged;
  @override
  Widget build(BuildContext context) {
    var themeColor = Theme.of(context).extension<TutorDeskColours>();
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: themeColor!.primaryOffWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: themeColor!.primaryBlack.withOpacity(0.06)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _item(options[0].value, options[0].iconData == null ?  Icons.check_rounded : options[0].iconData!, themeColor),
          _item(options[1].value, options[1].iconData == null ?  Icons.access_time_rounded : options[1].iconData!, themeColor),
          _item(options[2].value, options[2].iconData == null ?  Icons.close_rounded : options[2].iconData!, themeColor),
        ],
      ),
    );
  }
  Widget _item(T status, IconData icon, var themeColor) {
    final selected = value == status;
    return GestureDetector(
      onTap: () => onChanged(status),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 44,
        height: 40,
        decoration: BoxDecoration(
          color: selected ? themeColor?.primaryColour : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 20,
          color: selected ? Colors.white : themeColor?.textGrey,
        ),
      ),
    );
  }
}