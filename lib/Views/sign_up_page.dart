import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:practice1/Providers/auth_provider.dart';
import 'package:practice1/Views/login_page.dart';
import 'package:practice1/Widgets/custom_text_formfield.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatelessWidget {
  new({super.key});
  final GlobalKey<FormState> globalKey = GlobalKey();
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController phone = TextEditingController();
  @override
  Widget build(BuildContext context) {
    AuthProvider authProvider = Provider.of<AuthProvider>(
      context,
      listen: false,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Sign Up",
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
                  "Let's Get You Started!",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    color: const Color.fromARGB(255, 78, 32, 15),
                  ),
                ),
                SizedBox(height: 60),
                CustomTextFormfield(
                  prefixIcon: Icons.person,
                  label: "Name",
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Name is required";
                    }
                  },
                  controller: name,
                ),
                SizedBox(height: 30),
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
                SizedBox(height: 30),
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
                SizedBox(height: 30),
                CustomTextFormfield(
                  prefixIcon: Icons.phone,
                  label: "Phone Number",
                  validator: (value) {},
                  controller: phone,
                ),
                SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (globalKey.currentState!.validate()) {
                            await authProvider.signUpProvider(
                              email: email.text,
                              password: password.text,
                              name: name.text,
                              phone: phone.text,
                            );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(authProvider.signUp!.message),
                              ),
                            );
                            if (authProvider.signUp!.status) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginPage(),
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
                            "SignUp",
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
