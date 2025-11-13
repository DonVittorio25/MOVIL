import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../config/routes/app_routes.dart';
import '../../../../core/constants/app_colors.dart';

// ignore_for_file: prefer_const_constructors  // ✅ AGREGAR ESTA LÍNEA

class TecnicoHomePage extends StatelessWidget {
  const TecnicoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de Soporte Técnico'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.go(AppRoutes.login);
            },
          ),
        ],
      ),
      drawer: _buildTecnicoDrawer(context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.build_circle, size: 48, color: AppColors.secondary),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '¡Bienvenido, Técnico!',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      Text(
                        'Panel de soporte y mantenimiento',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            Text(
              'Resumen del Día',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    icon: Icons.pending_actions,
                    title: 'Pendientes',
                    value: '8',
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    context,
                    icon: Icons.build,
                    title: 'En Proceso',
                    value: '5',
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    icon: Icons.check_circle,
                    title: 'Completados',
                    value: '12',
                    color: AppColors.success,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildStatCard(
                    context,
                    icon: Icons.verified_user,
                    title: 'Garantías',
                    value: '3',
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 32),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Servicios Recientes',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                TextButton(
                  onPressed: () {
                    context.go(AppRoutes.tecnicoServices);
                  },
                  child: const Text('Ver Todos'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            _buildServiceCard(
              context,
              id: '#001',
              client: 'Juan Pérez',
              product: 'Laptop HP',
              issue: 'No enciende',
              status: 'Pendiente',
              statusColor: Colors.orange,
              date: '12/11/2024',
            ),
            const SizedBox(height: 12),
            _buildServiceCard(
              context,
              id: '#002',
              client: 'María García',
              product: 'Monitor Samsung',
              issue: 'Pantalla con líneas',
              status: 'En Proceso',
              statusColor: AppColors.secondary,
              date: '11/11/2024',
            ),
            const SizedBox(height: 12),
            _buildServiceCard(
              context,
              id: '#003',
              client: 'Carlos López',
              product: 'Mouse Logitech',
              issue: 'Garantía - Cambio',
              status: 'Completado',
              statusColor: AppColors.success,
              date: '10/11/2024',
            ),
            
            const SizedBox(height: 32),

            Text(
              'Accesos Rápidos',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            
            _buildQuickAccessButton(
              context,
              icon: Icons.add_box,
              title: 'Registrar Nuevo Servicio',
              subtitle: 'Crear orden de reparación',
              onTap: () {},
            ),
            const SizedBox(height: 12),
            _buildQuickAccessButton(
              context,
              icon: Icons.verified_user,
              title: 'Gestionar Garantías',
              subtitle: 'Ver y procesar garantías',
              onTap: () {
                context.go(AppRoutes.tecnicoWarranties);
              },
            ),
            const SizedBox(height: 12),
            _buildQuickAccessButton(
              context,
              icon: Icons.inventory_2,
              title: 'Ver Productos',
              subtitle: 'Consultar información técnica',
              onTap: () {
                context.go(AppRoutes.tecnicoProducts);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCard(
    BuildContext context, {
    required String id,
    required String client,
    required String product,
    required String issue,
    required String status,
    required Color statusColor,
    required String date,
  }) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: statusColor.withValues(alpha: 0.2),  // ✅ Corregido
          child: Icon(Icons.build, color: statusColor),
        ),
        title: Text('$id - $client'),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Producto: $product'),
            Text('Problema: $issue'),
            const SizedBox(height: 4),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.2),  // ✅ Corregido
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  date,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
        isThreeLine: true,
        onTap: () {},
      ),
    );
  }

  Widget _buildQuickAccessButton(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.secondary.withValues(alpha: 0.2),  // ✅ Corregido
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.secondary),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  Drawer _buildTecnicoDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(  // ✅ Agregado const
            decoration: BoxDecoration(
              color: AppColors.secondary,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.build_circle, size: 48, color: Colors.white),
                SizedBox(height: 8),
                Text(
                  'Soporte Técnico',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('Dashboard'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.build),
            title: const Text('Mis Servicios'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.tecnicoServices);
            },
          ),
          ListTile(
            leading: const Icon(Icons.verified_user),
            title: const Text('Garantías'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.tecnicoWarranties);
            },
          ),
          ListTile(
            leading: const Icon(Icons.inventory),
            title: const Text('Productos'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.tecnicoProducts);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Mi Perfil'),
            onTap: () {
              Navigator.pop(context);
              context.go(AppRoutes.profile);
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Cerrar Sesión', style: TextStyle(color: Colors.red)),
            onTap: () {
              context.go(AppRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}