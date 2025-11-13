import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';  // ✅ NUEVO
//import 'package:flutter_stripe/flutter_stripe.dart';

import 'config/routes/app_routes.dart';
import 'config/theme/app_theme.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // 🔧 Inicializar inyección de dependencias
  await di.init();
  
  // 💳 Configurar Stripe (comentado por ahora)
  // Stripe.publishableKey = 'pk_test_TU_CLAVE_PUBLICA_AQUI';
  
  runApp(const SmartSales365App());
}

class SmartSales365App extends StatelessWidget {
  const SmartSales365App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SmartSales365',
      debugShowCheckedModeBanner: false,
      
      // 🎨 TEMA
      theme: AppTheme.lightTheme,
      
      // 🧭 NAVEGACIÓN
      routerConfig: AppRoutes.router,
      
      // 🌍 LOCALIZACIÓN - ✅ CORREGIDO
      locale: const Locale('es'),  // ✅ Cambiar de 'es_BO' a 'es'
      supportedLocales: const [
        Locale('es'),  // ✅ Español
        Locale('en'),  // ✅ Inglés
      ],
      
      // ✅ AGREGAR DELEGATES DE LOCALIZACIÓN
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}