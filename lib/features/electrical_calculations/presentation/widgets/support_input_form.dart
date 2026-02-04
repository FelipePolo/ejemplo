import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/constants.dart';
import '../viewmodels/design_viewmodel.dart';
import '../viewmodels/support_input_viewmodel.dart';
import 'custom_dropdown.dart';

/// Support input form widget
class SupportInputForm extends StatelessWidget {
  const SupportInputForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SupportInputViewModel>(
      builder: (context, viewModel, child) {
        return Container(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            border: Border.all(color: AppConstants.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.input,
                      color: AppConstants.primaryBlue,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Ingreso de Datos de Apoyo',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppConstants.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Form Fields
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Column 1
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('TIPO DE APOYO'),
                        const SizedBox(height: 8),
                        CustomDropdown<String>(
                          value: viewModel.supportType,
                          items: AppConstants.supportTypes,
                          itemLabel: (item) => item,
                          onChanged: (value) {
                            if (value != null) {
                              viewModel.setSupportType(value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Column 2
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('FUNCIÓN'),
                        const SizedBox(height: 8),
                        CustomDropdown<String>(
                          value: viewModel.function,
                          items: AppConstants.functionTypes,
                          itemLabel: (item) => item,
                          onChanged: (value) {
                            if (value != null) {
                              viewModel.setFunction(value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Column 3 - Angle
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('ÁNGULO (DEG / MIN / SEC)'),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: _buildNumberInput(
                                value: viewModel.angleDegrees.toString(),
                                onChanged: (value) {
                                  viewModel.setAngleDegrees(
                                      int.tryParse(value) ?? 0);
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildNumberInput(
                                value: viewModel.angleMinutes.toString(),
                                onChanged: (value) {
                                  viewModel.setAngleMinutes(
                                      int.tryParse(value) ?? 0);
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: _buildNumberInput(
                                value: viewModel.angleSeconds.toString(),
                                onChanged: (value) {
                                  viewModel.setAngleSeconds(
                                      int.tryParse(value) ?? 0);
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Column 4 - Configuration
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('CONFIGURACIÓN / TRANSFORMADO'),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: CustomDropdown<String>(
                                value: viewModel.configuration,
                                items: AppConstants.configurationTypes,
                                itemLabel: (item) => item,
                                onChanged: (value) {
                                  if (value != null) {
                                    viewModel.setConfiguration(value);
                                  }
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: CustomDropdown<String>(
                                value: viewModel.hasTransformation ? 'Sí' : 'No',
                                items: AppConstants.transformationOptions,
                                itemLabel: (item) => item,
                                onChanged: (value) {
                                  viewModel.setHasTransformation(value == 'Sí');
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Second Row
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Actual
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('ACTUAL'),
                        const SizedBox(height: 8),
                        CustomDropdown<int>(
                          value: viewModel.actualSupport,
                          items: List.generate(100, (i) => i + 1),
                          itemLabel: (item) => item.toString(),
                          onChanged: (value) {
                            if (value != null) {
                              viewModel.setActualSupport(value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Posterior
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('POSTERIOR'),
                        const SizedBox(height: 8),
                        CustomDropdown<int>(
                          value: viewModel.posteriorSupport,
                          items: List.generate(100, (i) => i + 1),
                          itemLabel: (item) => item.toString(),
                          onChanged: (value) {
                            if (value != null) {
                              viewModel.setPosteriorSupport(value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Coord X
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('COORD. X'),
                        const SizedBox(height: 8),
                        _buildNumberInput(
                          value: viewModel.coordinateX.toString(),
                          onChanged: (value) {
                            viewModel.setCoordinateX(
                                double.tryParse(value) ?? 0.0);
                          },
                          isDecimal: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Coord Y
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('COORD. Y'),
                        const SizedBox(height: 8),
                        _buildNumberInput(
                          value: viewModel.coordinateY.toString(),
                          onChanged: (value) {
                            viewModel.setCoordinateY(
                                double.tryParse(value) ?? 0.0);
                          },
                          isDecimal: true,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Nivel
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLabel('NIVEL'),
                        const SizedBox(height: 8),
                        CustomDropdown<String>(
                          value: viewModel.level,
                          items: AppConstants.levelOptions,
                          itemLabel: (item) => item,
                          onChanged: (value) {
                            if (value != null) {
                              viewModel.setLevel(value);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  // Add Button
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: ElevatedButton.icon(
                      onPressed: viewModel.isLoading
                          ? null
                          : () async {
                              final success = await viewModel.addSupport();
                              if (success && context.mounted) {
                                // Refresh the table
                                context
                                    .read<DesignViewModel>()
                                    .refresh();
                                // Show success message
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Apoyo agregado exitosamente'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              } else if (!success &&
                                  viewModel.errorMessage != null &&
                                  context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(viewModel.errorMessage!),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            },
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Ingresar Apoyo'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppConstants.darkBackground,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppConstants.borderRadius),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: AppConstants.textSecondary,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildNumberInput({
    required String value,
    required Function(String) onChanged,
    bool isDecimal = false,
  }) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppConstants.borderColor),
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
      ),
      child: TextField(
        controller: TextEditingController(text: value),
        keyboardType: TextInputType.numberWithOptions(decimal: isDecimal),
        inputFormatters: [
          if (!isDecimal) FilteringTextInputFormatter.digitsOnly,
        ],
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
        style: const TextStyle(
          fontSize: 14,
          color: AppConstants.textPrimary,
        ),
        onChanged: onChanged,
      ),
    );
  }
}
