import 'package:flutter_test/flutter_test.dart';
import 'package:co_pal/main.dart';

void main() {
  testWidgets('shows the Co-Pal sign-in screen', (tester) async {
    await tester.pumpWidget(const CoParentingApp());

    expect(find.text('Co-Pal Australia'), findsOneWidget);
    expect(find.text('Sign in'), findsWidgets);
    expect(find.text('Create account'), findsWidgets);
  });
}
