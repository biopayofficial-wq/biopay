import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app.dart';

/// BioPay application entry point.
/// Configures system UI overlays and launches the root [BioPay] widget.
void main() async {
  // Ensure Flutter bindings are initialized before any platform calls
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase configuration locally (Ideally use flutter_dotenv)
  await Supabase.initialize(
    url: const String.fromEnvironment('SUPABASE_URL',
        defaultValue: 'https://oktikdvxymvngsuhiqyn.supabase.co'),
    anonKey: const String.fromEnvironment('SUPABASE_ANON_KEY',
        defaultValue:
            'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im9rdGlrZHZ4eW12bmdzdWhpcXluIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQ1ODQ3MjcsImV4cCI6MjA5MDE2MDcyN30.z6a9T3VYYPbD6Z1sDPDgdwSMemLuabM5K5ElE6f9dx0'),
  );

  // Lock to portrait orientation (mobile fintech standard)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Configure system UI overlay style to match dark hero screens
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const BioPay());
}
