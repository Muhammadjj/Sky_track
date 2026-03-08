import 'package:intl/intl.dart';

class DateHelper {
  static String formattedDate({
    required String inputDate,
    required String format,
  }) =>
      DateFormat(format).format(DateTime.parse(inputDate));
}
