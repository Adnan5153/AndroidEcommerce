import 'package:intl/intl.dart';

class TFormatter {
  // Date formatter
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();
    return DateFormat('dd-MMMM-yyyy').format(date);
  }

  // Currency Formatter
  static String formatCurrency(double amount) {
    return NumberFormat.currency(locale: 'en_US', symbol: '\$').format(amount);
  }

  // Phone number formatter
  static String formatPhoneNumber(String phoneNumber) {
    //   this is for a 10-digit US Phone Number Format: (123) 646-4638
    if (phoneNumber.length == 10) {
      return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)} ${phoneNumber.substring(6)}';
    } else if (phoneNumber.length == 11) {
      return '(${phoneNumber.substring(0, 4)}) ${phoneNumber.substring(4, 7)} ${phoneNumber.substring(7)}';
    }
    return phoneNumber;
  }

// International Phone Number Formatter
  static String internationalFormatPhoneNumber(String phoneNumber) {
    var digitOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    // Extract the Country Code From digitOnly
    String countryCode = '+${digitOnly.substring(0, 2)}';
    digitOnly = digitOnly.substring(2);

    // Add the Remaining Digits with proper formatting
    final formattedNumber = StringBuffer();
    formattedNumber.write(countryCode);

    int i = 0;
    while (i < digitOnly.length) {
      int groupLength = 2;
      if (i == 0 && countryCode == '+1') {
        groupLength = 3; // For US numbers, the first group is 3 digits
      }
      int end = i + groupLength;
      formattedNumber.write(digitOnly.substring(i, end));

      if (end < digitOnly.length) {
        formattedNumber.write(' '); // Add space between groups
      }
      i = end;
    }
    return formattedNumber.toString();
  }
}
