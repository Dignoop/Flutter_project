import 'package:flutter/material.dart';
import 'package:flutter_learning/utils/routes.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
String name = "";
bool changedButton = false;

final _formKey = GlobalKey<FormState>();

Future<void> moveToHome(BuildContext context) async {
if (_formKey.currentState!.validate()) {
setState(() {
changedButton = true;
});

await Future.delayed(const Duration(seconds: 1));

await Navigator.pushNamed(context, MyRoutes.homeroute);

setState(() {
changedButton = false;
});
}
}

@override
Widget build(BuildContext context) {
return Material(
color: Colors.white,
child: SingleChildScrollView(
child: Column(
children: [
Padding(
padding: const EdgeInsets.symmetric(vertical: 30),
child: Image.asset(
"assets/image/login_image.png",
fit: BoxFit.cover,
height: 200,
),
),
Text(
"Welcome $name",
style: const TextStyle(
fontSize: 30,
fontWeight: FontWeight.w800,
),
),
const SizedBox(height: 35),
Padding(
padding: const EdgeInsets.symmetric(
vertical: 19,
horizontal: 32,
),
child: Form(
key: _formKey,
child: Column(
children: [
TextFormField(
decoration: const InputDecoration(
hintText: "Enter Username",
labelText: "Username",
),
validator: (value) {
if (value == null || value.isEmpty) {
return "Username cannot be empty";
}
return null;
},
onChanged: (value) {
name = value;
setState(() {});
},
),
TextFormField(
obscureText: true,
decoration: const InputDecoration(
hintText: "Enter Password",
labelText: "Password",
),
validator: (value) {
if (value == null || value.isEmpty) {
return "Password cannot be empty";
}
if (value.length < 6) {
return "Password must be at least 6 characters";
}
return null;
},
),
const SizedBox(height: 35),
InkWell(
onTap: () => moveToHome(context),
child: AnimatedContainer(
duration: const Duration(seconds: 1),
height: 45,
width: changedButton ? 45 : 135,
alignment: Alignment.center,
decoration: BoxDecoration(
color: Colors.deepPurple,
borderRadius: BorderRadius.circular(
changedButton ? 45 : 8,
),
),
  child: changedButton
      ? const Icon(
    Icons.done,
    color: Colors.white,
  )
      : const Text(
    "Login",
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 18,
    ),
  ),
),
),
],
),
),
),
],
),
),
);
}
}