import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/locale_controller.dart';
import 'LoginScreen.dart';
import '../controllers/accounts_controllers/register_controller.dart';
class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(RegisterController());
    final MyLocaleController controllerLang = Get.find();
    final RxBool obscurePassword = true.obs;
    final RxBool obscureConfirm = true.obs;

    InputDecoration fieldDecoration({
      required String hint,
      required IconData icon,
      Widget? suffixIcon,
    }) {
      return InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.muted, fontSize: 14),
        prefixIcon: Icon(icon, color: AppColors.tan, size: 20),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: AppColors.cream,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.sand),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.sand),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.brown, width: 1.5),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: AlignmentDirectional.topStart,
                child: OutlinedButton.icon(
                  onPressed: () => controllerLang.toggleLang(),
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
              ),

              const SizedBox(height: 16),

              Text(
                'Create Account'.tr,
                textAlign: TextAlign.center,
                style: GoogleFonts.amiri(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: AppColors.darkBrown,
                  height: 1.2,
                ),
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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Obx(() {
                      final hasAvatar = controller.avatarPath.value.isNotEmpty;
                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () => controller.pickAvatar(),
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Container(
                                  width: 96,
                                  height: 96,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.beige,
                                    border: Border.all(
                                      color: hasAvatar
                                          ? AppColors.brown
                                          : AppColors.sand,
                                      width: 2,
                                    ),
                                    image: hasAvatar
                                        ? DecorationImage(
                                            image: FileImage(
                                              File(controller.avatarPath.value),
                                            ),
                                            fit: BoxFit.cover,
                                          )
                                        : null,
                                  ),
                                  child: !hasAvatar
                                      ? const Icon(
                                          Icons.person_rounded,
                                          size: 44,
                                          color: AppColors.muted,
                                        )
                                      : null,
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: AppColors.brown,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: AppColors.paper,
                                        width: 2,
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.camera_alt_rounded,
                                      color: AppColors.paper,
                                      size: 15,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            hasAvatar
                                ? 'Profile photo selected'.tr
                                : 'Select Your Photo'.tr,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: hasAvatar
                                  ? AppColors.brown
                                  : AppColors.muted,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      );
                    }),

                    const SizedBox(height: 14),

                    Obx(() {
                      final hasId = controller.idCardPath.value.isNotEmpty;
                      return OutlinedButton.icon(
                        onPressed: () => controller.pickIdCard(),
                        icon: Icon(
                          hasId
                              ? Icons.check_circle_rounded
                              : Icons.badge_outlined,
                          size: 19,
                          color: hasId
                              ? AppColors.received
                              : AppColors.darkBrown,
                        ),
                        label: Text(
                          hasId ? 'ID Card Attached'.tr : 'Upload ID Card'.tr,
                          style: TextStyle(
                            color: hasId
                                ? AppColors.received
                                : AppColors.darkBrown,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 14,
                          ),
                          backgroundColor: hasId
                              ? AppColors.received.withOpacity(0.10)
                              : AppColors.cream,
                          side: BorderSide(
                            color: hasId ? AppColors.received : AppColors.sand,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            onChanged: (val) => controller.firstName.value = val,
                            decoration: fieldDecoration(
                              hint: 'First Name'.tr,
                              icon: Icons.person_outline_rounded,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: TextField(
                            onChanged: (val) => controller.lastName.value = val,
                            decoration: fieldDecoration(
                              hint: 'Last Name'.tr,
                              icon: Icons.person_outline_rounded,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: TextField(
                        keyboardType: TextInputType.phone,
                        onChanged: (val) => controller.phone.value = val,
                        decoration: fieldDecoration(
                          hint: 'Phone Number'.tr,
                          icon: Icons.phone_rounded,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Obx(
                      () => TextField(
                        obscureText: obscurePassword.value,
                        onChanged: (val) => controller.password.value = val,
                        decoration: fieldDecoration(
                          hint: 'Password'.tr,
                          icon: Icons.lock_outline_rounded,
                          suffixIcon: IconButton(
                            onPressed: () => obscurePassword.toggle(),
                            icon: Icon(
                              obscurePassword.value
                                  ? Icons.visibility_off_rounded
                                  : Icons.visibility_rounded,
                              color: AppColors.muted,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Obx(
                      () => TextField(
                        obscureText: obscureConfirm.value,
                        onChanged: (val) =>
                            controller.passwordConfirmation.value = val,
                        decoration: fieldDecoration(
                          hint: 'Confirm Password'.tr,
                          icon: Icons.verified_user_outlined,
                          suffixIcon: IconButton(
                            onPressed: () => obscureConfirm.toggle(),
                            icon: Icon(
                              obscureConfirm.value
                                  ? Icons.visibility_off_rounded
                                  : Icons.visibility_rounded,
                              color: AppColors.muted,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    Obx(() {
                      final selectedDate = controller.birthDate.value;
                      return OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime(2003, 1, 1),
                            firstDate: DateTime(1950),
                            lastDate: DateTime.now(),
                            builder: (context, child) {
                              return Theme(
                                data: Theme.of(context).copyWith(
                                  colorScheme: const ColorScheme.light(
                                    primary: AppColors.brown,
                                    onPrimary: AppColors.paper,
                                    surface: AppColors.paper,
                                    onSurface: AppColors.espresso,
                                  ),
                                ),
                                child: child!,
                              );
                            },
                          );
                          if (picked != null) {
                            controller.setBirthDate(picked);
                          }
                        },
                        icon: const Icon(
                          Icons.calendar_today_rounded,
                          size: 18,
                          color: AppColors.tan,
                        ),
                        label: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: Text(
                            selectedDate == null
                                ? 'Date Of Birth'.tr
                                : '${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}',
                            style: TextStyle(
                              color: selectedDate == null
                                  ? AppColors.muted
                                  : AppColors.espresso,
                              fontSize: 14,
                            ),
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.cream,
                          side: const BorderSide(color: AppColors.sand),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 20),

                    Obx(
                      () => SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: controller.isLoading.value
                              ? null
                              : () => controller.register(
                                    firstName: controller.firstName.value,
                                    lastName: controller.lastName.value,
                                    phone: controller.phone.value,
                                    password: controller.password.value,
                                    passwordConfirmation:
                                        controller.passwordConfirmation.value,
                                    avatarPath: controller.avatarPath.value,
                                    idCardPath: controller.idCardPath.value,
                                  ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.brown,
                            foregroundColor: AppColors.paper,
                            disabledBackgroundColor: AppColors.sand,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: controller.isLoading.value
                              ? const SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.4,
                                    color: AppColors.paper,
                                  ),
                                )
                              : Text(
                                  'Create Account'.tr,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      'Already Have An Account?'.tr,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 14,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => Get.to(() => const LoginScreen()),
                    child: Text(
                      'Login'.tr,
                      style: const TextStyle(
                        color: AppColors.brown,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}