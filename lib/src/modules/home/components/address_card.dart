import 'package:flutter/material.dart';
import 'package:map_launcher/map_launcher.dart';
import '../model/address_model.dart';

class AddressCard extends StatelessWidget {
  final AddressModel address;

  const AddressCard({
    super.key,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'CEP: ${address.cep}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.map),
                  onPressed: () => _openMap(address),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (address.logradouro.isNotEmpty)
              Text('Logradouro: ${address.logradouro}'),
            if (address.bairro.isNotEmpty)
              Text('Bairro: ${address.bairro}'),
            if (address.localidade.isNotEmpty)
              Text('Cidade: ${address.localidade}'),
            if (address.uf.isNotEmpty)
              Text('Estado: ${address.uf}'),
          ],
        ),
      ),
    );
  }

  void _openMap(AddressModel address) async {
    try {
      // Tenta abrir no Google Maps
      if (await MapLauncher.isMapAvailable(MapType.google) ?? false) {
        await MapLauncher.showMarker(
          mapType: MapType.google,
          coords: Coords(0, 0), // ViaCEP não tem coordenadas
          title: address.logradouro,
          description: address.fullAddress,
        );
      }
    } catch (e) {
      // Se não conseguir, não faz nada
    }
  }
}
}