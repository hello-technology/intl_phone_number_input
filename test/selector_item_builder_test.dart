import 'package:flutter_test/flutter_test.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  Widget host(SelectorConfig config) {
    return MaterialApp(
      home: Scaffold(
        body: InternationalPhoneNumberInput(
          onInputChanged: (_) {},
          countries: const ['SA'],
          initialValue: PhoneNumber(isoCode: 'SA'),
          selectorConfig: config,
        ),
      ),
    );
  }

  testWidgets('draws the itemBuilder output for the selected country', (tester) async {
    await tester.pumpWidget(
      host(
        SelectorConfig(
          setSelectorButtonAsPrefixIcon: true,
          itemBuilder: (context, country) => Text('custom ${country?.dialCode}'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('custom +966'), findsOneWidget);
  });

  testWidgets('keeps the built-in item without an itemBuilder', (tester) async {
    await tester.pumpWidget(host(const SelectorConfig(setSelectorButtonAsPrefixIcon: true, trailingSpace: false)));
    await tester.pumpAndSettle();

    expect(find.text('+966'), findsOneWidget);
  });
}
