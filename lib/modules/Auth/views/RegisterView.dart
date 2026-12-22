import 'package:flutter/material.dart';
import 'LoginView.dart';

class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return const LoginView(initialTab: 1);
  }
}
