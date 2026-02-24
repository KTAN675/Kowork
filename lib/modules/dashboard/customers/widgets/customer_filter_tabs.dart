import 'package:flutter/material.dart';
import '../../../../constant/app_theme.dart';

class CustomerFilterTabs extends StatelessWidget {

  final String selected;
  final Function(String) onSelect;

  const CustomerFilterTabs({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        _chip("All"),
        const SizedBox(width: 12),
        _chip("New"),
        const SizedBox(width: 12),
        _chip("Old"),

        const Spacer(),

        const Icon(Icons.tune_rounded),
      ],
    );
  }

  Widget _chip(String text) {
    final isSelected = text == selected;

    return GestureDetector(
      onTap: () => onSelect(text),
      child: Container(
        // duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 9),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.primaryGradient : null,
          color: isSelected ? null : const Color(0xffF1F2F4),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Text(
          text,
          style: AppTextStyles.subBody.copyWith(
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : const Color(0xff2B2B2B),
          ),
        ),
      ),
    );
  }}