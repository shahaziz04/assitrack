import 'package:flutter_test/flutter_test.dart';
import 'package:assitrack/main.dart';

void main() {
  testWidgets('AssiTrack launches successfully',
          (WidgetTester tester) async {
        await tester.pumpWidget(const AssiTrackApp());

        expect(find.text('AssiTrack'), findsOneWidget);
        expect(find.text('My Assignments'), findsOneWidget);
        expect(find.text('Lab Report'), findsOneWidget);
      });
}