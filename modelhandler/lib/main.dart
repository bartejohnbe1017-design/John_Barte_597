import 'package:flutter/material.dart';
import 'package:modelhandler/screen/users_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://fapyouzlrnxjsnbmzxei.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZhcHlvdXpscm54anNuYm16eGVpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4NzU4NDQsImV4cCI6MjA4NzQ1MTg0NH0._dGSeVzpgNmctrD0EIrDX26KTBcS-IGkbMNTIhguyOE');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
       
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const UsersScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
