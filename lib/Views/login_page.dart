import 'package:flutter/material.dart';
import 'package:practice1/Providers/auth_provider.dart';
import 'package:practice1/Views/home_page.dart';
import 'package:practice1/Widgets/custom_text_formfield.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatelessWidget {
  new({super.key});
  final GlobalKey<FormState> globalKey = GlobalKey();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of<AuthProvider>(
      context,
      listen: false,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Login",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(255, 78, 32, 15),
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: Form(
            key: globalKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Welcom Back!",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    color: const Color.fromARGB(255, 78, 32, 15),
                  ),
                ),
                SizedBox(height: 100),
                CustomTextFormfield(
                  prefixIcon: Icons.email,
                  label: "Email",
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Email is required";
                    }
                    if (!value.contains('@')) {
                      return "Please enter a valid email";
                    }
                  },
                  controller: email,
                ),
                SizedBox(height: 60),
                CustomTextFormfield(
                  prefixIcon: Icons.lock,
                  label: "Password",
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Password is required";
                    }
                    if (value.length < 6) {
                      return "Password must be at least 6 characters";
                    }
                  },
                  controller: password,
                  obsecure: true,
                  suffixIcon: Icons.remove_red_eye,
                ),
                SizedBox(height: 100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (globalKey.currentState!.validate()) {
                            await authProvider.loginProvider(
                              email: email.text,
                              password: password.text,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(authProvider.login!.message),
                              ),
                            );
                            if (authProvider.login!.status) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomePage(),
                                ),
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(
                            255,
                            78,
                            32,
                            15,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            "Login",
                            style: TextStyle(
                              color: const Color.fromARGB(255, 255, 211, 195),
                              fontSize: 30,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
