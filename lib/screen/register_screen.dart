import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';

class Registerscreen extends StatefulWidget {
  const Registerscreen({super.key});

  @override
  State<Registerscreen> createState() => _RegisterscreenState();
}

class _RegisterscreenState extends State<Registerscreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: Colors.white,
  appBar: AppBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    leading: IconButton(
      icon: Icon(
        Icons.arrow_back,
        color: Colors.black,
      ),
      onPressed: () {
        Navigator.pop(context);
      },
    ),
  ),
  body: Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Logo / Icon
          Icon(
            Icons.app_registration,
            size: 90,
            color: Colors.blue.shade700,
          ),

          const SizedBox(height: 16),

          Text(
            'Register',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),

          const SizedBox(height: 32),

          CustomTextField(
            label: 'Email',
            icon: Icons.email,
            controller: emailController,
          ),

          const SizedBox(height: 16),

          CustomTextField(
            label: 'Password',
            icon: Icons.lock,
            controller: passwordController,
            isPassword: true,
          ),

          const SizedBox(height: 16),

          CustomTextField(
            label: 'Confirm Password',
            icon: Icons.lock_outline,
            controller: confirmPasswordController,
            isPassword: true,
          ),

          const SizedBox(height: 32),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                backgroundColor: Colors.blue.shade600,
              ),
              child: const Text(
                'Register',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    ),
  ),
);
  }
}