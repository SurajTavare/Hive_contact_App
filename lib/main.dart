import 'package:flutter/material.dart';
import 'package:hive_contact_app/pages/home_page_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Directory dirPath = await getApplicationDocumentsDirectory();
  await Hive.initFlutter();
   await Hive.openBox("contacts");

  runApp( MyApp());
}

class MyApp extends StatelessWidget {
   MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      //device
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple,primary: Colors.deepPurple) ,
          useMaterial3: true,
          appBarTheme: AppBarTheme(
          backgroundColor: Colors.brown,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          centerTitle: true,
          titleTextStyle: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),

          floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.brown.shade300,
          foregroundColor: Colors.white,
          iconSize: 25,
          shape: CircleBorder(),
          hoverColor: Colors.brown.shade600,
        ),

        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(fontSize: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(16),
              bottom: Radius.circular(16),
            ),
          ),
        ),

          textTheme: TextTheme(
          titleLarge: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(fontSize: 18, color: Colors.purple)
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey.shade400,
            // foregroundColor: ,
            elevation: 5,
          )
        )
      ),
      home: HomePageScreen(),
    );
  }
}
