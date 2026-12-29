import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'core/localization/app_translations.dart';
import 'core/localization/locale_controller.dart';
import 'core/localization/locale_provider.dart';
import 'core/theme/app_colors.dart';
import 'features/books/presentation/screens/category_books_screen.dart';
import 'features/books/presentation/screens/home_screen.dart';
import 'features/orders/presentation/screens/my_orders_screen.dart';
import 'features/reports/presentation/screens/borrower_report_screen.dart';
import 'l10n/app_localizations.dart';
import 'view/ProfileScreen.dart';
import 'view/WelcomeScreen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(MyLocaleController(), permanent: true);
  runApp(const ProviderScope(child: BorrowerApp()));
}

class BorrowerApp extends ConsumerWidget {
  const BorrowerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final MyLocaleController localeController = Get.find();

    // مزامنة اللغة تلقائياً إذا تغيّرت من داخل شاشات Riverpod
    ref.listen<Locale>(localeProvider, (previous, next) {
      if (localeController.currentLocale.value.languageCode !=
          next.languageCode) {
        localeController.currentLocale.value = next;
        Get.updateLocale(next);
      }
    });

    return Obx(() {
      final activeLocale = localeController.currentLocale.value;

      return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        translations: AppTranslations(),
        locale: activeLocale,
        fallbackLocale: const Locale('ar'),
        supportedLocales: const [
          Locale('ar'),
          Locale('en'),
        ],
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        onGenerateTitle: (context) =>
            AppLocalizations.of(context)?.appTitle ?? 'app_name'.tr,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            surface: AppColors.background,
          ),
          useMaterial3: true,
        ),
        home: const WelcomeScreen(),
      );
    });
  }
}

class BorrowerShellScreen extends StatefulWidget {
  const BorrowerShellScreen({super.key});

  @override
  State<BorrowerShellScreen> createState() => _BorrowerShellScreenState();
}

class _BorrowerShellScreenState extends State<BorrowerShellScreen> {
  int _currentIndex = 0;

  static const _screens = <Widget>[
    HomeScreen(),
    CategoryBooksScreen(),
    MyOrdersScreen(),
    BorrowerReportScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppColors.card,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.textSecondary,
          selectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: const Icon(Icons.home),
              label: l10n.home,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.grid_view_outlined),
              activeIcon: const Icon(Icons.grid_view),
              label: l10n.categories,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.receipt_long_outlined),
              activeIcon: const Icon(Icons.receipt_long),
              label: l10n.myOrders,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.bar_chart_outlined),
              activeIcon: const Icon(Icons.bar_chart),
              label: l10n.reports,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline_rounded),
              activeIcon: const Icon(Icons.person_rounded),
              label: 'My Profile'.tr,
            ),
          ],
        ),
      ),
    );
  }
}