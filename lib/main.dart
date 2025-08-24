import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/foundation.dart';
import 'config/supabase.config.dart';
import 'providers/persona.provider.dart';
import 'router/app.router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    debugPrint('Inicializando Supabase...');
    debugPrint('URL: ${SupabaseConfig.url}');
    debugPrint('API Key: ${SupabaseConfig.anonKey.substring(0, 20)}...');
    
    // Inicializar Supabase
    await Supabase.initialize(
      url: SupabaseConfig.url,
      anonKey: SupabaseConfig.anonKey,
    );
    
    debugPrint('Supabase inicializado exitosamente');
    debugPrint('Cliente Supabase: ${Supabase.instance.client}');
    
  } catch (e) {
    debugPrint('Error al inicializar Supabase: $e');
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('Construyendo MyApp...');
    
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) {
          debugPrint('Creando PersonaProvider...');
          return PersonaProvider();
        }),
      ],
      child: MaterialApp.router(
        title: 'Gestión de Personas',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6C63FF),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF6C63FF),
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C63FF),
              foregroundColor: Colors.white,
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        routerConfig: appRouter,
      ),
    );
  }
}
