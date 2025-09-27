import 'package:flutter/material.dart';
import 'package:map_launcher/map_launcher.dart';
import '../../../shared/colors/app_colors.dart';
import '../../../shared/metrics/app_metrics.dart';
import '../model/address_model.dart';

class AddressCard extends StatelessWidget {
  final AddressModel address;
  final VoidCallback? onTap;

  const AddressCard({
    super.key,
    required this.address,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(AppMetrics.spacing8),
      color: AppColors.cardBackground,
      elevation: AppMetrics.elevation2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppMetrics.borderRadius8),
        child: Padding(
          padding: const EdgeInsets.all(AppMetrics.spacing16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // CEP
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'CEP: ${_formatCep(address.cep)}',
                    style: const TextStyle(
                      fontSize: AppMetrics.fontSize18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.map,
                      color: AppColors.primary,
                      size: AppMetrics.iconSize24,
                    ),
                    onPressed: () => _openMap(address),
                  ),
                ],
              ),
              
              const SizedBox(height: AppMetrics.spacing8),
              
              // Endereço
              if (address.logradouro.isNotEmpty) ...[
                _buildAddressLine('Logradouro:', address.logradouro),
                const SizedBox(height: AppMetrics.spacing4),
              ],
              
              if (address.complemento.isNotEmpty) ...[
                _buildAddressLine('Complemento:', address.complemento),
                const SizedBox(height: AppMetrics.spacing4),
              ],
              
              if (address.bairro.isNotEmpty) ...[
                _buildAddressLine('Bairro:', address.bairro),
                const SizedBox(height: AppMetrics.spacing4),
              ],
              
              if (address.localidade.isNotEmpty) ...[
                _buildAddressLine('Cidade:', address.localidade),
                const SizedBox(height: AppMetrics.spacing4),
              ],
              
              if (address.uf.isNotEmpty) ...[
                _buildAddressLine('Estado:', address.uf),
                const SizedBox(height: AppMetrics.spacing4),
              ],
              
              // Informações adicionais
              const SizedBox(height: AppMetrics.spacing8),
              Container(
                padding: const EdgeInsets.all(AppMetrics.spacing8),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(AppMetrics.borderRadius8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    if (address.ddd.isNotEmpty)
                      _buildInfoChip('DDD: ${address.ddd}'),
                    if (address.ibge.isNotEmpty)
                      _buildInfoChip('IBGE: ${address.ibge}'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddressLine(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: AppMetrics.fontSize14,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(width: AppMetrics.spacing8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: AppMetrics.fontSize14,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppMetrics.spacing8,
        vertical: AppMetrics.spacing4,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withAlpha(51),
        borderRadius: BorderRadius.circular(AppMetrics.borderRadius8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: AppMetrics.fontSize12,
          color: AppColors.primary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  String _formatCep(String cep) {
    final cleanCep = cep.replaceAll(RegExp(r'[^0-9]'), '');
    if (cleanCep.length == 8) {
      return '${cleanCep.substring(0, 5)}-${cleanCep.substring(5)}';
    }
    return cep;
  }

  void _openMap(AddressModel address) async {
    try {
      if (await MapLauncher.isMapAvailable(MapType.google) ?? false) {
        await MapLauncher.showMarker(
          mapType: MapType.google,
          coords: Coords(0, 0), // ViaCEP não fornece coordenadas
          title: address.logradouro,
          description: address.fullAddress,
        );
      } else {
        // Fallback para abrir no navegador
        // Implementar abertura de URL se necessário
      }
    } catch (e) {
      // Handle error silently
    }
  }
}