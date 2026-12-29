import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/locale_controller.dart';
import 'RegisterScreen.dart';

class WelcomeOnboardingItem {
  final String titleKey;
  final String descriptionKey;
  final IconData icon;

  const WelcomeOnboardingItem({
    required this.titleKey,
    required this.descriptionKey,
    required this.icon,
  });
}

const List<WelcomeOnboardingItem> kLibraryOnboardingPages = [
  WelcomeOnboardingItem(
    titleKey: 'Your Library in Your Pocket',
    descriptionKey:
        'Explore books by category and search by title or author in seconds.',
    icon: Icons.menu_book_rounded,
  ),
  WelcomeOnboardingItem(
    titleKey: 'Borrow Books Effortlessly',
    descriptionKey:
        'Pick your books and set a return date for each one.',
    icon: Icons.event_available_rounded,
  ),
  WelcomeOnboardingItem(
    titleKey: 'Track Orders and Return Dates',
    descriptionKey:
        'Follow your order status and browse past borrows.',
    icon: Icons.notifications_active_outlined,
  ),
];

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToRegister() {
    Get.off(() => const RegisterScreen());
  }

  void _nextPage() {
    if (_currentPage < kLibraryOnboardingPages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } else {
      _goToRegister();
    }
  }

  @override
  Widget build(BuildContext context) {
    final MyLocaleController controllerLang = Get.find();
    final bool isLast = _currentPage == kLibraryOnboardingPages.length - 1;

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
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
                  TextButton(
                    onPressed: _goToRegister,
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.darkBrown,
                      backgroundColor: AppColors.beige,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: const BorderSide(color: AppColors.sand),
                      ),
                    ),
                    child: Text(
                      'Skip'.tr,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: kLibraryOnboardingPages.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (_, index) {
                  final item = kLibraryOnboardingPages[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            color: AppColors.paper,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE1D3BA)),
                          ),
                          child: Center(
                            child: Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                color: AppColors.beige,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: AppColors.sand),
                              ),
                              child: Icon(
                                item.icon,
                                size: 36,
                                color: AppColors.brown,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
                        Text(
                          item.titleKey.tr,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.amiri(
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            color: AppColors.darkBrown,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          item.descriptionKey.tr,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 15,
                            height: 1.55,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      kLibraryOnboardingPages.length,
                      (index) {
                        final bool isActive = _currentPage == index;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: isActive ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: isActive ? AppColors.brown : AppColors.sand,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.brown,
                        foregroundColor: AppColors.paper,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        isLast ? 'Get Started'.tr : 'Next'.tr,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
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
    );
  }
}