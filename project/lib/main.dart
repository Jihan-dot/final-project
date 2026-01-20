import 'package:flutter/material.dart';
import 'package:project/login_page.dart';
//import 'package:project/Product_page.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://ditoipziungqlfswrvry.supabase.co',
    anonKey: 'sb_publishable_KAyX3Ny7q5rvgON9NH22LA_0O1bidct',
  );
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.grey,),
      home: const LoginPage(),
    );
  }
}