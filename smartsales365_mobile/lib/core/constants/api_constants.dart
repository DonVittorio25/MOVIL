class ApiConstants {
  // ⚙️ CONFIGURACIÓN BASE
  static const String baseUrl = 'http://10.0.2.2:8000/api/'; // Para emulador Android
  // static const String baseUrl = 'http://localhost:8000/api/'; // Para web
  // static const String baseUrl = 'http://TU_IP:8000/api/'; // Para dispositivo físico
  
  // 🔐 AUTENTICACIÓN
  static const String login = 'users/login/';
  static const String register = 'users/register/';
  static const String logout = 'users/logout/';
  static const String passwordResetRequest = 'users/password-reset-request/';
  static const String passwordResetConfirm = 'users/password-reset-confirm/';
  
  // 📦 PRODUCTOS Y CATÁLOGO
  static const String productos = 'productos/';
  static const String categorias = 'categorias/';
  static const String marcas = 'marcas/';
  
  // 🛒 CARRITO
  static const String carrito = 'carrito/';
  static const String carritoVaciar = 'carrito/vaciar/';
  
  // 💳 VENTAS Y PAGOS
  static const String ventas = 'ventas/';
  static const String ventasRegistrar = 'ventas/registrar/';
  static const String stripePago = 'stripe/crear-pago/';
  
  // 🎁 DESCUENTOS
  static const String descuentos = 'descuentos/';
  static const String descuentosVigentes = 'descuentos/vigentes/';
  
  // 📊 REPORTES
  static const String reportes = 'reportes/';
  static const String reportesGenerar = 'reportes/generar/';
  static const String reportesDescargar = 'reportes/{id}/descargar/';
  
  // ⏱️ TIMEOUTS
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}