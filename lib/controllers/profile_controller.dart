import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_33/routes/route.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:math';

class ProfileController extends GetxController {
  var username = ''.obs;
  var email = ''.obs;
  var profileImageUrl = ''.obs;
  var isLoading = false.obs;

  final List<String> avatarUrls = [
    'https://i.pravatar.cc/300?img=1',
    'https://i.pravatar.cc/300?img=2',
    'https://i.pravatar.cc/300?img=3',
    'https://i.pravatar.cc/300?img=4',
    'https://i.pravatar.cc/300?img=5',
    'https://i.pravatar.cc/300?img=6',
    'https://i.pravatar.cc/300?img=7',
    'https://i.pravatar.cc/300?img=8',
    'https://i.pravatar.cc/300?img=9',
    'https://i.pravatar.cc/300?img=10',
    'https://i.pravatar.cc/300?img=11',
    'https://i.pravatar.cc/300?img=12',
    'https://i.pravatar.cc/300?img=13',
    'https://i.pravatar.cc/300?img=14',
    'https://i.pravatar.cc/300?img=15',
    'https://i.pravatar.cc/300?img=16',
    'https://i.pravatar.cc/300?img=17',
    'https://i.pravatar.cc/300?img=18',
    'https://i.pravatar.cc/300?img=19',
    'https://i.pravatar.cc/300?img=20',
    'https://i.pravatar.cc/300?img=25',
    'https://i.pravatar.cc/300?img=30',
    'https://i.pravatar.cc/300?img=32',
    'https://i.pravatar.cc/300?img=33',
    'https://i.pravatar.cc/300?img=36',
    'https://i.pravatar.cc/300?img=40',
    'https://i.pravatar.cc/300?img=44',
    'https://i.pravatar.cc/300?img=47',
    'https://i.pravatar.cc/300?img=51',
    'https://i.pravatar.cc/300?img=56',
  ];

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> loadUserData() async {
    try {
      isLoading.value = true;
      final prefs = await SharedPreferences.getInstance();
      
      username.value = prefs.getString('username') ?? 'User';
      email.value = prefs.getString('email') ?? 'user@example.com';
      String? savedAvatar = prefs.getString('profileImage');
      if (savedAvatar != null && savedAvatar.isNotEmpty) {
        profileImageUrl.value = savedAvatar;
      } else {
        await setRandomAvatar();
      }
      
    } catch (e) {
      print('❌ Error loading user data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> setRandomAvatar() async {
    final random = Random();
    final randomAvatar = avatarUrls[random.nextInt(avatarUrls.length)];
    profileImageUrl.value = randomAvatar;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profileImage', randomAvatar);
    print('✅ Random avatar set: $randomAvatar');
  }

  Future<void> changeAvatar() async {
    try {
      isLoading.value = true;
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('profileImage'); 
      
      await setRandomAvatar();

      profileImageUrl.refresh();
      
      Get.snackbar(
        'Success',
        'Profile picture changed!',
        backgroundColor: Colors.black,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 1),
        margin: EdgeInsets.all(16),
        borderRadius: 12,
      );
    } catch (e) {
      print('❌ Error changing avatar: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white, // ✅ BACKGROUND PUTIH
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon Logout
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.logout,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              
              SizedBox(height: 20),

              // Title
              Text(
                'Logout',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              
              SizedBox(height: 12),

              // Message
              Text(
                'Are you sure you want to logout?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.grey[600],
                ),
              ),
              
              SizedBox(height: 24),

              // Buttons
              Row(
                children: [
                  // Cancel Button
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Get.back(),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: Colors.grey[300]!, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(width: 12),

                  // Logout Button
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.clear();
                        Get.back();
                        Get.offAllNamed(AppRoutes.login);
                        Get.snackbar(
                          'Success',
                          'Logged out successfully',
                          backgroundColor: Colors.black,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.BOTTOM,
                          margin: EdgeInsets.all(16),
                          borderRadius: 12,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Logout',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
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
      barrierDismissible: true,
    );
  }
}