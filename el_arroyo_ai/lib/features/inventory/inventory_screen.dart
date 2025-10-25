import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:el_arroyo_ai/core/constants/app_colors.dart';
import 'package:el_arroyo_ai/core/constants/app_styles.dart';
import 'package:el_arroyo_ai/core/router/app_router.dart';
import 'package:el_arroyo_ai/shared/widgets/app_bottom_nav.dart';
import 'package:el_arroyo_ai/shared/widgets/safe_back_button.dart';
import 'package:el_arroyo_ai/services/services.dart';
import 'package:el_arroyo_ai/models/medicine_model.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({Key? key}) : super(key: key);

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  List<MedicineModel> _medicines = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMedicines();
  }

  Future<void> _loadMedicines() async {
    // Inicializar medicamentos por defecto si no hay ninguno
    if (MedicineService.getTotalMedicinesCount() == 0) {
      await MedicineService.initializeDefaultMedicines();
    }

    setState(() {
      _medicines = MedicineService.getAllMedicines();
      _isLoading = false;
    });
  }

  Future<void> _updateStatus(String medicineId, MedicineStatus newStatus) async {
    await MedicineService.updateMedicineStatus(medicineId, newStatus);
    _loadMedicines(); // Recargar lista
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: Stack(
          children: [
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  _buildHeader(context),
                  Expanded(
                    child: _isLoading
                        ? _buildLoadingState()
                        : _medicines.isEmpty
                            ? _buildEmptyState()
                            : ListView.builder(
                                padding: const EdgeInsets.only(
                                  left: AppStyles.paddingL,
                                  right: AppStyles.paddingL,
                                  top: AppStyles.paddingM,
                                  bottom: 120,
                                ),
                                itemCount: _medicines.length,
                                itemBuilder: (context, index) {
                                  return _buildMedicineCard(_medicines[index]);
                                },
                              ),
                  ),
                ],
              ),
            ),
            
            // FAB Button para agregar
            Positioned(
              bottom: 90,
              right: 30,
              child: _buildFAB(),
            ),
            
            // Bottom Navigation
            const AppBottomNav(currentRoute: AppRouter.inventory),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppStyles.paddingL),
      child: Row(
        children: [
          SafeBackButton(),
          const Spacer(),
          Column(
            children: [
              Text(
                'Inventario',
                style: TextStyle(
                  fontSize: AppStyles.textTitleSmall,
                  fontWeight: AppStyles.weightSemiBold,
                  color: AppColors.textPrimary,
                ),
              ),
              if (!_isLoading && _medicines.isNotEmpty)
                Text(
                  '${_medicines.length} medicamentos',
                  style: TextStyle(
                    fontSize: AppStyles.textLabelLarge,
                    color: AppColors.textQuaternary,
                  ),
                ),
            ],
          ),
          const Spacer(),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildLoadingState() {
    return Center(
      child: CircularProgressIndicator(
        color: AppColors.primary,
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '📦',
            style: TextStyle(fontSize: 64),
          ),
          SizedBox(height: AppStyles.paddingL),
          Text(
            'Sin medicamentos',
            style: TextStyle(
              fontSize: AppStyles.textTitleMedium,
              color: AppColors.textSecondary,
              fontWeight: AppStyles.weightSemiBold,
            ),
          ),
          SizedBox(height: AppStyles.paddingS),
          Text(
            'Presiona + para agregar',
            style: TextStyle(
              fontSize: AppStyles.textBodySmall,
              color: AppColors.textQuaternary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicineCard(MedicineModel medicine) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppStyles.paddingM),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppStyles.radiusL),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(AppStyles.paddingM),
            decoration: BoxDecoration(
              color: AppColors.glassBackground,
              borderRadius: BorderRadius.circular(AppStyles.radiusL),
              border: Border.all(
                color: AppColors.glassBorder,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                _buildMedicineIcon(medicine),
                const SizedBox(width: AppStyles.paddingM),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicine.name,
                        style: TextStyle(
                          fontSize: AppStyles.textBodyMedium,
                          fontWeight: AppStyles.weightSemiBold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: AppStyles.paddingS),
                      _buildStatusButtons(medicine),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMedicineIcon(MedicineModel medicine) {
    Color iconColor;
    LinearGradient gradient;

    switch (medicine.status) {
      case MedicineStatus.sufficient:
        iconColor = AppColors.success;
        gradient = AppColors.successGradient;
        break;
      case MedicineStatus.little:
        iconColor = AppColors.accent;
        gradient = AppColors.accentGradient;
        break;
      case MedicineStatus.none:
        iconColor = AppColors.error;
        gradient = AppColors.errorGradient;
        break;
    }

    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(AppStyles.radiusM),
        boxShadow: [
          BoxShadow(
            color: iconColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          medicine.icon,
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }

  Widget _buildStatusButtons(MedicineModel medicine) {
    return Row(
      children: [
        _buildStatusButton(
          'Suficiente',
          MedicineStatus.sufficient,
          medicine.status == MedicineStatus.sufficient,
          AppColors.success,
          '✓',
          () => _updateStatus(medicine.id, MedicineStatus.sufficient),
        ),
        const SizedBox(width: 6),
        _buildStatusButton(
          'Poco',
          MedicineStatus.little,
          medicine.status == MedicineStatus.little,
          AppColors.accent,
          '⚠️',
          () => _updateStatus(medicine.id, MedicineStatus.little),
        ),
        const SizedBox(width: 6),
        _buildStatusButton(
          'No tengo',
          MedicineStatus.none,
          medicine.status == MedicineStatus.none,
          AppColors.error,
          '✗',
          () => _updateStatus(medicine.id, MedicineStatus.none),
        ),
      ],
    );
  }

  Widget _buildStatusButton(
    String label,
    MedicineStatus status,
    bool isActive,
    Color color,
    String emoji,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: AppStyles.animationStandard,
            padding: const EdgeInsets.symmetric(
              vertical: 6,
              horizontal: 10,
            ),
            decoration: BoxDecoration(
              color: isActive ? color.withOpacity(0.2) : AppColors.glassBackground,
              border: Border.all(
                color: isActive ? color.withOpacity(0.4) : AppColors.glassBorder,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: color.withOpacity(0.3),
                        blurRadius: 10,
                      ),
                    ]
                  : null,
            ),
            child: Text(
              isActive ? '$emoji ${label.split(' ').first}' : label.split(' ').first,
              style: TextStyle(
                fontSize: 11,
                fontWeight: AppStyles.weightSemiBold,
                color: isActive ? color : AppColors.textQuaternary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFAB() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          _showAddMedicineDialog();
        },
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.5),
                blurRadius: 25,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Icon(
            Icons.add,
            color: Colors.white,
            size: 28,
          ),
        ),
      ),
    );
  }

  void _showAddMedicineDialog() {
    final nameController = TextEditingController();
    final dosageController = TextEditingController();
    String selectedIcon = '💊';
    MedicineStatus selectedStatus = MedicineStatus.sufficient;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: AppColors.background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppStyles.radiusXL),
          ),
          title: Text(
            'Agregar Medicamento',
            style: TextStyle(color: AppColors.textPrimary),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Nombre
                TextField(
                  controller: nameController,
                  style: TextStyle(color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    labelText: 'Nombre',
                    labelStyle: TextStyle(color: AppColors.textSecondary),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: AppStyles.paddingM),
                
                // Dosis
                TextField(
                  controller: dosageController,
                  style: TextStyle(color: AppColors.textPrimary),
                  decoration: InputDecoration(
                    labelText: 'Dosis (opcional)',
                    labelStyle: TextStyle(color: AppColors.textSecondary),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: AppStyles.paddingM),
                
                // Iconos
                Text(
                  'Selecciona icono:',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
                SizedBox(height: AppStyles.paddingS),
                Wrap(
                  spacing: 10,
                  children: ['💊', '💉', '🥚', '🍯', '🧪'].map((icon) {
                    return GestureDetector(
                      onTap: () {
                        setDialogState(() {
                          selectedIcon = icon;
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: selectedIcon == icon
                              ? AppColors.primary.withOpacity(0.2)
                              : AppColors.glassBackground,
                          border: Border.all(
                            color: selectedIcon == icon
                                ? AppColors.primary
                                : AppColors.glassBorder,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(icon, style: TextStyle(fontSize: 24)),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameController.text.isNotEmpty) {
                  await MedicineService.addMedicine(
                    name: nameController.text,
                    icon: selectedIcon,
                    status: selectedStatus,
                    dosage: dosageController.text.isNotEmpty ? dosageController.text : null,
                  );
                  Navigator.pop(context);
                  _loadMedicines();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
              ),
              child: const Text('Agregar'),
            ),
          ],
        ),
      ),
    );
  }
}