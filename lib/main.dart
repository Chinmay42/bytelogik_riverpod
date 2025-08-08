import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_auth_counter/view/home_page.dart';
import 'package:riverpod_auth_counter/view/login_page.dart';
import 'services/user_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final userService = UserService();
  final loggedInUser = await userService.getLoggedInUser();

  runApp(ProviderScope(child: MyApp(initialUser: loggedInUser)));
}

class MyApp extends StatelessWidget {
  final String? initialUser;
  const MyApp({super.key, this.initialUser});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Riverpod Auth Counter',
      debugShowCheckedModeBanner: false,
      home: initialUser != null ? const CounterPage() : const LoginPage(),
    );
  }
}
