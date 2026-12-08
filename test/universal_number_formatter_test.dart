import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl_phone_number_input/src/utils/formatter/universal_number_formatter.dart';

void main() {
  group('UniversalNumberFormatter', () {
    final formatter = UniversalNumberFormatter();

    test('should keep the cursor where the user inserted a digit', () {
      // Arrange
      const oldValue = TextEditingValue(text: '501234567', selection: TextSelection.collapsed(offset: 3));
      const newValue = TextEditingValue(text: '5019234567', selection: TextSelection.collapsed(offset: 4));

      // Act
      final result = formatter.formatEditUpdate(oldValue, newValue);

      // Assert
      expect(result.text, '5019234567');
      expect(result.selection, const TextSelection.collapsed(offset: 4));
    });

    test('should keep the cursor where the user deleted a digit', () {
      // Arrange
      const oldValue = TextEditingValue(text: '501234567', selection: TextSelection.collapsed(offset: 4));
      const newValue = TextEditingValue(text: '50134567', selection: TextSelection.collapsed(offset: 3));

      // Act
      final result = formatter.formatEditUpdate(oldValue, newValue);

      // Assert
      expect(result.selection, const TextSelection.collapsed(offset: 3));
    });

    test('should convert Arabic digits to English and keep the cursor', () {
      // Arrange
      const oldValue = TextEditingValue(text: '٥٠١', selection: TextSelection.collapsed(offset: 1));
      const newValue = TextEditingValue(text: '٥٩٠١', selection: TextSelection.collapsed(offset: 2));

      // Act
      final result = formatter.formatEditUpdate(oldValue, newValue);

      // Assert
      expect(result.text, '5901');
      expect(result.selection, const TextSelection.collapsed(offset: 2));
    });
  });
}
