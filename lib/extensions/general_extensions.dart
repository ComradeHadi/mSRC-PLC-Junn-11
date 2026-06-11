import '../models/itineraries_due.dart';

extension CustomTargetToString on Target {
  String customToString() {
    String str = this.toString().split('.').last.toLowerCase();
    if (str.endsWith('output')) {
      str = str.replaceFirst('_output', '');
    }
    return str.capitalizeFirst();
  }
}


extension CapitalizeFirstWord on String {
  String capitalizeFirst() {
    if (isEmpty) {
      return this;
    }
    return this[0].toUpperCase() + substring(1);
  }
}