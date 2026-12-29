import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme/app_colors.dart';
import '../core/localization/locale_controller.dart';
import 'LoginScreen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final String firstName = 'FirstName';
  final String lastName = 'LastName';
  final String phoneNumber = 'PhoneNumber';
  final String idCardText = 'ID Card';
  final String birthDate = 'dd/MM/yyyy';

  Widget _buildInfoRow({
    required String label,
    required String value,
    required IconData icon,
    bool ltrValue = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.sand),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.tan),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: AppColors.darkBrown,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
               child: Directionality(
                textDirection:
                    ltrValue ? TextDirection.ltr : Directionality.of(context),
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.espresso,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final MyLocaleController controllerLang = Get.find();

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'My Profile'.tr,
                    style: GoogleFonts.amiri(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: AppColors.darkBrown,
                      height: 1.2,
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: controllerLang.toggleLang,
                    icon: const Icon(Icons.language_rounded, size: 18),
                    label: Obx(
                      () => Text(
                        controllerLang.isArabic ? 'EN' : 'AR',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.darkBrown,
                      backgroundColor: AppColors.paper,
                      side: const BorderSide(color: AppColors.sand),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.paper,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE1D3BA)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 104,
                      height: 104,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.beige,
                        border: Border.all(
                          color: AppColors.brown,
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.person_rounded,
                        size: 54,
                        color: AppColors.darkBrown,
                      ),
                    ),

                    const SizedBox(height: 20),

                    _buildInfoRow(
                      label: 'First Name'.tr,
                      value: firstName,
                      icon: Icons.person_outline_rounded,
                    ),
                    const SizedBox(height: 12),

                    _buildInfoRow(
                      label: 'Last Name'.tr,
                      value: lastName,
                      icon: Icons.person_outline_rounded,
                    ),
                    const SizedBox(height: 12),

                    _buildInfoRow(
                      label: 'Phone Number'.tr,
                      value: phoneNumber,
                      icon: Icons.phone_rounded,
                      ltrValue: true,
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 132,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: AppColors.sand),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.badge_outlined,
                            color: AppColors.brown,
                            size: 30,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            idCardText.tr,
                            style: const TextStyle(
                              color: AppColors.muted,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    _buildInfoRow(
                      label: 'Date Of Birth'.tr,
                      value: birthDate,
                      icon: Icons.calendar_today_rounded,
                      ltrValue: true,
                    ),

                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        onPressed: () {
                        },
                        icon: const Icon(Icons.edit_outlined, size: 19),
                        label: Text(
                          'Edit Profile'.tr,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.brown,
                          foregroundColor: AppColors.paper,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () {
                          Get.offAll(() => const LoginScreen());
                        },
                        icon: const Icon(
                          Icons.logout_rounded,
                          size: 19,
                          color: AppColors.danger,
                        ),
                        label: Text(
                          'Logout'.tr,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: AppColors.danger,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.danger.withOpacity(0.08),
                          side: const BorderSide(color: AppColors.danger),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}