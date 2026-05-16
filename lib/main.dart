import 'package:flutter/material.dart';
import 'package:personaljournal/splash.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
  await Supabase.initialize(
    url: 'https://vwyucxpacinsiihtngon.supabase.co',
    anonKey: 'sb_publishable_zmSqt0CQEEOF7GQ0-6t0_Q_f6lfVwqY',
  );

  runApp(const MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});  

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Journal',
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple, brightness: Brightness.dark),
      ),
      home: const SplashScreen(),
    );
  }
}