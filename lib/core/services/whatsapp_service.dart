import 'package:url_launcher/url_launcher.dart';

enum MessageChannel { sms, whatsapp }

enum WhatsAppOpenStatus { opened, invalidPhone, unavailable }

class WhatsAppService {
  static const _defaultCountryCode = '256';

  static String? normalizePhoneNumber(String phone) {
    final value = phone.trim();
    if (value.isEmpty) return null;

    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return null;

    String internationalNumber;
    if (value.startsWith('+')) {
      internationalNumber = digits;
    } else if (value.startsWith('00')) {
      internationalNumber = digits.substring(2);
    } else if (digits.startsWith('${_defaultCountryCode}0')) {
      internationalNumber =
          '$_defaultCountryCode${digits.substring(_defaultCountryCode.length + 1)}';
    } else if (digits.startsWith(_defaultCountryCode)) {
      internationalNumber = digits;
    } else if (digits.startsWith('0')) {
      internationalNumber = '$_defaultCountryCode${digits.substring(1)}';
    } else if (digits.length == 9) {
      internationalNumber = '$_defaultCountryCode$digits';
    } else if (digits.length > 9) {
      internationalNumber = digits;
    } else {
      return null;
    }

    if (internationalNumber.startsWith('${_defaultCountryCode}0')) {
      internationalNumber =
          '$_defaultCountryCode${internationalNumber.substring(_defaultCountryCode.length + 1)}';
    }

    if (internationalNumber.length < 8 || internationalNumber.length > 15) {
      return null;
    }
    return internationalNumber;
  }

  static Future<WhatsAppOpenStatus> openChat({
    required String phone,
    required String message,
  }) async {
    final internationalNumber = normalizePhoneNumber(phone);
    if (internationalNumber == null) return WhatsAppOpenStatus.invalidPhone;

    final appUri = Uri(
      scheme: 'whatsapp',
      host: 'send',
      queryParameters: {
        'phone': internationalNumber,
        'text': message,
      },
    );
    try {
      if (await launchUrl(appUri, mode: LaunchMode.externalApplication)) {
        return WhatsAppOpenStatus.opened;
      }
    } catch (_) {}

    return WhatsAppOpenStatus.unavailable;
  }
}
