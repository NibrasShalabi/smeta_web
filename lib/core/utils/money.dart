// core/utils/money.dart
import 'package:intl/intl.dart' hide TextDirection;

/// تنسيق موحّد للمبالغ بالدولار بكل الموقع.
final usd = NumberFormat.currency(locale: 'en', symbol: r'$', decimalDigits: 0);
