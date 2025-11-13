import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/routes/app_routes.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../injection_container.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/auth_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
            LoginRequested(
              username: _usernameController.text.trim(),
              password: _passwordController.text,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AuthBloc>(),
      child: Scaffold(
          backgroundColor: AppColors.grey50,
          body: SafeArea(
            child: BlocConsumer<AuthBloc, AuthState>(
              listener: (context, state) {
                if (state is Authenticated) {
                  // ✅ REDIRIGIR SEGÚN EL ROL
                  if (state.user.isAdmin) {
                    context.go(AppRoutes.adminHome);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            '¡Bienvenido Administrador, ${state.user.displayName}!'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  } else if (state.user.isTecnico) {
                    // ✅ NUEVO
                    context.go(AppRoutes.tecnicoHome);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            '¡Bienvenido Técnico, ${state.user.displayName}!'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  } else if (state.user.isCliente) {
                    context.go(AppRoutes.clienteHome);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('¡Bienvenido, ${state.user.displayName}!'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  }
                } else if (state is AuthError) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              },
              builder: (context, state) {
                final isLoading = state is AuthLoading;

                return Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // 🏢 LOGO
                          const Icon(
                            Icons.shopping_bag,
                            size: 80,
                            color: AppColors.primary,
                          ),
                          const SizedBox(height: 16),

                          // 📝 TÍTULO
                          Text(
                            'SmartSales365',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Inicia sesión para continuar',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 48),

                          // 📧 CAMPO DE USUARIO
                          CustomTextField(
                            controller: _usernameController,
                            label: 'Usuario',
                            hint: 'Ingresa tu usuario',
                            prefixIcon: Icons.person,
                            keyboardType: TextInputType.text,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor ingresa tu usuario';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          // 🔒 CAMPO DE CONTRASEÑA
                          CustomTextField(
                            controller: _passwordController,
                            label: 'Contraseña',
                            hint: 'Ingresa tu contraseña',
                            prefixIcon: Icons.lock,
                            obscureText: _obscurePassword,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Por favor ingresa tu contraseña';
                              }
                              if (value.length < 6) {
                                return 'La contraseña debe tener al menos 6 caracteres';
                              }
                              return null;
                            },
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                          ),
                          const SizedBox(height: 24),

                          // 🔘 BOTÓN DE LOGIN
                          AuthButton(
                            text: 'Iniciar Sesión',
                            onPressed: () => _onLoginPressed(context),
                            isLoading: isLoading,
                          ),
                          const SizedBox(height: 16),

                          // 🔗 OLVIDÉ MI CONTRASEÑA
                          TextButton(
                            onPressed: () {
                              context.go(AppRoutes.resetPassword);
                            },
                            child: const Text('¿Olvidaste tu contraseña?'),
                          ),
                          const SizedBox(height: 24),

                          // 📝 REGISTRARSE
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text('¿No tienes cuenta?'),
                              TextButton(
                                onPressed: () {
                                  context.go(AppRoutes.register);
                                },
                                child: const Text('Regístrate'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          ),
    );
  }
}
