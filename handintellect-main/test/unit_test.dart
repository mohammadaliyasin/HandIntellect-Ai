// import 'package:flutter_test/flutter_test.dart';
// import 'package:handintellect/utils/validators.dart';

// void main() {
//   group('Login Validation', () {
//     test('Valid email and password returns true', () {
//       expect(validateLogin('test@example.com', 'password123'), true);
//     });

//     test('Empty email returns false', () {
//       expect(validateLogin('', 'password123'), false);
//     });

//     test('Short password returns false', () {
//       expect(validateLogin('test@example.com', '123'), false);
//     });
//   });
// }


// void main() {
//   group('Signup Validation', () {
//     test('Valid signup inputs return true', () {
//       expect(validateSignup('John', 'john@example.com', 'securepass'), true);
//     });

//     test('Missing name returns false', () {
//       expect(validateSignup('', 'john@example.com', 'securepass'), false);
//     });

//     test('Invalid email returns false', () {
//       expect(validateSignup('John', 'john@.com', 'securepass'), false);
//     });
//   });
// }


// void main() {
//   group('Home Screen Logic', () {
//     test('Greeting for morning time', () {
//       final controller = HomeController();
//       expect(controller.greet(DateTime(2023, 1, 1, 9)), 'Good Morning');
//     });

//     test('Greeting for evening time', () {
//       final controller = HomeController();
//       expect(controller.greet(DateTime(2023, 1, 1, 19)), 'Good Evening');
//     });
//   });
// }


//MOCKING
// bool validateLogin(String email, String password) {
//   return email.isNotEmpty && password.length >= 6;
// }

// bool validateSignup(String name, String email, String password) {
//   return name.isNotEmpty && email.contains('@') && password.length >= 6;
// }

// class HomeController {
//   String greet(DateTime time) {
//     if (time.hour < 12) return 'Good Morning';
//     if (time.hour < 17) return 'Good Afternoon';
//     return 'Good Evening';
//   }
// }


// class ProcessingController {
//   Future<String> startProcessing() async {
//     await Future.delayed(Duration(seconds: 1));
//     return 'Done';
//   }
// }

