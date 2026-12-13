import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ict135/main.dart';
import 'package:ict135/services/app_state.dart';
import 'package:ict135/services/auth_service.dart';

void main() {
  setUp(() {
    AuthService.clearAll();
    AppState.instance.reset();
  });

  testWidgets('Sign up validation, login validation, and screen navigation', (
    tester,
  ) async {
    await tester.pumpWidget(const FacebookApp());

    // 1. Login validation rejects empty fields
    expect(find.text('Log In'), findsOneWidget);
    await tester.tap(find.text('Log In'));
    await tester.pump();
    expect(
      find.text('Please enter your email or mobile and password.'),
      findsOneWidget,
    );

    // 2. Navigate to Sign Up and test empty-field validation
    await tester.tap(find.text('Create new account'));
    await tester.pumpAndSettle();
    expect(find.text('Sign Up'), findsOneWidget);
    await tester.tap(find.text('Sign Up'));
    await tester.pump();
    expect(find.text('Please fill in all fields.'), findsOneWidget);

    // Sign up a new user
    final signUpFields = find.byType(TextField);
    await tester.enterText(signUpFields.at(0), 'Alex');
    await tester.enterText(signUpFields.at(1), 'Rivera');
    await tester.enterText(signUpFields.at(2), 'alex@example.com');
    await tester.enterText(signUpFields.at(3), 'secret123');
    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    // Returned to Login screen after successful sign up
    expect(find.text('Log In'), findsOneWidget);

    // 3. Wrong password shows error and stays on Login screen
    final loginFields = find.byType(TextField);
    await tester.enterText(loginFields.at(0), 'alex@example.com');
    await tester.enterText(loginFields.at(1), 'wrongpass');
    await tester.tap(find.text('Log In'));
    await tester.pump();
    expect(find.text('Invalid email/mobile or password.'), findsOneWidget);

    // 4. Correct credentials navigate to Home screen
    await tester.enterText(loginFields.at(1), 'secret123');
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();
    expect(find.text('facebook'), findsOneWidget);

    // 5. Create Post -> close
    await tester.tap(find.text("What's on your mind?"));
    await tester.pumpAndSettle();
    expect(find.text('Create post'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    // 6. Messenger -> back
    await tester.tap(find.byIcon(Icons.message));
    await tester.pumpAndSettle();
    expect(find.text('Chats'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 7. Friends tab
    await tester.tap(find.text('Friends'));
    await tester.pumpAndSettle();
    expect(find.text('Friend Requests'), findsOneWidget);

    // 8. Video tab
    await tester.tap(find.text('Video'));
    await tester.pumpAndSettle();
    expect(find.text('For You'), findsOneWidget);

    // 9. Notifications tab
    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsOneWidget);

    // 10. Menu tab -> Profile -> back -> Log out -> Login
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

  testWidgets('Basic functionality across Home, Create Post, Friends, Watch, Alerts, Messenger, Profile, and Menu', (
    tester,
  ) async {
    AuthService.signUp(
      firstName: 'Alex',
      lastName: 'Rivera',
      contact: 'alex@example.com',
      birthday: 'Jan 1, 2000',
      gender: 'Custom',
      password: 'secret123',
    );
    AuthService.login(contact: 'alex@example.com', password: 'secret123');

    await tester.pumpWidget(const FacebookApp());
    // Log in via UI to start on HomeScreen cleanly
    final loginFields = find.byType(TextField);
    await tester.enterText(loginFields.at(0), 'alex@example.com');
    await tester.enterText(loginFields.at(1), 'secret123');
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();

    // 1. Create a new post and see it appear on Home feed
    await tester.tap(find.text("What's on your mind?"));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Hello from my new post!');
    await tester.tap(find.text('POST'));
    await tester.pumpAndSettle();
    expect(find.text('Hello from my new post!'), findsOneWidget);

    // 2. Like the newly created post (0 -> 1)
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.text('Like').first);
    await tester.pump();
    expect(find.text('1'), findsWidgets);

    // 3. Open Messenger and send a message in Maya Lin's chat
    await tester.tap(find.byIcon(Icons.message));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Maya Lin'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'On my way!');
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();
    expect(find.text('On my way!'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // 4. Friends tab: confirm Noah Bennett's request and switch to Your friends
    await tester.tap(find.text('Friends'));
    await tester.pumpAndSettle();
    expect(find.text('Noah Bennett'), findsOneWidget);
    await tester.tap(find.text('Confirm').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Your friends'));
    await tester.pumpAndSettle();
    expect(find.text('Noah Bennett'), findsOneWidget);

    // 5. Video tab: filter by Gaming category and toggle playback
    await tester.tap(find.text('Video'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gaming'));
    await tester.pumpAndSettle();
    expect(find.text('Top 10 Indie Games to Try This Weekend'), findsOneWidget);
    expect(find.text('Making Fresh Ramen Noodles'), findsNothing);

    // 6. Alerts tab: mark all notifications read
    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Mark all as read'));
    await tester.pumpAndSettle();
    expect(AppState.instance.unreadNotificationsCount, 0);

    // 7. Menu -> Profile -> Edit Profile bio
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See your profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit profile'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Updated Flutter Bio');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Updated Flutter Bio'), findsOneWidget);
  });
}
