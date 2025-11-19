import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final bool obscureText;
  final String? label;
  final Color? borderColor;
  final Widget? suffixIcon;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.icon,
    this.obscureText = false,
    this.label,
    this.borderColor,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label != null) ...[
            Text(
              label!,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Color(0xFF191919),
              ),
            ),
            const SizedBox(height: 4),
          ],
          Container(
            width: double.infinity,
            height: 48,
            clipBehavior: Clip.antiAlias,
            decoration: ShapeDecoration(
              shape: RoundedRectangleBorder(
                side: BorderSide(
                  width: 1,
                  color: borderColor ?? const Color(0xFF191919),
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Row(
              children: [
                // Prefix Icon
                Container(
                  width: 42,
                  height: 52,
                  alignment: Alignment.center,
                  child: Icon(
                    icon,
                    color: const Color(0xFF191919),
                    size: 20,
                  ),
                ),
                // TextField
                // TextField
                Expanded(
                  child: TextField(
                    controller: controller,
                    obscureText: obscureText,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFF191919),
                    ),
                    decoration: InputDecoration(
                      hintText: hintText,
                      hintStyle: TextStyle(
                        color: Colors.grey[400],
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.only(right: 6), // Ubah ini
                    ),
                  ),
                ),
                // Suffix Icon
                if (suffixIcon != null)
                  Container(
                    width: 52,
                    height: 52,
                    alignment: Alignment.center,
                    child: suffixIcon!,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}