import 'package:flutter/material.dart';
import 'package:practice1/Providers/auth_provider.dart';
import 'package:practice1/Providers/book_provider.dart';
import 'package:practice1/Views/login_page.dart';
import 'package:practice1/Views/sign_up_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: 
      [
        ChangeNotifierProvider(create: (context) => AuthProvider(),),
        ChangeNotifierProvider(create: (context) => BookProvider(),)
      ],
      child: MaterialApp
      (
        home: LoginPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
