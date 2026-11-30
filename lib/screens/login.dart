import 'package:ecommerce_project/providers/auth_provider.dart';
import 'package:ecommerce_project/screens/home.dart';
import 'package:ecommerce_project/widegets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Login extends StatelessWidget {
  new({super.key});
  final email = TextEditingController();
  final password = TextEditingController();

  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 95, 24, 108),
        centerTitle: true,
        title: Text("Login", style: TextStyle(color: Colors.white)),
      ),
      body: Form(
        key: formkey,
        child: Center(
          child: Column(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            spacing: 10,
            children: [
              Icon(
                Icons.account_circle,
                size: 100,
                color: const Color.fromARGB(255, 95, 24, 108),
              ),

              CustomTextField(
                Controller: email,
                icon: Icons.email,
                hint: "Email",
              ),

              CustomTextField(
                Controller: password,
                icon: Icons.lock,
                hint: "Password",
              ),
              OutlinedButton(
                onPressed: () async {
                  if (!formkey.currentState!.validate())
                    return;
                  else {
                    final success = await provider.login(
                      password: password.text,
                      email: email.text,
                    );
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${provider.authModel?.message}")),
                    );
                    if (success) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Home()),
                      );
                    }
                  }
                },
                child: Text("Log In"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
