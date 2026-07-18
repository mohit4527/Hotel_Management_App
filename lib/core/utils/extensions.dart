import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Useful extensions for StayAI

// ─── String Extensions ──────────────────────────────────────────────────────
extension StringExtensions on String {
  /// Capitalize first letter
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  /// Title case
  String get titleCase {
    return split(' ').map((word) => word.capitalize).join(' ');
  }

  /// Check if string is valid email
  bool get isValidEmail {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(this);
  }

  /// Check if string is valid phone
  bool get isValidPhone {
    return RegExp(r'^[6-9]\d{9}$').hasMatch(replaceAll(' ', ''));
  }

  /// Truncate with ellipsis
  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }

  /// Format as Indian currency
  String get toIndianCurrency {
    final amount = double.tryParse(this);
    if (amount == null) return this;
    return '₹${NumberFormat('#,##,###').format(amount)}';
  }
}

// ─── Double/Int Extensions ──────────────────────────────────────────────────
extension NumberExtensions on num {
  /// Format as Indian currency
  String get toIndianCurrency {
    return '₹${NumberFormat('#,##,###').format(this)}';
  }

  /// Format as compact number (1K, 1M)
  String get toCompact {
    return NumberFormat.compact().format(this);
  }
}

// ─── DateTime Extensions ────────────────────────────────────────────────────
extension DateTimeExtensions on DateTime {
  /// Format as dd MMM yyyy
  String get toDisplayDate {
    return DateFormat('dd MMM yyyy').format(this);
  }

  /// Format as dd/MM/yyyy
  String get toShortDate {
    return DateFormat('dd/MM/yyyy').format(this);
  }

  /// Format as hh:mm a
  String get toTime {
    return DateFormat('hh:mm a').format(this);
  }

  /// Format as dd MMM yyyy, hh:mm a
  String get toDateTime {
    return DateFormat('dd MMM yyyy, hh:mm a').format(this);
  }

  /// Format as MMM yyyy
  String get toMonthYear {
    return DateFormat('MMM yyyy').format(this);
  }

  /// Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  /// Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year && month == yesterday.month && day == yesterday.day;
  }

  /// Get relative time string
  String get timeAgo {
    final now = DateTime.now();
    final diff = now.difference(this);
    if (diff.inSeconds < 60) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return toDisplayDate;
  }
}

// ─── BuildContext Extensions ─────────────────────────────────────────────────
extension ContextExtensions on BuildContext {
  /// Screen width
  double get screenWidth => MediaQuery.of(this).size.width;

  /// Screen height
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Is tablet
  bool get isTablet => screenWidth >= 600;

  /// Is dark mode
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  /// Theme
  ThemeData get theme => Theme.of(this);

  /// Text theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Color scheme
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Show snackbar
  void showSnackBar(String message, {bool isError = false}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : null,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  /// Show loading dialog
  void showLoadingDialog() {
    showDialog(
      context: this,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  /// Pop loading dialog
  void hideLoadingDialog() {
    Navigator.of(this).pop();
  }
}

// ─── Widget Extensions ───────────────────────────────────────────────────────
extension WidgetExtensions on Widget {
  /// Add padding
  Widget paddingAll(double value) => Padding(
        padding: EdgeInsets.all(value),
        child: this,
      );

  Widget paddingSymmetric({double horizontal = 0, double vertical = 0}) => Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
        child: this,
      );

  Widget paddingOnly({
    double left = 0,
    double right = 0,
    double top = 0,
    double bottom = 0,
  }) =>
      Padding(
        padding: EdgeInsets.only(left: left, right: right, top: top, bottom: bottom),
        child: this,
      );

  /// Center widget
  Widget get centered => Center(child: this);

  /// Expand widget
  Widget expanded({int flex = 1}) => Expanded(flex: flex, child: this);
}
