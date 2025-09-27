import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../shared/colors/app_colors.dart';
import '../../../shared/metrics/app_metrics.dart';
import '../../../shared/components/loading_widget.dart';
import '../controller/history_controller.dart';
import '../../home/components/address_card.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final HistoryController controller = HistoryController();

  @override
  void initState() {
    super.initState();
    controller.init();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Histórico'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        centerTitle: true,
        elevation: AppMetrics.elevation4,
        actions: [
          Observer(
            builder: (_) => controller.hasAddresses
                ? IconButton(
                    icon: const Icon(Icons.delete_sweep),
                    onPressed: () => _showClearHistoryDialog(),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
      body: Observer(
        builder: (_) {
          if (controller.isLoading) {
            return const LoadingWidget(message: 'Carregando histórico...');
          }

          if (!controller.hasAddresses) {
            return _buildEmptyState();
          }

          return Column(
            children: [
              // Estatísticas
              _buildStatistics(),
              
              // Lista de endereços
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(AppMetrics.spacing8),
                  itemCount: controller.addresses.length,
                  itemBuilder: (context, index) {
                    final address = controller.addresses[index];
                    return Dismissible(
                      key: Key(address.cep),
                      direction: DismissDirection.endToStart,
                      background: _buildDismissBackground(),
                      onDismissed: (_) {
                        controller.removeAddress(address.cep);
                      },
                      child: AddressCard(
                        address: address,
                        onTap: () => Navigator.pop(context, address),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatistics() {
    return Observer(
      builder: (_) => Container(
        margin: const EdgeInsets.all(AppMetrics.spacing16),
        padding: const EdgeInsets.all(AppMetrics.spacing16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(AppMetrics.borderRadius12),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            const Text(
              'Estatísticas',
              style: TextStyle(
                fontSize: AppMetrics.fontSize18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppMetrics.spacing12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(
                  'Total',
                  controller.totalAddresses.toString(),
                  Icons.location_on,
                ),
                _buildStatItem(
                  'Cidades',
                  controller.uniqueCities.toString(),
                  Icons.location_city,
                ),
                _buildStatItem(
                  'Estados',
                  controller.uniqueStates.toString(),
                  Icons.map,
                ),
              ],
            ),
            if (controller.lastConsultedAt != null) ...[
              const SizedBox(height: AppMetrics.spacing12),
              Text(
                'Última consulta: ${_formatDate(controller.lastConsultedAt!)}',
                style: const TextStyle(
                  fontSize: AppMetrics.fontSize12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: AppMetrics.iconSize24,
        ),
        const SizedBox(height: AppMetrics.spacing4),
        Text(
          value,
          style: const TextStyle(
            fontSize: AppMetrics.fontSize20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: AppMetrics.fontSize12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.history,
            size: AppMetrics.iconSize48,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: AppMetrics.spacing16),
          const Text(
            'Nenhum histórico encontrado',
            style: TextStyle(
              fontSize: AppMetrics.fontSize18,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppMetrics.spacing8),
          const Text(
            'Realize consultas de CEP para\nver o histórico aqui',
            style: TextStyle(
              fontSize: AppMetrics.fontSize14,
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildDismissBackground() {
    return Container(
      color: AppColors.error,
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: AppMetrics.spacing20),
      child: const Icon(
        Icons.delete,
        color: AppColors.onError,
        size: AppMetrics.iconSize24,
      ),
    );
  }

  void _showClearHistoryDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limpar Histórico'),
        content: const Text('Deseja remover todo o histórico de consultas?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              controller.clearHistory();
              Navigator.pop(context);
            },
            child: const Text(
              'Limpar',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
           '${date.month.toString().padLeft(2, '0')}/'
           '${date.year} '
           '${date.hour.toString().padLeft(2, '0')}:'
           '${date.minute.toString().padLeft(2, '0')}';
  }
}