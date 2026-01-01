import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class CurrencyInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) return newValue.copyWith(text: '');

    final cleaned = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    final number = double.tryParse(cleaned) ?? 0.0;
    final formatter = NumberFormat.currency(locale: 'en_NG', symbol: '₦', decimalDigits: 0);
    final formatted = formatter.format(number / 100); // Handle kobo if needed

    return newValue.copyWith(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class NigerianDateFormatter {
  static String formatDate(DateTime date) => DateFormat('EEEE, d MMMM yyyy').format(date);
  static String formatDateShort(DateTime date) => DateFormat('dd/MM/yyyy').format(date);
}