import 'package:expense_tracker/firebase_options.dart';
import 'package:expense_tracker/viewmodels/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker/viewmodels/category_viewmodel.dart';
import 'package:expense_tracker/viewmodels/expense_viewmodel.dart';
import 'package:expense_tracker/views/homepage.dart';
import 'package:expense_tracker/constants/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(Provider<ViewModel>(
    create: (context) => ViewModel(),
    child: const MyApp()
    ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Expense Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
        ),
      home: const HomePage(),
    );
  }
}

