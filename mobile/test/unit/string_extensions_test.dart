import 'package:flutter_test/flutter_test.dart';
import 'package:medsyncplus/shared/extensions/string_extensions.dart';

void main() {
  group('StringExtensions', () {
    test('capitalize should capitalize first letter and lowercase rest', () {
      expect('hello'.capitalize(), 'Hello');
      expect('HELLO'.capitalize(), 'Hello');
      expect('hELLO'.capitalize(), 'Hello');
      expect(''.capitalize(), '');
    });

    test('isEmail should validate email format', () {
      expect('test@example.com'.isEmail, true);
      expect('invalid-email'.isEmail, false);
      expect('test@.com'.isEmail, false);
      expect('@example.com'.isEmail, false);
    });

    test('removeWhitespace should remove all whitespace', () {
      expect('hello world'.removeWhitespace, 'helloworld');
      expect('  spaced  out  '.removeWhitespace, 'spacedout');
      expect('no spaces'.removeWhitespace, 'nospaces');
    });

    test('truncate should shorten string with suffix', () {
      expect('hello world'.truncate(5), 'hello...');
      expect('short'.truncate(10), 'short');
      expect('exactly'.truncate(7), 'exactly');
      expect('long string here'.truncate(8, suffix: '***'), 'long str***');
    });
  });
}
