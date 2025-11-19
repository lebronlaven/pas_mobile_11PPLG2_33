import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/widgets/custom_button.dart';
import 'package:pas_mobile_11pplg2_33/widgets/custom_textfield.dart';
import '../controllers/register_controller.dart';

class RegisterPage extends GetView<RegisterController> {
  const RegisterPage({super.key});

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
                    'Create your account',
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
                    "Let's get you started.",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
                
                // Full Name Field
                Container(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CustomTextField(
                    controller: controller.fullNameController,
                    hintText: 'Enter your full name',
                    icon: Icons.account_circle_outlined,
                    label: 'Full Name',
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
                
                // Email Field
                Container(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: CustomTextField(
                    controller: controller.emailController,
                    hintText: 'Enter your email',
                    icon: Icons.email_outlined,
                    label: 'Email',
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
                
                // Register Button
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
                          text: 'Register',
                          onPressed: () => controller.register(),
                          color: const Color(0xFF191919),
                          textColor: Colors.white,
                        )),
                ),
                
                // Login Link
                Container(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: Center(
                    child: GestureDetector(
                      onTap: () => Get.back(),
                      child: RichText(
                        text: const TextSpan(
                          text: "Already have an account? ",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(
                              text: 'Login',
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