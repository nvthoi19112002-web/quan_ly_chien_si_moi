import 'package:flutter/material.dart';

class CustomInputField extends StatelessWidget {
  final String? label;
  final String? hint;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final TextInputType keyboardType;
  final bool readOnly;
  final InputDecoration? decoration; // 🌟 THÊM THAM SỐ DECORATION 🌟

  const CustomInputField({
    this.label,
    this.hint,
    this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.readOnly = false,
    this.decoration, // Khai báo tham số trong constructor
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // Lấy theme Decoration đã thiết lập trong MaterialApp
    final themeDecoration = Theme.of(context).inputDecorationTheme;

    // Tạo InputDecoration cuối cùng
    InputDecoration finalDecoration =
        (decoration ?? const InputDecoration()).copyWith(
      // Lấy các giá trị mặc định từ theme
      border: themeDecoration.border,
      filled: themeDecoration.filled,
      fillColor: themeDecoration.fillColor,
      contentPadding: themeDecoration.contentPadding,
      labelStyle: themeDecoration.labelStyle,

      // Áp dụng label và hint từ CustomInputField, hoặc ghi đè từ decoration
      hintText: hint ?? decoration?.hintText,
      labelText: decoration?.labelText ??
          label, // Sử dụng label của bạn làm labelText mặc định
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ❌ BỎ Text Widget thủ công nếu dùng labelText trong InputDecoration
        // Giữ lại nếu bạn muốn label nằm trên top (theo thiết kế cũ):

        Text(
          label ?? '',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8.0),

        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          readOnly: readOnly,
          // 🌟 TRUYỀN THAM SỐ DECORATION ĐÃ TỔNG HỢP 🌟
          decoration: finalDecoration,
        ),
        const SizedBox(height: 16.0),
      ],
    );
  }
}
