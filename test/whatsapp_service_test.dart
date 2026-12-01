import 'package:flutter_test/flutter_test.dart';
import 'package:silenthelp/core/services/whatsapp_service.dart';

void main() {
  group('WhatsAppService.normalizePhoneNumber', () {
    test('normalizes Uganda local and international formats', () {
      expect(
        WhatsAppService.normalizePhoneNumber('+256 772 123 456'),
        '256772123456',
      );
      expect(
        WhatsAppService.normalizePhoneNumber('00256 772 123 456'),
        '256772123456',
      );
      expect(
        WhatsAppService.normalizePhoneNumber('00256 0772 123 456'),
        '256772123456',
      );
      expect(
        WhatsAppService.normalizePhoneNumber('0772 123 456'),
        '256772123456',
      );
      expect(
        WhatsAppService.normalizePhoneNumber('+256 0772 123 456'),
        '256772123456',
      );
      expect(
        WhatsAppService.normalizePhoneNumber('772 123 456'),
        '256772123456',
      );
    });

    test('preserves other full international numbers', () {
      expect(
        WhatsAppService.normalizePhoneNumber('+254 712 345 678'),
        '254712345678',
      );
      expect(
        WhatsAppService.normalizePhoneNumber('254712345678'),
        '254712345678',
      );
    });

    test('rejects missing and invalid numbers', () {
      expect(WhatsAppService.normalizePhoneNumber(''), isNull);
      expect(WhatsAppService.normalizePhoneNumber('12345'), isNull);
      expect(WhatsAppService.normalizePhoneNumber('+1234567890123456'), isNull);
    });
  });
}
