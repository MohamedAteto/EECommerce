import 'package:e_commerce_app/providers/register_provider.dart';
import 'package:e_commerce_app/screens/homepage.dart';
import 'package:e_commerce_app/screens/loginpage.dart';
import 'package:e_commerce_app/widgets/textformfeild_item.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignupPage extends StatelessWidget {
  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();
  SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProviderObject = context.read<RegisterProvider>();
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Form(
            key: _globalKey,
            child: Column(
              mainAxisAlignment: .center,
              children: [
                TextformfeildItem(
                  controller: name,
                  label: "Name",
                  preffiexIcon: Icons.person,
                ),
                SizedBox(),
                TextformfeildItem(
                  controller: email,
                  label: "Email",
                  preffiexIcon: Icons.email,
                ),
                SizedBox(),
                TextformfeildItem(
                  controller: phone,
                  label: "Phone",
                  preffiexIcon: Icons.phone,
                ),
                SizedBox(),
                TextformfeildItem(
                  controller: password,
                  label: "Password",
                  preffiexIcon: Icons.lock,
                  suffixIcon: Icons.remove_red_eye,
                  isObsecure: true,
                ),
                SizedBox(),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: () async {
              if (!_globalKey.currentState!.validate()) return null;

              final succes = await ProviderObject.SignUp(
                name: name.text,
                email: email.text,
                phone: phone.text,
                password: password.text,
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(ProviderObject.registerModel?.message ?? ""),
                  backgroundColor: succes ? Colors.green : Colors.red,
                ),
              );

              if (succes) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              }
            },
            child: Text("Sign In"),
          ),

          Row(
            mainAxisAlignment: .center,
            children: [
              Text("Have Account ? "),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Loginpage()),
                  );
                },
                child: Text("Log In"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
