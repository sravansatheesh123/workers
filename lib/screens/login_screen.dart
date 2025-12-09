import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phoneController = TextEditingController();
  final otpControllers = List.generate(4, (_) => TextEditingController());
  final otpFocusNodes = List.generate(4, (_) => FocusNode());

  @override
  void dispose() {
    phoneController.dispose();
    for (var c in otpControllers) {
      c.dispose();
    }
    for (var f in otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.black,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.08),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Login",
              style: TextStyle(
                fontSize: height * 0.035,
                color: Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Welcome back to your account",
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            SizedBox(height: height * 0.04),

            const Text("Phone number",
                style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 6),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.number,
              maxLength: 10,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                prefixIcon: Container(
                  alignment: Alignment.center,
                  width: 50,
                  child: const Text(
                    "+91",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                prefixIconConstraints:
                const BoxConstraints(minWidth: 0, minHeight: 0),
                hintText: "Enter your phone number",
                hintStyle: const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF1C1C1C),
                counterText: "",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.orange),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),

            SizedBox(height: height * 0.025),

            const Text("Passcode",
                style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 6),

            Row(
              children: List.generate(
                4,
                    (index) => Container(
                  margin: const EdgeInsets.only(right: 10),
                  width: 48,
                  height: 48,
                  child: TextField(
                    controller: otpControllers[index],
                    focusNode: otpFocusNodes[index],
                    maxLength: 1,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    cursorColor: Colors.orange,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                    decoration: InputDecoration(
                      counterText: "",
                      filled: true,
                      fillColor: const Color(0xFF1C1C1C),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: const BorderSide(color: Colors.orange),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide:
                        const BorderSide(color: Colors.orange, width: 2),
                      ),
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        if (index < 3) {
                          FocusScope.of(context)
                              .requestFocus(otpFocusNodes[index + 1]);
                        } else {
                          FocusScope.of(context).unfocus();
                        }
                      } else {
                        if (index > 0) {
                          FocusScope.of(context)
                              .requestFocus(otpFocusNodes[index - 1]);
                        }
                      }
                    },
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.02),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Checkbox(
                      value: false,
                      onChanged: (_) {},
                      side: const BorderSide(color: Colors.orange),
                    ),
                    const Text("Remember me",
                        style: TextStyle(color: Colors.white70)),
                  ],
                ),
                Text("Forgot Passcode?",
                    style: TextStyle(color: Colors.orange.shade300)),
              ],
            ),

            SizedBox(height: height * 0.03),

            GestureDetector(
              onTap: () {
                validateInputs(context);
              },
              child: Container(
                height: 50,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFD38A63),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            SizedBox(height: height * 0.02),

            Center(
              child: RichText(
                text: TextSpan(
                  text: "Don't have account? ",
                  style: const TextStyle(color: Colors.white70),
                  children: [
                    TextSpan(
                      text: "Register",
                      style: TextStyle(
                          color: Colors.orange.shade300,
                          fontWeight: FontWeight.bold),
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

  void validateInputs(BuildContext context) {
    if (phoneController.text.length != 10) {
      showError(context, "Enter a valid 10-digit phone number");
      return;
    }

    bool otpFilled = otpControllers.every((c) => c.text.isNotEmpty);
    if (!otpFilled) {
      showError(context, "Enter OTP");
      return;
    }

    Provider.of<AuthProvider>(context, listen: false).login();
    Navigator.pushNamed(context, AppRoutes.home);
  }

  void showError(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.red),
    );
  }
}
