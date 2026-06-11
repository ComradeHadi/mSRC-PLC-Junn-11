import 'package:intl/intl.dart';

extension CustomDateTimeFormatting on DateTime {
  String toCustomFormat() {
    String suffix = 'th';
    int day = this.day;
    if (day == 1 || day == 21 || day == 31) {
      suffix = 'st';
    } else if (day == 2 || day == 22) {
      suffix = 'nd';
    } else if (day == 3 || day == 23) {
      suffix = 'rd';
    }

    return DateFormat('EEE, d\'$suffix\' MMMM, yyyy').format(this);
  }
}