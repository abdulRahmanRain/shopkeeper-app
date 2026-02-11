import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopkeeper/config/routes.dart';
import 'package:shopkeeper/config/widgets.dart';
import 'package:shopkeeper/data/providers/providers.dart';
import 'package:flutter/gestures.dart';

import '../../../data/models/customerModel.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Form key
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<CustomerProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Center(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Name TextField
                      Widgets.textField(
                        controller: _nameController,
                        hint: "Full Name",
                        prefixIcon: Icons.person,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Name is required";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Email TextField
                      Widgets.textField(
                        controller: _emailController,
                        hint: "Email",
                        prefixIcon: Icons.email,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Email is required";
                          }
                          if (!value.contains('@')) {
                            return "Enter a valid email";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),

                      // Password TextField
                      Widgets.textField(
                        controller: _passwordController,
                        hint: "Password",
                        prefixIcon: Icons.lock,
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password is required";
                          }
                          if (value.length < 6) {
                            return "Password must be at least 6 characters";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 30),

                      // Sign Up Button
                      provider.authStatus == Status.loading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Widgets.elevatedButton(
                        text: "SIGN up",
                        onPressed: () async {
                          if (_formKey.currentState!.validate()) {
                            // Call provider signUp
                            await provider.signUp(
                              _emailController.text.trim(),
                              _passwordController.text.trim(),
                            );

                            if (provider.authStatus == Status.success) {
                              // Optionally: Add the user as a customer in Firestore
                              await provider.addCustomer(
                                CustomerModel(
                                  id: provider.user!.uid,
                                  name: _nameController.text.trim(),
                                  phone: _emailController.text.trim(),
                                  totalUdhar: 0,
                                ),
                              );

                              // Navigate to Dashboard
                              Navigator.pushReplacementNamed(
                                  context, Routes.dashboard);
                            } else if (provider.authStatus == Status.error) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    provider.authError ??
                                        "Signup failed",
                                  ),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          }
                        },
                      ),
                      const SizedBox(height: 30),

                      // Login RichText
                      RichText(
                        text: TextSpan(
                          text: "Already have an account? ",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          children: [
                            TextSpan(
                              text: "Login",
                              style: const TextStyle(
                                color: Colors.deepOrange,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                decoration: TextDecoration.underline,
                              ),
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Navigator.pushReplacementNamed(
                                      context, Routes.login);
                                },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
