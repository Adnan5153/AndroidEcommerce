import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

/// A utility class providing static helper functions for common operations in the app.
class THelperFunctions {
  /// Returns a Color object based on the provided string value, or null if no match is found.
  /// This is used to map color names to Flutter Colors for product attributes.
  static Color? getColor(String value) {
    // Define the product specific colors here and it will match the attribute colors
    if (value == 'Green') {
      return Colors.green;
    } else if (value == 'Red') {
      return Colors.red;
    } else if (value == 'Blue') {
      return Colors.blue;
    } else if (value == 'Yellow') {
      return Colors.yellow;
    } else if (value == 'Black') {
      return Colors.black;
    } else if (value == 'White') {
      return Colors.white;
    } else if (value == 'Purple') {
      return Colors.purple;
    } else if (value == 'Orange') {
      return Colors.orange;
    } else if (value == 'Pink') {
      return Colors.pink;
    } else if (value == 'Brown') {
      return Colors.brown;
    } else if (value == 'Cyan') {
      return Colors.cyan;
    } else if (value == 'Teal') {
      return Colors.teal;
    } else if (value == 'Lime') {
      return Colors.lime;
    } else if (value == 'Indigo') {
      return Colors.indigo;
    } else if (value == 'Amber') {
      return Colors.amber;
    } else if (value == 'Grey') {
      return Colors.grey;
    } else if (value == 'Deep Purple') {
      return Colors.deepPurple;
    } else if (value == 'Deep Orange') {
      return Colors.deepOrange;
    } else if (value == 'Light Blue') {
      return Colors.lightBlue;
    } else if (value == 'Light Green') {
      return Colors.lightGreen;
    } else if (value == 'Blue Grey') {
      return Colors.blueGrey;
    } else {
      return null;
    } // Return null if no match is found
  }

  /// Displays a SnackBar with the given message using the current context.
  static void showSnackBar(String message) {
    ScaffoldMessenger.of(Get.context!).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  /// Shows an AlertDialog with the specified title and message.
  static void showAlert(String title, String message) {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  /// Navigates to the provided screen widget using a MaterialPageRoute.
  static void navigateToScreen(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  /// Truncates the given text to the specified maxLength, appending '...' if truncated.
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) {
      return text;
    } else {
      return '${text.substring(0, maxLength)}...';
    }
  }

  /// Checks if the current theme is dark mode based on the provided context.
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  /// Returns the size of the screen using MediaQuery.
  static Size screenSize() {
    return MediaQuery.of(Get.context!).size;
  }

  /// Returns the width of the screen using MediaQuery.
  static double screenWidth() {
    return MediaQuery.of(Get.context!).size.width;
  }

  /// Returns the height of the screen using MediaQuery.
  static double screenHeight() {
    return MediaQuery.of(Get.context!).size.height;
  }

  /// Formats the given DateTime to a string using the specified format (default: 'dd MMMM yyyy').
  static String getFormattedDate(DateTime date,
      {String format = 'dd MMMM yyyy'}) {
    return DateFormat(format).format(date);
  }

  /// Removes duplicates from the provided list by converting to a set and back to a list.
  static List<T> removeDuplicates<T>(List<T> list) {
    return list.toSet().toList();
  }

  /// Wraps a list of widgets into rows, each containing up to rowSize widgets.
  static List<Widget> wrapWidgets(List<Widget> widgets, int rowSize) {
    final wrappedList = <Widget>[];
    for (var i = 0; i < widgets.length; i += rowSize) {
      final rowChildren = widgets.sublist(
          i, i + rowSize > widgets.length ? widgets.length : i + rowSize);
      wrappedList.add(Row(children: rowChildren));
    }
    return wrappedList;
  }
}
