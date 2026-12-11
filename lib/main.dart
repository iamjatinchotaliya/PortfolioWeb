import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'core/constants/app_constants.dart';
import 'core/themes/app_theme.dart';
import 'core/utils/app_router.dart';
import 'presentation/providers/theme_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Web-specific optimizations
  if (kIsWeb) {
    // Disable debug banner for performance
    debugPrint('Running in web mode with optimizations');
  }

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    return MaterialApp.router(
            title: 'Portfolio - Mobile App Developer',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            routerConfig: AppRouter.router,
            // Performance optimizations
            scrollBehavior: const MaterialScrollBehavior().copyWith(scrollbars: false, physics: const BouncingScrollPhysics()),
            builder: (context, child) {
              final width = MediaQuery.sizeOf(context).width;
              final headlineScale = width < AppConstants.mobileBreakpoint
                  ? 0.72
                  : width < AppConstants.desktopBreakpoint
                  ? 0.88
                  : 1.0;
              final theme = Theme.of(context);
              final scaled = Theme(
                data: theme.copyWith(
                  textTheme: _scaleHeadlines(theme.textTheme, headlineScale),
                ),
                child: child!,
              );
              return ResponsiveBreakpoints.builder(
                child: scaled,
                breakpoints: const [
                  Breakpoint(start: 0, end: 599, name: MOBILE),
                  Breakpoint(start: 600, end: 1023, name: TABLET),
                  Breakpoint(start: 1024, end: 1919, name: DESKTOP),
                  Breakpoint(start: 1920, end: double.infinity, name: '4K'),
                ],
              );
            },
    );
  }
}

TextTheme _scaleHeadlines(TextTheme base, double factor) {
  if (factor == 1) return base;
  TextStyle? scale(TextStyle? style) {
    final size = style?.fontSize;
    if (style == null || size == null) return style;
    return style.copyWith(fontSize: size * factor);
  }

  return base.copyWith(
    displayLarge: scale(base.displayLarge),
    displayMedium: scale(base.displayMedium),
    displaySmall: scale(base.displaySmall),
    headlineLarge: scale(base.headlineLarge),
    headlineMedium: scale(base.headlineMedium),
    headlineSmall: scale(base.headlineSmall),
  );
}
