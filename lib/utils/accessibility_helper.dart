import 'package:flutter/material.dart';
import 'dart:math' as math;

class AccessibilityHelper {
  // Semantic labels for common UI elements
  static const String addToCartLabel = 'Add to cart';
  static const String removeFromCartLabel = 'Remove from cart';
  static const String incrementQuantityLabel = 'Increase quantity';
  static const String decrementQuantityLabel = 'Decrease quantity';
  static const String restaurantImageLabel = 'Restaurant image';
  static const String foodItemImageLabel = 'Food item image';
  static const String deliveryStatusLabel = 'Delivery status';
  static const String orderTrackingLabel = 'Order tracking progress';
  static const String profileImageLabel = 'Profile image';
  static const String callRiderLabel = 'Call rider';
  
  // Accessibility-friendly text styles
  static TextStyle getAccessibleTextStyle({
    required BuildContext context,
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
  }) {
    // Get the current text scale factor for accessibility
    final textScaleFactor = MediaQuery.of(context).textScaleFactor;
    
    return TextStyle(
      fontSize: (fontSize ?? 16) * textScaleFactor,
      fontWeight: fontWeight ?? FontWeight.normal,
      color: color ?? Theme.of(context).textTheme.bodyLarge?.color,
    );
  }
  
  // Semantic wrapper for interactive elements
  static Widget semanticButton({
    required Widget child,
    required String label,
    String? hint,
    VoidCallback? onTap,
  }) {
    return Semantics(
      button: true,
      label: label,
      hint: hint,
      child: ExcludeSemantics(
        child: InkWell(
          onTap: onTap,
          child: child,
        ),
      ),
    );
  }
  
  // Semantic wrapper for images
  static Widget semanticImage({
    required Widget child,
    required String label,
    String? hint,
  }) {
    return Semantics(
      image: true,
      label: label,
      hint: hint,
      child: child,
    );
  }
  
  // Ensure sufficient contrast ratio
  static bool hasSufficientContrast(Color foreground, Color background) {
    // Calculate luminance
    double luminance(Color color) {
      final r = color.red / 255.0;
      final g = color.green / 255.0;
      final b = color.blue / 255.0;
      
      return 0.2126 * (r > 0.03928 ? math.pow((r + 0.055) / 1.055, 2.4) : r / 12.92) +
          0.7152 * (g > 0.03928 ? math.pow((g + 0.055) / 1.055, 2.4) : g / 12.92) +
          0.0722 * (b > 0.03928 ? math.pow((b + 0.055) / 1.055, 2.4) : b / 12.92);
    }
    
    final lum1 = luminance(foreground);
    final lum2 = luminance(background);
    final ratio = (lum1 + 0.05) / (lum2 + 0.05);
    
    // WCAG AA standard: 4.5:1 for normal text, 3:1 for large text
    return ratio >= 4.5;
  }
}