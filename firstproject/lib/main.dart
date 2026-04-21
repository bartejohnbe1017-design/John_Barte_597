import 'package:firstproject/screen/chat_screen.dart';
import 'package:firstproject/screen/login_screen.dart';
import 'package:firstproject/screen/student_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'utils/export.dart';
import 'package:firstproject/screen/calculator.dart';
import 'package:firstproject/screen/homepage.dart';
import 'package:firstproject/screen/product_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://fapyouzlrnxjsnbmzxei.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZhcHlvdXpscm54anNuYm16eGVpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4NzU4NDQsImV4cCI6MjA4NzQ1MTg0NH0._dGSeVzpgNmctrD0EIrDX26KTBcS-IGkbMNTIhguyOE',
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ChatPage(username: 'Barte'),
    );
  }
}
