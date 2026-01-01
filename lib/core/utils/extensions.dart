import 'package:intl/intl.dart';

extension StringExtension on String {
  /// Capitalizes first letter of each word
  String get capitalized => split(' ')
      .map((word) => word.isEmpty ? '' : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
      .join(' ');

  /// Formats Naira currency
  String toNaira({int decimalDigits = 0}) {
    final formatter = NumberFormat.currency(locale: 'en_NG', symbol: '₦', decimalDigits: decimalDigits);
    final number = double.tryParse(this) ?? 0.0;
    return formatter.format(number);
  }
}

extension DateTimeExtension on DateTime {
  /// Formats as "2 hours ago", "Yesterday", etc.
  String timeAgo() {
    final now = DateTime.now();
    final difference = now.difference(this);

    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inMinutes < 60) return '${difference.inMinutes}m ago';
    if (difference.inHours < 24) return '${difference.inHours}h ago';
    if (difference.inDays < 7) return '${difference.inDays}d ago';
    if (difference.inDays < 365) return DateFormat('MMM d').format(this);
    return DateFormat('MMM d, yyyy').format(this);
  }

  /// Nigerian standard date format
  String toNigerianFormat() => DateFormat('dd/MM/yyyy').format(this);
}