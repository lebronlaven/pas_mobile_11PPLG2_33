import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/routes/route.dart';
import 'package:pas_mobile_11pplg2_33/widgets/custom_button.dart';
import 'package:pas_mobile_11pplg2_33/widgets/custom_textfield.dart';
import '../controllers/login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Container(
                  padding: const EdgeInsets.only(top: 5, bottom: 2),
                  child: const Text(
                    'Login to your account',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      height: 1.2,
                    ),
                  ),
                ),
                
                Container(
                  padding: const EdgeInsets.only(bottom: 25),
                  child: const Text(
                    "It's great to see you again.",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
                
                // Username Field
                Container(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CustomTextField(
                    controller: controller.usernameController,
                    hintText: 'Enter your username',
                    icon: Icons.person_outline,
                    label: 'Username',
                  ),
                ),
                
                // Password Field
                Container(
                  padding: const EdgeInsets.only(bottom: 25),
                  child: Obx(() => CustomTextField(
                        controller: controller.passwordController,
                        hintText: 'Enter your password',
                        icon: Icons.lock_outline,
                        obscureText: controller.obscurePassword.value,
                        label: 'Password',
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.obscurePassword.value
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: const Color(0xFF191919),
                            size: 20,
                          ),
                          onPressed: () {
                            controller.obscurePassword.value =
                                !controller.obscurePassword.value;
                          },
                        ),
                      )),
                ),

                
                // Login Button
                Container(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: Obx(() => controller.isLoading.value
                      ? Center(
                          child: CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.grey[400]!),
                          ),
                        )
                      : CustomButton(
                          text: 'Login',
                          onPressed: () => controller.login(),
                          color: const Color(0xFF191919),
                          textColor: Colors.white,
                        )),
                ),
                
                // Register Link
                Container(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: Center(
                    child: GestureDetector(
                      onTap: () => Get.toNamed(AppRoutes.register),
                      child: RichText(
                        text: const TextSpan(
                          text: "Don't have an account? ",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(
                              text: 'Register',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}