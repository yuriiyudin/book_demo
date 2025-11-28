import 'package:books_app_yudin/core/di/di.dart';
import 'package:books_app_yudin/core/theme/theme.dart';
import 'package:books_app_yudin/core/theme/theme_notifier.dart';
import 'package:books_app_yudin/features/books/presentation/bloc/books_bloc.dart';
import 'package:books_app_yudin/features/books/presentation/screens/popular_books_screen.dart';
import 'package:books_app_yudin/features/books_details/presentation/bloc/book_details_bloc.dart';
import 'package:books_app_yudin/features/navigation_screen.dart';
import 'package:books_app_yudin/features/search/presentation/bloc/search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDi();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // Send local theme value (if have) to notifier
    di.get<ThemeNotifier>().setThemeValueFromLocal();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: di.get<ThemeNotifier>(),
      builder: (context, _) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => di.get<BooksBloc>()),
            BlocProvider(create: (context) => di.get<BookDetailsBloc>()),
            BlocProvider(create: (context) => di.get<SearchBloc>()),
          ],
          child: MaterialApp(
            navigatorObservers: [routeObserver],
            debugShowCheckedModeBanner: false,
            theme: di.get<ThemeNotifier>().isLight
                ? AppTheme().lightTheme
                : AppTheme().dartkTheme,
            home: NavigationScreen(),
          ),
        );
      },
    );
  }
}
