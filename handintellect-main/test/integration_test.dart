// import 'package:flutter/material.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:integration_test/integration_test.dart';
// import 'package:handintellect/lib/main.dart' as app;

// void main() {
//   IntegrationTestWidgetsFlutterBinding.ensureInitialized();

//   group('End-to-End App Test', () {
//     testWidgets('Login flow', (WidgetTester tester) async {
//       app.main(); // Launch app
//       await tester.pumpAndSettle();

//       // Enter email and password
//       await tester.enterText(find.byKey(Key('loginEmail')), 'test@example.com');
//       await tester.enterText(find.byKey(Key('loginPassword')), 'password123');

//       // Tap login button
//       await tester.tap(find.byKey(Key('loginButton')));
//       await tester.pumpAndSettle();

//       // Verify navigation to Home
//       expect(find.text('Welcome'), findsOneWidget);
//     });

//     testWidgets('Signup flow', (WidgetTester tester) async {
//       app.main();
//       await tester.pumpAndSettle();

      
//       await tester.tap(find.byKey(Key('goToSignup')));
//       await tester.pumpAndSettle();

//       await tester.enterText(find.byKey(Key('signupName')), 'John');
//       await tester.enterText(
//           find.byKey(Key('signupEmail')), 'john@example.com');
//       await tester.enterText(find.byKey(Key('signupPassword')), 'securePass');

//       await tester.tap(find.byKey(Key('signupButton')));
//       await tester.pumpAndSettle();

//       expect(find.text('Welcome'), findsOneWidget);
//     });

//     testWidgets('Home screen content check', (WidgetTester tester) async {
//       app.main();
//       await tester.pumpAndSettle();

      
//       expect(find.textContaining('Welcome'), findsOneWidget);
//       expect(find.byKey(Key('homeLogoutButton')), findsOneWidget);
//     });

//     testWidgets('Processing screen shows progress',
//         (WidgetTester tester) async {
//       app.main();
//       await tester.pumpAndSettle();

//       // Navigate to Processing screen
//       await tester.tap(find.byKey(Key('goToProcessing')));
//       await tester.pumpAndSettle();

//       expect(find.byType(CircularProgressIndicator), findsOneWidget);
//       expect(find.text('Processing...'), findsOneWidget);
//     });
//   });
// }




// //REMOVE WHEN TESTING
// TextFormField(
//   key: Key('loginEmail'),
//   controller: _emailController,
//   decoration: InputDecoration(labelText: 'Email'),
// )

// TextFormField(
//   key: Key('loginPassword'),
//   controller: _passwordController,
//   decoration: InputDecoration(labelText: 'Password'),
// )

// ElevatedButton(
//   key: Key('loginButton'),
//   onPressed: _login,
//   child: Text('Login'),
// )
