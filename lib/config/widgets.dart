import 'package:flutter/material.dart';

class Widgets {
  Widgets._(); // private constructor
  static final instance = Widgets._();

  /// Reusable TextField for orange gradient background
  static Widget textField({
    required TextEditingController controller,
    String? label,
    String? hint,
    String? Function(String?)? validator,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
    IconData? prefixIcon,
    IconData? suffixIcon,
    double borderRadius = 12.0,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      cursorColor: Color(0xFFFF7F50), // bright orange cursor
      style: const TextStyle(color: Colors.grey), // input text color
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: const TextStyle(color: Colors.grey),
        hintStyle: const TextStyle(color: Colors.grey,fontWeight: FontWeight.w600,fontSize: 16),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
        suffixIcon: suffixIcon != null ? Icon(suffixIcon, color: Colors.grey) : null,
        contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),

        // Enabled (default) border
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: Colors.grey, width: 1.5),
        ),

        // Focused border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: Colors.grey, width: 2),
        ),

        // Error border (when validation fails)
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: Colors.redAccent, width: 2),
        ),

        // Focused + error border
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
      ),
    );
  }

  ///Resusable elevetedbutton
  static Widget elevatedButton({
    required String text,
    required VoidCallback onPressed,
    Color color = const Color(0xFFFF7F50),
    Color textColor = Colors.white,
    double borderRadius = 16.0,
    EdgeInsetsGeometry? padding,
    double height = 1.0,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: padding ?? const EdgeInsets.symmetric(vertical: 15, horizontal: 30), // ✅ smaller horizontal padding
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        elevation: 5,
      ),
      child: Center( // ✅ ensures text is centered vertically & horizontally
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            color: textColor,
            fontWeight: FontWeight.bold,
            height: height, // ✅ fixes vertical alignment

          ),
        ),
      ),
    );
  }




  static Widget salesCard({
    required String title,
    required double amount,
    required IconData icon,
    Color backgroundColor = Colors.white,
    Color textColor = Colors.black,
    Color iconColor = Colors.blue,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w500
                ),
              ),
              const SizedBox(height: 6),
              Text(
                "\$${amount.toStringAsFixed(2)}",
                style: TextStyle(
                  color: textColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
