import 'package:flutter/material.dart';
import '../core/theme/AppColors.dart';

class AnimatedDropdown<T> extends StatefulWidget {
  final String label;
  final List<T> items;
  final T selectedValue;
  final Function(T value) onSelected;
  final String Function(T item)? displayText;

  const AnimatedDropdown({
    super.key,
    required this.label,
    required this.items,
    required this.selectedValue,
    required this.onSelected,
    this.displayText,
  });

  @override
  State<AnimatedDropdown<T>> createState() => _AnimatedDropdownState<T>();
}

class _AnimatedDropdownState<T> extends State<AnimatedDropdown<T>> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () => setState(() => _expanded = !_expanded),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border, width: 1.2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${widget.label}: ${widget.displayText != null ? widget.displayText!(widget.selectedValue) : widget.selectedValue}",
                  style: const TextStyle(
                    fontSize: 16,
                    color: AppColors.textPrimary,
                  ),
                ),
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: AppColors.icon,
                ),
              ],
            ),
          ),
        ),

        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          height: _expanded ? widget.items.length * 48.0 : 0,
          margin: const EdgeInsets.only(top: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryMedium.withOpacity(0.7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: ListView.builder(
              itemCount: widget.items.length,
              itemBuilder: (context, index) {
                final e = widget.items[index];
                return InkWell(
                  onTap: () {
                    widget.onSelected(e);
                    setState(() => _expanded = false);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    color: widget.selectedValue == e
                        ? AppColors.primaryMedium
                        : Colors.transparent,
                    child: Text(
                      widget.displayText != null
                          ? widget.displayText!(e)
                          : e.toString(),
                      style: TextStyle(
                        fontWeight: widget.selectedValue == e
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
