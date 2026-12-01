import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ict135/main.dart';

void main() {
  testWidgets('Navigate across all 10 screens without mock data', (tester) async {
    await tester.pumpWidget(const FacebookApp());

    // 1. Login -> 2. Sign Up -> back
    expect(find.text('Log In'), findsOneWidget);
    await tester.tap(find.text('Create new account'));
    await tester.pumpAndSettle();
    expect(find.text('Sign Up'), findsOneWidget);
    await tester.tap(find.text('Already have an account?'));
    await tester.pumpAndSettle();

    // 1. Login -> 3. Home
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();
    expect(find.text('facebook'), findsOneWidget);

    // 4. Create Post -> close
    await tester.tap(find.text("What's on your mind?"));
    await tester.pumpAndSettle();
    expect(find.text('Create post'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    // 9. Messenger -> back
    await tester.tap(find.byIcon(Icons.message));
    await tester.pumpAndSettle();
    expect(find.text('Chats'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 5. Friends tab
    await tester.tap(find.text('Friends'));
    await tester.pumpAndSettle();
    expect(find.text('Friend Requests'), findsOneWidget);

    // 6. Video tab
    await tester.tap(find.text('Video'));
    await tester.pumpAndSettle();
    expect(find.text('For You'), findsOneWidget);

    // 7. Notifications tab
    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsOneWidget);

    // 10. Menu tab -> 8. Profile -> back -> Log out -> Login
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See your profile'));
    await tester.pumpAndSettle();
    expect(find.text('+ Add to story'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Log out'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Log In'), findsOneWidget);
  });
}
