import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String label;
  final String? initialValue;
  final TextStyle? labelStyle;
  final String hint;
  final IconData? icon;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final double? borderRadius;
  final bool? textReadOnly;
  final bool? textEnabled;
  final String? errorText;
  final int? maxLines;
  final int? minLines;
  final bool expands;

  const AppTextField({
    super.key,
    this.controller,
    required this.hint,
    this.icon,
    required this.label,
    this.initialValue,
    this.labelStyle,
    this.obscureText = false,
    this.validator,
    this.suffixIcon,
    this.keyboardType,
    this.onChanged,
    this.borderRadius,
    this.textReadOnly,
    this.textEnabled,
    this.errorText,
    this.maxLines = 1, // default 1 line
    this.minLines,
    this.expands = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDisabled = (textEnabled == false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label.isNotEmpty
            ? Text(label, style: labelStyle ?? TextStyle(color: Colors.black))
            : SizedBox.shrink(),
        const SizedBox(height: 8),

        TextFormField(
          style: TextStyle(color: Colors.black),
          initialValue: initialValue,
          onChanged: onChanged,
          controller: controller,
          obscureText: obscureText,
          validator: validator,
          keyboardType: keyboardType,
          readOnly: textReadOnly ?? false,
          enabled: textEnabled ?? true,
          maxLines: expands ? null : maxLines,
          minLines: minLines,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: icon != null ? Icon(icon, color: Colors.grey) : null,
            suffixIcon: suffixIcon,
            hintStyle: TextStyle(color: Colors.black),
            filled: true,
            fillColor: isDisabled ? Colors.grey.shade200 : Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 4,
              horizontal: 4,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 8),
              borderSide: BorderSide(color: Colors.grey),
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 8),
              borderSide: BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 8),
              borderSide: BorderSide(color: Colors.grey),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 8),
              borderSide: BorderSide(color: Colors.grey),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 8),
              borderSide: BorderSide(color: Colors.grey),
            ),
            errorText: errorText,
          ),
        ),
      ],
    );
  }
}

class ConditionRadioButton extends StatelessWidget {
  final String selectedValue;
  final ValueChanged<String> onChanged;

  const ConditionRadioButton({
    super.key,
    required this.selectedValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    Widget genderItem({
      required String label,
      required String value, //value radionya
    }) {
      final isSelected = selectedValue == value;
      return Expanded(
        flex: 2,
        child: GestureDetector(
          onTap: () {
            onChanged(value);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Radio<String>(
                    value: value,
                    groupValue: selectedValue,
                    onChanged: (String? value) {
                      onChanged(value!);
                    },
                  ),

                  Expanded(child: Text(label)),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return
    //Baik / Lecet Ringan / Rusak / Sangat Rusak
    Row(
      children: [
        genderItem(label: "Baik", value: "baik"),
        SizedBox(width: 14),
        genderItem(label: "Lecet Ringan", value: "lecet"),
        SizedBox(width: 14),
        genderItem(label: "Rusak", value: "rusak"),
        SizedBox(width: 14),
        genderItem(label: "Sangat Rusak", value: "sangat"),
      ],
    );
    //);
  }
}

class MesinRadioButton extends StatelessWidget {
  final String selectedValue;
  final ValueChanged<String> onChanged;

  const MesinRadioButton({
    super.key,
    required this.selectedValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    Widget genderItem({
      required String label,
      required String value, //value radionya
    }) {
      final isSelected = selectedValue == value;
      return Expanded(
        flex: 2,
        child: GestureDetector(
          onTap: () {
            onChanged(value);
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Radio<String>(
                  value: value,
                  groupValue: selectedValue,
                  onChanged: (String? value) {
                    onChanged(value!);
                  },
                ),
                Expanded(child: Text(label)),
              ],
            ),
          ),
        ),
      );
    }

    return
    //Baik / Lecet Ringan / Rusak / Sangat Rusak
    Row(
      children: [
        genderItem(label: "Hidup", value: "hidup"),
        SizedBox(width: 14),
        genderItem(label: "Mati", value: "mati"),
      ],
    );
    //);
  }
}
