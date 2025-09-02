import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/journeys/auth/provider/auth_provider.dart';
import 'presentation/journeys/dashboard/provider/dashboard_provider.dart';
import 'presentation/journeys/auth/view/login_screen.dart';
import 'presentation/journeys/dashboard/view/dashboard_screen.dart';
import 'data/data_sources/data_sources_hive_database.dart';
import 'data/core/dependency_init.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize dependency injection
  initSetup();

  // Initialize Hive for web storage
  await HiveDatabase.initializeHive();

  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => DashboardProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Admin Panel',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
          fontFamily: 'Lato',
        ),
        debugShowCheckedModeBanner: false,
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/dashboard': (context) => const DashboardScreen(),
        },
      ),
    );
  }
}
