import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/bindings/app_binding.dart';
import 'app/data/services/storage_service.dart';
import 'app/data/services/api_service.dart';
import 'app/routes/app_pages.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/logger.dart';
import 'core/values/app_strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initServices();

  runApp(
    GetMaterialApp(
      title: AppStrings.appName,
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      initialBinding: AppBinding(),
      debugShowCheckedModeBanner: false,
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.light,
    ),
  );
}

Future<void> initServices() async {
  Logger.info('Starting services...');

  final storage = StorageService();
  await storage.init();
  Get.put<StorageService>(storage);

  Get.put<ApiService>(ApiService());

  Logger.success('All services started');
}
