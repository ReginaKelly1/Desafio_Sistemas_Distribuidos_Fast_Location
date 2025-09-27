import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import '../../../shared/colors/app_colors.dart';
import '../../../shared/metrics/app_metrics.dart';
import '../../../shared/components/loading_widget.dart';
import '../../../routes/app_routes.dart';
import '../controller/home_controller.dart';
import '../components/address_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HomeController controller = HomeController();
  final TextEditingController cepController = TextEditingController();
  
  @override
  void initState() {
    super.initState();
    controller.init();
  }

  @override
  void dispose() {
    cepController.dispose();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('FastLocation'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        centerTitle: true,
        elevation: AppMetrics.elevation4,
        actions: [
          Observer(
            builder: (_) => IconButton(
              icon: const Icon(Icons.history),
              onPressed: controller.hasSearchHistory
                  ? () => Navigator.pushNamed(context, AppRoutes.history)
                  : null,
            ),
          ),
        ],
      ),
      body: Observer(
        builder: (_) {
          if (controller.isLoading) {
            return const LoadingWidget(message: 'Consultando endereço...');
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(AppMetrics.spacing16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Campo de busca por CEP
                _buildSearchField(),
                
                const SizedBox(height: AppMetrics.spacing16),
                
                // Botão de busca
                _buildSearchButton(),
                
                const SizedBox(height: AppMetrics.spacing16),
                
                // Mensagem de erro
                if (controller.errorMessage != null) 
                  _buildErrorMessage(),
                
                const SizedBox(height: AppMetrics.spacing16),
                
                // Endereço atual
                if (controller.hasCurrentAddress) 
                  _buildCurrentAddress(),
                
                // Último endereço consultado
                if (!controller.hasCurrentAddress && controller.hasSearchHistory)
                  _buildLastSearched(),
                  
                // Estado vazio
                if (!controller.hasCurrentAddress && !controller.hasSearchHistory)
                  _buildEmptyState(),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchField() {
    return TextField(
      controller: cepController,
      decoration: const InputDecoration(
        labelText: 'Digite o CEP',
        hintText: '12345-678',
        prefixIcon: Icon(Icons.location_on),
        border: OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      maxLength: 9,
      onChanged: (value) {
        controller.setCepQuery(value);
      },
      onSubmitted: (_) => _performSearch(),
    );
  }

  Widget _buildSearchButton() {
    return Observer(
      builder: (_) => ElevatedButton(
        onPressed: controller.isLoading ? null : _performSearch,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          minimumSize: const Size.fromHeight(AppMetrics.buttonHeight),
        ),
        child: const Text('Consultar CEP'),
      ),
    );
  }

  Widget _buildErrorMessage() {
    return Container(
      padding: const EdgeInsets.all(AppMetrics.spacing12),
      decoration: BoxDecoration(
        color: AppColors.error.withAlpha(51),
        borderRadius: BorderRadius.circular(AppMetrics.borderRadius8),
        border: Border.all(color: AppColors.error),
      ),
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: AppColors.error),
          const SizedBox(width: AppMetrics.spacing8),
          Expanded(
            child: Text(
              controller.errorMessage!,
              style: const TextStyle(
                color: AppColors.error,
                fontSize: AppMetrics.fontSize14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentAddress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Endereço Encontrado:',
          style: TextStyle(
            fontSize: AppMetrics.fontSize18,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: AppMetrics.spacing8),
        AddressCard(address: controller.currentAddress!),
      ],
    );
  }

  Widget _buildLastSearched() {
    final lastAddress = controller.searchHistory.first;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Última Consulta:',
          style: TextStyle(
            fontSize: AppMetrics.fontSize16,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: AppMetrics.spacing8),
        AddressCard(
          address: lastAddress,
          onTap: () {
            controller.selectAddress(lastAddress);
            cepController.text = lastAddress.cep;
          },
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: AppMetrics.spacing64),
          Icon(
            Icons.location_searching,
            size: AppMetrics.iconSize48,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: AppMetrics.spacing16),
          const Text(
            'Nenhuma consulta realizada',
            style: TextStyle(
              fontSize: AppMetrics.fontSize16,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: AppMetrics.spacing8),
          const Text(
            'Digite um CEP para consultar o endereço',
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

  void _performSearch() {
    if (cepController.text.trim().isNotEmpty) {
      controller.searchByCep();
    }
  }
}
