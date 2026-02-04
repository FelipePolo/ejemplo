import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/utils/constants.dart';
import '../../domain/entities/pole.dart';
import '../viewmodels/design_viewmodel.dart';

/// Support data table widget with voltage level tabs
class SupportDataTable extends StatelessWidget {
  const SupportDataTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<DesignViewModel>(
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
              // Voltage Level Tabs
              Row(
                children: AppConstants.voltageLevels.map((level) {
                  final isSelected = level == viewModel.selectedVoltageLevel;
                  return GestureDetector(
                    onTap: () => viewModel.changeVoltageLevel(level),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppConstants.primaryBlue.withOpacity(0.1)
                            : null,
                        border: Border(
                          bottom: BorderSide(
                            color: isSelected
                                ? AppConstants.primaryBlue
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Text(
                        level,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.normal,
                          color: isSelected
                              ? AppConstants.primaryBlue
                              : AppConstants.textSecondary,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              // Table
              if (viewModel.isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: CircularProgressIndicator(),
                  ),
                )
              else if (viewModel.supports.isEmpty)
                _buildEmptyState()
              else
                _buildTable(viewModel.supports),
              const SizedBox(height: 16),
              // Footer
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total de Apoyos: ${viewModel.supports.length}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppConstants.textSecondary,
                    ),
                  ),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left, size: 20),
                        onPressed: null,
                        color: AppConstants.textSecondary,
                      ),
                      const Text(
                        'Página 1 de 1',
                        style: TextStyle(
                          fontSize: 13,
                          color: AppConstants.textSecondary,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right, size: 20),
                        onPressed: null,
                        color: AppConstants.textSecondary,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(60),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.table_chart_outlined,
            size: 64,
            color: AppConstants.textSecondary.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          Text(
            'Tabla con contenido dinámico. Agregue un apoyo para visualizar los datos.',
            style: TextStyle(
              fontSize: 14,
              color: AppConstants.textSecondary.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTable(List<Pole> poles) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        headingRowColor: WidgetStateProperty.all(
          AppConstants.sidebarBackground,
        ),
        border: TableBorder.all(
          color: AppConstants.borderColor,
          width: 1,
        ),
        columnSpacing: 24,
        headingTextStyle: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: AppConstants.textSecondary,
          letterSpacing: 0.5,
        ),
        dataTextStyle: const TextStyle(
          fontSize: 13,
          color: AppConstants.textPrimary,
        ),
        columns: const [
          DataColumn(label: Text('APOYO')),
          DataColumn(label: Text('POSTERIOR')),
          DataColumn(label: Text('TIPO')),
          DataColumn(label: Text('ESTRUCTURA')),
          DataColumn(label: Text('ÁNGULO\n(D/M/S)')),
          DataColumn(label: Text('X')),
          DataColumn(label: Text('Y')),
          DataColumn(label: Text('ALTURA')),
          DataColumn(label: Text('CARGA')),
          DataColumn(label: Text('ACCIONES')),
        ],
        rows: poles.map((pole) {
          return DataRow(
            cells: [
              DataCell(Text(pole.supportNumber.toString())),
              DataCell(Text(pole.posteriorNumber.toString())),
              DataCell(Text(pole.type)),
              DataCell(Text(pole.structure)),
              DataCell(Text(pole.angle)),
              DataCell(Text(pole.coordinateX.toStringAsFixed(1))),
              DataCell(Text(pole.coordinateY.toStringAsFixed(1))),
              DataCell(Text(pole.height)),
              DataCell(Text(pole.load)),
              DataCell(
                IconButton(
                  icon: const Icon(Icons.delete_outline, size: 18),
                  onPressed: () {
                    // Delete action would go here
                  },
                  color: Colors.red,
                  tooltip: 'Eliminar',
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
